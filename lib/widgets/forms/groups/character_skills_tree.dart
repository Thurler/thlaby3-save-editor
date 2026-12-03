import 'package:flutter/material.dart';
import 'package:tfields/widgets.dart';
import 'package:thlaby3_save_editor/save/enums/skills/skill.dart';
import 'package:thlaby3_save_editor/save/skill_tree.dart';
import 'package:thlaby3_save_editor/widgets/forms/character_skill.dart';

typedef CharacterSkillTreeFormKey
    = GlobalKey<TGroupFormState<SkillTree, CharacterSkillTreeFormGroup>>;

/// A form field that identifies a single node in a character's training skill
/// tree
class CharacterSkillTreeFormField implements TFormField {
  final Skill skill;

  const CharacterSkillTreeFormField(this.skill);

  @override
  bool operator ==(Object other) =>
      other is CharacterSkillTreeFormField && skill == other.skill;

  @override
  int get hashCode => skill.hashCode;
}

/// The form that controls the learned state of each node in a character's
/// training skill tree
class CharacterSkillTreeFormGroup
    extends TFormGroup<SkillTree, void, CharacterSkillTreeFormField> {
  /// The initial data to load the tree with
  final SkillTree initialData;

  /// The initial level, used for computing whether skills are locked or not
  final int initialLevel;

  /// The callback for when a skill is learned / unlearned
  final VoidCallback onSkillChange;

  /// Keep a reference to each skill's complete requirements, to avoid
  /// recalculating them every build
  final Map<Skill, Set<Skill>> _requirementsSets = <Skill, Set<Skill>>{};

  /// Keep a reference to each skill's complete requirements, so they can be
  /// toggled together
  final Map<Skill, List<SkillFormKey>> _skillRequirements =
      <Skill, List<SkillFormKey>>{};

  /// Keep a reference to each skill's complete dependents, so they can be
  /// toggled together
  final Map<Skill, List<SkillFormKey>> _skillDependents =
      <Skill, List<SkillFormKey>>{};

  CharacterSkillTreeFormGroup({
    required this.initialData,
    required this.initialLevel,
    required this.onSkillChange,
    required super.enabled,
    required super.setState,
  }) {
    // Keep a O(1) reference to nodes and keys by skill, to build additional
    // structures
    Map<Skill, SkillNode> nodeBySkill = <Skill, SkillNode>{};
    Map<Skill, SkillFormKey> keyBySkill = <Skill, SkillFormKey>{};
    for (SkillNode node in initialData.skills) {
      SkillFormKey key = SkillFormKey();
      nodeBySkill[node.skill] = node;
      keyBySkill[node.skill] = key;
      addGenericForm(
        key: key,
        formName: CharacterSkillTreeFormField(node.skill),
        form: SkillForm(
          enabled: initialLevel >= node.levelGate.level,
          setDependentsChainHighlight: _setDependentsChainHighlight,
          setRequirementsChainHighlight: _setRequirementsChainHighlight,
          initialValue: node,
          onValueChanged: _onSkillChanged,
          key: key,
        ),
      );
    }
    // Map out a skill's requirements, propagating the nodes recursively
    for (SkillNode node in initialData.skills) {
      // Iterate the requirements tree recursively, adding skills to the set
      Set<Skill> requirementsSet = <Skill>{};
      List<Skill> queue = node.requirements.toList();
      while (queue.isNotEmpty) {
        Skill requirement = queue.removeLast();
        requirementsSet.add(requirement);
        SkillNode requirementNode = nodeBySkill[requirement]!;
        queue.addAll(requirementNode.requirements);
      }
      _requirementsSets[node.skill] = requirementsSet;
      // Map out the keys in the final structure
      _skillRequirements[node.skill] =
          requirementsSet.map((Skill skill) => keyBySkill[skill]!).toList();
    }
    // Map out a skill's dependents, checking the requirements sets created
    for (SkillNode node in initialData.skills) {
      _skillDependents[node.skill] = _requirementsSets.keys.where(
        (Skill skill) => _requirementsSets[skill]!.contains(node.skill),
      ).map(
        (Skill skill) => keyBySkill[skill]!,
      ).toList();
    }
  }

  /// Processes a skill's learned property change, propagating learned flags and
  /// calling the appropriate callbacks
  void _onSkillChanged(SkillNode? node) {
    if (node == null) {
      return;
    }
    if (node.isLearned) {
      // Skill was just learned, so we make sure all requirements are learned
      for (SkillFormKey requirementKey in _skillRequirements[node.skill]!) {
        requirementKey.currentState?.isLearned = true;
        requirementKey.currentState?.setChainHighlight(newValue: false);
      }
    } else {
      // Skill was just unlearned, so we make sure all dependents are unlearned
      for (SkillFormKey dependentKey in _skillDependents[node.skill]!) {
        dependentKey.currentState?.isLearned = false;
        dependentKey.currentState?.setChainHighlight(newValue: false);
      }
    }
    onSkillChange();
    onGroupValueChanged();
  }

  /// Sets the chain highlight property of a skill's dependents
  void _setDependentsChainHighlight(SkillNode? node, {required bool newValue}) {
    if (node == null) {
      return;
    }
    bool? baseLearned = skillKey(node.skill).currentState?.isLearned;
    for (SkillFormKey dependentKey in _skillDependents[node.skill]!) {
      if (!newValue || (dependentKey.currentState?.isLearned == baseLearned)) {
        dependentKey.currentState?.setChainHighlight(newValue: newValue);
      }
    }
  }

  /// Sets the chain highlight property of a skill's requirements
  void _setRequirementsChainHighlight(
    SkillNode? node, {
    required bool newValue,
  }) {
    if (node == null) {
      return;
    }
    bool? baseLearned = skillKey(node.skill).currentState?.isLearned;
    for (SkillFormKey requirementKey in _skillRequirements[node.skill]!) {
      if (
        !newValue || (requirementKey.currentState?.isLearned == baseLearned)
      ) {
        requirementKey.currentState?.setChainHighlight(newValue: newValue);
      }
    }
  }

  /// Updates the enabled value for each form, based on the new provided [level]
  /// and the skill level gate
  void toggleEnableForLevel(int level) {
    for (SkillNode node in initialData.skills) {
      skillKey(node.skill).currentState?.enabled =
          level >= node.levelGate.level;
    }
  }

  /// Changes the value of skills that cannot be learned at the target [level]
  /// to FALSE
  void unlearnInvalidSkills(int level) {
    for (SkillNode node in initialData.skills) {
      if (level < node.levelGate.level) {
        skillKey(node.skill).currentState?.isLearned = false;
      }
    }
  }

  Set<Skill> skillRequirements(Skill skill) =>
      _requirementsSets[skill]?.toSet() ?? const <Skill>{};

  @override
  SkillTree makeEntity(void additionalData) => SkillTree.fromNodes(
    initialData.skills.map(
      (SkillNode node) => skillKey(node.skill).currentState?.value ?? node,
    ),
  );

  SkillFormKey skillKey(Skill skill) =>
      this[CharacterSkillTreeFormField(skill)].genericKey as SkillFormKey;
}

/// The standalone form that wraps a character's skill tree group
class CharacterSkillTreeForm
    extends TGroupForm<SkillTree, CharacterSkillTreeFormGroup> {
  /// The character level, used to determine if a node will be enabled or not
  final int initialLevel;

  /// The callback for when a skill's learned property is changed
  final VoidCallback onSkillChange;

  CharacterSkillTreeForm({
    required SkillTree super.initialValue,
    required this.onSkillChange,
    required this.initialLevel,
    required super.enabled,
    required super.setState,
    super.key,
  }) : super(
    groupBuilder: ({
      required bool enabled,
      required GroupSetState? setState,
      SkillTree? initialData,
    }) {
      return CharacterSkillTreeFormGroup(
        initialData: initialValue,
        initialLevel: initialLevel,
        enabled: enabled,
        setState: setState,
        onSkillChange: onSkillChange,
      );
    },
    groupWidgetBuilder: (CharacterSkillTreeFormGroup group) =>
        CharacterSkillTreeFormWidget(form: group),
  );
}

typedef _NodeCoordinate = ({double left, double top});

/// The widget that draws a skill tree, with each skill as a diamond node
/// connected to its requirements
class CharacterSkillTreeFormWidget
    extends TFormGroupWidget<CharacterSkillTreeFormGroup> {
  static const double levelWidth = 48;

  static const double skillWidth = 64;

  static const double skillHeight = 72;

  const CharacterSkillTreeFormWidget({
    required super.form,
    super.key,
  }) : super.noSubmit();

  @override
  Widget build(BuildContext context) {
    Map<Skill, _NodeCoordinate> nodeCoordinates = <Skill, _NodeCoordinate>{
      for (SkillNode node in form.initialData.skills)
        node.skill: (
          left: levelWidth +
              (node.column * skillWidth) +
              (node.levelGate.index.isEven ? skillWidth / 2 : 0),
          top: node.levelGate.index * skillHeight,
        ),
    };
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SizedBox(
        height: skillHeight * LevelGate.values.length,
        child: Stack(
          children: <Widget>[
            // The lines connecting nodes and their requirements
            Positioned.fill(
              child: CustomPaint(
                painter: _LinesPainter(
                  lineColor: Theme.of(context).colorScheme.outlineVariant,
                  lines: <(_NodeCoordinate, _NodeCoordinate)>[
                    for (SkillNode node in form.initialData.skills)
                      for (Skill requirement in node.requirements)
                        (
                          nodeCoordinates[node.skill]!,
                          nodeCoordinates[requirement]!,
                        ),
                  ],
                ),
              ),
            ),
            // The left header with the level gates
            for (LevelGate levelGate in LevelGate.values)
              Positioned(
                left: 0,
                top: levelGate.index * skillHeight,
                width: levelWidth,
                height: skillHeight,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Text(
                      'Lv.${levelGate.level}',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              ),
            // The skill nodes themselves
            for (SkillNode node in form.initialData.skills)
              Positioned(
                left: nodeCoordinates[node.skill]?.left,
                top: nodeCoordinates[node.skill]?.top,
                width: skillWidth,
                height: skillHeight,
                child: Tooltip(
                  message: node.skill.prettyName,
                  child: form[CharacterSkillTreeFormField(node.skill)],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _LinesPainter extends CustomPainter {
  final Color lineColor;

  final List<(_NodeCoordinate, _NodeCoordinate)> lines;

  const _LinesPainter({required this.lineColor, required this.lines});

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = lineColor
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    for ((_NodeCoordinate, _NodeCoordinate) line in lines) {
      Offset start = Offset(
        line.$1.left + CharacterSkillTreeFormWidget.skillWidth / 2,
        line.$1.top + CharacterSkillTreeFormWidget.skillHeight / 2,
      );
      Offset end = Offset(
        line.$2.left + CharacterSkillTreeFormWidget.skillWidth / 2,
        line.$2.top + CharacterSkillTreeFormWidget.skillHeight / 2,
      );
      if (start == end) {
        continue;
      }
      canvas.drawLine(start, end, paint);
    }
  }

  @override
  bool shouldRepaint(_LinesPainter oldDelegate) => false;
}
