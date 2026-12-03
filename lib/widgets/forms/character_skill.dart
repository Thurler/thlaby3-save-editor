import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tfields/widgets.dart';
import 'package:thlaby3_save_editor/save/skill_tree.dart';

/// The key associated to a [SkillForm]
typedef SkillFormKey = GlobalKey<SkillFormState>;

/// A form that controls whether a character's skill is learned or not,
/// displaying a clickable diamond shape mimicking the game's asset
class SkillForm extends TForm<SkillNode> with THoverWidget {
  static const double dimension = 42;

  /// The callback to highlight this skill's dependents when it is highlighted
  final void Function(
    SkillNode?, {
    required bool newValue,
  }) setDependentsChainHighlight;

  /// The callback to highlight this skill's requirements when it is highlighted
  final void Function(
    SkillNode?, {
    required bool newValue,
  }) setRequirementsChainHighlight;

  const SkillForm({
    required this.setDependentsChainHighlight,
    required this.setRequirementsChainHighlight,
    required super.enabled,
    required super.initialValue,
    super.onValueChanged,
    super.key,
  }) : super(title: '');

  @override
  TFormState<SkillNode, TForm<SkillNode>> createState() => SkillFormState();

  @override
  bool get hoverEnabled => true;

  @override
  void Function() get hoverUpdateCallback => () {};

  @override
  void Function()? get onHoverTap => null;
}

class SkillFormState extends TFormState<SkillNode, SkillForm>
    with THoverState<SkillForm> {
  @override
  bool get hasChanges => value?.isLearned != initialValue?.isLearned;

  @override
  bool get hasErrors => (isLearned ?? false) && !enabled;

  /// The boolean value associated with the skill node value
  bool? get isLearned => value?.isLearned ?? initialValue?.isLearned;
  set isLearned(bool? newLearned) {
    SkillNode? currentValue = value;
    if (currentValue == null || newLearned == null) {
      return;
    }
    currentValue.isLearned = newLearned;
    validate();
    widget.onValueChanged?.call(value);
  }

  /// Keeps the state on whether this form should be highlighted because another
  /// form is highlighted
  bool _chainHighlighted = false;

  /// Sets an override to the form's highlighted property, to chain highlights
  /// when specific forms are highlighted
  void setChainHighlight({required bool newValue}) {
    setState(() {
      _chainHighlighted = newValue;
    });
  }

  @override
  bool get isHighlighted => _chainHighlighted || super.isHighlighted;

  @override
  void onHoverTap() => isLearned = !(isLearned ?? false);

  @override
  bool get hoverEnabled => (isLearned ?? false) || enabled;

  @override
  void onHoverEnter(PointerEnterEvent event) {
    isLearned ?? false
      ? widget.setDependentsChainHighlight(value, newValue: true)
      : widget.setRequirementsChainHighlight(value, newValue: true);
    super.onHoverEnter(event);
  }

  @override
  void onHoverExit(PointerExitEvent event) {
    isLearned ?? false
      ? widget.setDependentsChainHighlight(value, newValue: false)
      : widget.setRequirementsChainHighlight(value, newValue: false);
    super.onHoverExit(event);
  }

  @override
  SkillNode? copyValue(SkillNode? source) =>
      source != null ? SkillNode.from(source) : null;

  @override
  Widget buildChild(BuildContext context) {
    ColorScheme colors = Theme.of(context).colorScheme;
    Color fill;
    Color border;
    Color onFill;
    if (isLearned ?? false) {
      fill = Color.alphaBlend(
        enabled
          ? colors.primary.withValues(alpha: isHighlighted ? 0.56 : 0.28)
          : colors.errorContainer.withValues(
              alpha: isHighlighted ? 0.56 : 0.28,
            ),
        colors.surface,
      );
      border = enabled ? colors.primary : colors.error;
      onFill = colors.onSurface;
    } else if (!enabled) {
      fill = Color.alphaBlend(
        Colors.grey.withValues(alpha: 0.35),
        colors.surfaceContainerHighest,
      );
      border = colors.outline;
      onFill = colors.onSurfaceVariant;
    } else {
      fill = Color.alphaBlend(
        colors.primary.withValues(alpha: isHighlighted ? 0.31 : 0.62),
        colors.surface,
      );
      border = colors.primary;
      onFill = ThemeData.estimateBrightnessForColor(fill) == Brightness.dark
        ? colors.onPrimary
        : colors.onSurface;
    }
    double borderWidth =
        1 + (isHighlighted ? 1 : 0) + (isLearned ?? false ? 1 : 0);
    return Stack(
      children: <Widget>[
        // The diamond shape representing the skill
        Positioned.fill(
          child: Center(
            child: SizedBox.square(
              dimension: SkillForm.dimension,
              child: Transform.rotate(
                angle: pi / 4,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: fill,
                    border: Border.all(color: border, width: borderWidth),
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: Center(
                    child: Transform.rotate(
                      angle: -pi / 4,
                      child: isLearned ?? false
                        ? Icon(
                            hasErrors ? Icons.warning : Icons.check,
                            size: 18,
                            color: hasErrors ? colors.error : onFill,
                          )
                        : const SizedBox.shrink(),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        // The badge showing the skill cost
        Positioned(
          right: 2,
          top: 2,
          child: Container(
            constraints: const BoxConstraints(minWidth: 24),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
            decoration: BoxDecoration(
              color: enabled
                ? colors.secondaryContainer
                : colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: border, width: borderWidth),
            ),
            child: Text(
              value?.skill.cost.toString() ?? '',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: enabled
                  ? colors.onSecondaryContainer
                  : colors.onSurfaceVariant,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
