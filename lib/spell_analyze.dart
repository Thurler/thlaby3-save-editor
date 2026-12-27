// ignore_for_file: avoid_print, unreachable_from_main

import 'dart:math';

import 'package:meta/meta.dart';
import 'package:tfields/extensions.dart';
import 'package:thlaby3_save_editor/save/enums/character.dart';
import 'package:thlaby3_save_editor/save/enums/element.dart';
import 'package:thlaby3_save_editor/save/enums/skills/ailment.dart';
import 'package:thlaby3_save_editor/save/enums/skills/attack_reaction.dart';
import 'package:thlaby3_save_editor/save/enums/skills/buff.dart';
import 'package:thlaby3_save_editor/save/enums/skills/conditional_damage.dart';
import 'package:thlaby3_save_editor/save/enums/skills/damage_reaction.dart';
import 'package:thlaby3_save_editor/save/enums/skills/debuff.dart';
import 'package:thlaby3_save_editor/save/enums/skills/element.dart';
import 'package:thlaby3_save_editor/save/enums/skills/focus_reaction.dart';
import 'package:thlaby3_save_editor/save/enums/skills/heal.dart';
import 'package:thlaby3_save_editor/save/enums/skills/ko_reaction.dart';
import 'package:thlaby3_save_editor/save/enums/skills/race.dart';
import 'package:thlaby3_save_editor/save/enums/skills/requirement.dart';
import 'package:thlaby3_save_editor/save/enums/skills/skill.dart';
import 'package:thlaby3_save_editor/save/enums/skills/skill_augment.dart';
import 'package:thlaby3_save_editor/save/enums/skills/stack_count.dart';
import 'package:thlaby3_save_editor/save/enums/skills/stat.dart';
import 'package:thlaby3_save_editor/save/enums/skills/turn_count.dart';
import 'package:thlaby3_save_editor/save/enums/skills/unique.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell_augment.dart';

typedef ConditionalDamageIncrease = ({
  double powMultiply,
  double multiplierMultiply,
  bool Function(SkillReport) conditionCheck,
  List<EffectRequirement> additionalRequirements,
});

/// Run with e.g. `dart lib/spell_analyze.dart renko 64`.
void main(List<String> args) {
  Character character = args.isEmpty
    ? Character.alice
    : Character.values.byName(args.first.toLowerCase());
  Iterable<SkillReport> char = makeReports(
    character,
    level: args.length > 1 ? int.parse(args[1]) : 1000,
  ).values.expand(
    (List<SkillReport> reports) => reports,
  );
  printReports(
    'Damage Report',
    char.where(
      (SkillReport report) =>
          report.dealsDamage && report.hasValidStackAssociation(report.damage),
    ).toList(),
    SkillReport.damageCompareTo,
    (SkillReport report) => report.printReport(report.damage),
  );
  printReports(
    'Healing Report',
    char.where(
      (SkillReport report) =>
          report.providesHealing &&
          report.hasValidStackAssociation(report.heal),
    ).toList(),
    SkillReport.healingCompareTo,
    (SkillReport report) => report.printReport(report.heal),
  );
  printReports(
    'MP Healing Report',
    char.where(
      (SkillReport report) =>
          report.providesMpHealing &&
          report.hasValidStackAssociation(report.mpHeal),
    ).toList(),
    SkillReport.mpHealingCompareTo,
    (SkillReport report) => report.printReport(report.mpHeal),
  );
  printReports(
    'Buff Report',
    char.where(
      (SkillReport report) =>
          report.providesBuff && report.hasValidStackAssociation(report.buff),
    ).toList(),
    SkillReport.buffCompareTo,
    (SkillReport report) => report.printReport(report.buff),
  );
  printReports(
    'Permanent Buff Report',
    char.where(
      (SkillReport report) =>
          report.providesPermanentBuff &&
          report.hasValidStackAssociation(report.permBuff),
    ).toList(),
    SkillReport.permanentBuffCompareTo,
    (SkillReport report) => report.printReport(report.permBuff),
  );
  printReports(
    'Debuff Report',
    char.where(
      (SkillReport report) =>
          report.providesDebuff &&
          report.hasValidStackAssociation(report.debuff),
    ).toList(),
    SkillReport.debuffCompareTo,
    (SkillReport report) => report.printReport(report.debuff),
  );
  printReports(
    'Permanent Debuff Report',
    char.where(
      (SkillReport report) =>
          report.providesPermanentDebuff &&
          report.hasValidStackAssociation(report.permDebuff),
    ).toList(),
    SkillReport.permanentDebuffCompareTo,
    (SkillReport report) => report.printReport(report.permDebuff),
  );
  printReports(
    'Buff Amplification Report',
    char.where(
      (SkillReport report) =>
          report.amplifiesBuff &&
          report.hasValidStackAssociation(report.buffAmplification),
    ).toList(),
    SkillReport.buffAmplificationCompareTo,
    (SkillReport report) => report.printReport(report.buffAmplification),
  );
  printReports(
    'Debuff Amplification Report',
    char.where(
      (SkillReport report) =>
          report.amplifiesDebuff &&
          report.hasValidStackAssociation(report.debuffAmplification),
    ).toList(),
    SkillReport.debuffAmplificationCompareTo,
    (SkillReport report) => report.printReport(report.debuffAmplification),
  );
  printReports(
    'Ailment Duration Amplification Report',
    char.where(
      (SkillReport report) =>
          report.amplifiesAilment &&
          report.hasValidStackAssociation(report.ailmentAmplification),
    ).toList(),
    SkillReport.ailmentAmplificationCompareTo,
    (SkillReport report) => report.printReport(report.ailmentAmplification),
  );
  printReports(
    'ATB Increase Report',
    char.where(
      (SkillReport report) =>
          report.providesAtbIncrease &&
          report.hasValidStackAssociation(report.atbIncrease),
    ).toList(),
    SkillReport.atbIncreaseCompareTo,
    (SkillReport report) => report.printReport(report.atbIncrease),
  );
  printReports(
    'ATB Decrease Report',
    char.where(
      (SkillReport report) =>
          report.providesAtbDecrease &&
          report.hasValidStackAssociation(report.atbDecrease),
    ).toList(),
    SkillReport.atbDecreaseCompareTo,
    (SkillReport report) => report.printReport(report.atbDecrease),
  );
  printReports(
    'Ailment Report',
    char.where(
      (SkillReport report) =>
          report.inflictsAilment &&
          report.hasValidStackAssociation(report.ailment),
    ).toList(),
    SkillReport.ailmentCompareTo,
    (SkillReport report) => report.printReport(report.ailment),
  );
  printReports(
    'Ailment Cleanse Report',
    char.where(
      (SkillReport report) =>
          report.cleansesAilment &&
          report.hasValidStackAssociation(report.ailmentCleanse),
    ).toList(),
    SkillReport.ailmentCleansingCompareTo,
    (SkillReport report) => report.printReport(report.ailmentCleanse),
  );
  printReports(
    'Debuff Cleanse Report',
    char.where(
      (SkillReport report) =>
          report.cleansesDebuff &&
          report.hasValidStackAssociation(report.debuffCleanse),
    ).toList(),
    SkillReport.debuffCleansingCompareTo,
    (SkillReport report) => report.printReport(report.debuffCleanse),
  );
  printReports(
    'Damage Increase Report',
    char.where(
      (SkillReport report) =>
          report.increasesDamage &&
          report.hasValidStackAssociation(report.damageIncrease),
    ).toList(),
    SkillReport.damageIncreaseCompareTo,
    (SkillReport report) => report.printReport(report.damageIncrease),
  );
  printReports(
    'Damage Reduction Report',
    char.where(
      (SkillReport report) =>
          report.reducesDamage &&
          report.hasValidStackAssociation(report.damageReduction),
    ).toList(),
    SkillReport.damageReductionCompareTo,
    (SkillReport report) => report.printReport(report.damageReduction),
  );
  printReports(
    'Stat Increase Report',
    char.where(
      (SkillReport report) =>
          report.increasesStats &&
          report.hasValidStackAssociation(report.statIncrease),
    ).toList(),
    SkillReport.statIncreaseCompareTo,
    (SkillReport report) => report.printReport(report.statIncrease),
  );
  printReports(
    'Resistance Increase Report',
    char.where(
      (SkillReport report) =>
          report.increasesResistances &&
          report.hasValidStackAssociation(report.resIncrease),
    ).toList(),
    SkillReport.resistanceIncreaseCompareTo,
    (SkillReport report) => report.printReport(report.resIncrease),
  );
  printReports(
    'Turn Count Increase Report',
    char.where(
      (SkillReport report) =>
          report.increasesTurnCount &&
          report.hasValidStackAssociation(report.turnCountIncrease),
    ).toList(),
    SkillReport.turnCountIncreaseCompareTo,
    (SkillReport report) => report.printReport(report.turnCountIncrease),
  );
  printReports(
    'Stack Count Increase Report',
    char.where(
      (SkillReport report) =>
          report.increasesStackCount &&
          report.hasValidStackAssociation(report.stackCountIncrease),
    ).toList(),
    SkillReport.stackCountIncreaseCompareTo,
    (SkillReport report) => report.printReport(report.stackCountIncrease),
  );
}

Map<UniqueSkill, List<SkillReport>> makeReports(
  Character character, {
  int level = 1000,
  bool applyDamageDealtBuffs = true,
  Map<StackType, int> userStackCaps = const <StackType, int>{},
  Map<String, double>? userDamageBuffIncreases,
}) {
  List<UniqueSkill> baseSkills = <UniqueSkill>[
    basicDirectAttack,
    basicMagicAttack,
  ];
  List<SkillAugment> augments = <SkillAugment>[];
  List<NaturalAugment> naturalAugments = <NaturalAugment>[];
  Set<SkillAugmentSkill> pending = <SkillAugmentSkill>{};
  for (UniqueSkill skill in character.flattenedUniqueSkillsForLevel(level)) {
    if (skill is SkillAugmentSkill) {
      pending.add(skill);
    } else if (skill is SkillAugment) {
      augments.add(skill as SkillAugment);
    } else {
      baseSkills.add(skill);
    }
    if (skill is NaturallyAugmentedSkill) {
      naturalAugments.addAll(skill.naturalAugments);
    }
  }
  // Apply replacements before their dependents, even when they replace
  // natural effects. The original effect is excluded on those branches.
  while (pending.isNotEmpty) {
    List<SkillAugmentSkill> ready = pending.where(
      (SkillAugmentSkill skill) =>
          !skill.requiredAugments.any(pending.contains),
    ).toList();
    if (ready.isEmpty) {
      throw StateError('Cyclic augment requirements for ${character.name}');
    }
    augments.addAll(ready);
    pending.removeAll(ready);
  }
  augments.addAll(naturalAugments);
  Map<UniqueSkill, List<SkillReport>> reportsBySkill =
      <UniqueSkill, List<SkillReport>>{};
  Map<String, double> damageBuffIncreases =
      userDamageBuffIncreases ?? <String, double>{};
  Map<String, double> buffIncreases = <String, double>{};
  Map<String, AilmentData> debuffIncreases = <String, AilmentData>{};
  Map<String, AilmentData> ailmentIncreases = <String, AilmentData>{};
  Map<String, ConditionalDamageIncrease> conditionalDamageIncreases =
      <String, ConditionalDamageIncrease>{};
  for (UniqueSkill baseSkill in baseSkills) {
    UniqueSkill skill = baseSkill is FollowUpTriggererSpell
      ? baseSkill.followUpSpell
      : baseSkill;
    reportsBySkill[skill] = skill is StackBasedSkill
      ? SkillReport.fromStackBasedSkill(skill, character, level, userStackCaps)
      : <SkillReport>[
          SkillReport.fromSkill(
            skill,
            additionalRequirements: baseSkill is FollowUpTriggererSpell
              ? baseSkill.effectRequirements
              : const <EffectRequirement>[],
          ),
        ];
    if (skill is DamageDealtBuffer) {
      damageBuffIncreases[skill.prettyName] =
          (skill as DamageDealtBuffer).dmgDealtBuff;
    }
    if (skill is BuffMultiplierEnhancer) {
      buffIncreases[skill.prettyName] =
          (skill as BuffMultiplierEnhancer).buffDurationIncrease;
    }
    if (skill is DebuffMultiplierEnhancer) {
      DebuffMultiplierEnhancer debuffSkill = skill as DebuffMultiplierEnhancer;
      debuffIncreases[skill.prettyName] = AilmentData(
        duration: debuffSkill.debuffDurationIncrease,
        chance: debuffSkill.debuffChanceIncrease,
      );
    }
    if (skill is AilmentMultiplierEnhancer) {
      AilmentMultiplierEnhancer ailmentSkill =
          skill as AilmentMultiplierEnhancer;
      ailmentIncreases[skill.prettyName] = AilmentData(
        duration: ailmentSkill.durationIncrease,
        chance: ailmentSkill.chanceIncrease,
      );
    }
    if (skill is ConditionalDamageEnhancer) {
      conditionalDamageIncreases[skill.prettyName] = (
        powMultiply: skill is ConditionalPowEnhancer ? skill.powMultiply : 1,
        multiplierMultiply: skill is ConditionalMultiplierEnhancer
          ? skill.multiplierMultiply
          : 1,
        conditionCheck: skill.checkValidReport,
        additionalRequirements: skill is ConditionedEffect
          ? (skill as ConditionedEffect).effectRequirements
          : const <EffectRequirement>[],
      );
    }
  }
  Map<(UniqueSkill, StackType), Set<int>> samples =
      _sharedStackSamples(augments, userStackCaps);
  for (SkillAugment skill in augments) {
    augmentReports(
      reportsBySkill[skill.baseSkill],
      skill,
      character,
      level,
      damageBuffIncreases,
      userStackCaps,
      sharedSamples: skill is StackBasedAugment
        ? samples[(skill.baseSkill, skill.stackType)]
        : null,
    );
    if (skill is ConditionalDamageEnhancerAugment) {
      UniqueSkill baseSkill = skill.baseSkill;
      double pow =
          baseSkill is ConditionalPowEnhancer ? baseSkill.powMultiply : 1;
      double multiplier = baseSkill is ConditionalMultiplierEnhancer
        ? baseSkill.multiplierMultiply
        : 1;
      if (skill is ConditionalPowEnhancerAugment) {
        pow += skill.powMultiply;
      }
      if (skill is ConditionalMultiplierEnhancerAugment) {
        multiplier += skill.multiplierMultiply;
      }
      conditionalDamageIncreases[skill.description] = (
        powMultiply: pow,
        multiplierMultiply: multiplier,
        conditionCheck: skill.checkValidReport,
        additionalRequirements: skill is ConditionedEffect
          ? (skill as ConditionedEffect).effectRequirements
          : baseSkill is ConditionedEffect
            ? (baseSkill as ConditionedEffect).effectRequirements
            : const <EffectRequirement>[],
      );
    }
  }
  if (applyDamageDealtBuffs) {
    for (List<SkillReport> reportList in reportsBySkill.values) {
      reportList.addAll(
        applyDamageDealtBuffsToReports(reportList, damageBuffIncreases),
      );
    }
  }
  for (MapEntry<String, double> entry in buffIncreases.entries) {
    for (List<SkillReport> reportList in reportsBySkill.values) {
      List<SkillReport> newReports = reportList.map(
        (SkillReport report) => report.augmentForBuffs(entry.value, entry.key),
      ).nonNulls.toList();
      reportList.addAll(newReports);
    }
  }
  for (MapEntry<String, AilmentData> entry in debuffIncreases.entries) {
    for (List<SkillReport> reportList in reportsBySkill.values) {
      List<SkillReport> newReports = reportList.map(
        (SkillReport report) =>
            report.augmentForDebuffs(entry.value, entry.key),
      ).nonNulls.toList();
      reportList.addAll(newReports);
    }
  }
  for (MapEntry<String, AilmentData> entry in ailmentIncreases.entries) {
    for (List<SkillReport> reportList in reportsBySkill.values) {
      List<SkillReport> newReports = reportList.map(
        (SkillReport report) =>
            report.augmentForAilment(entry.value, entry.key),
      ).nonNulls.toList();
      reportList.addAll(newReports);
    }
  }
  for (MapEntry<String, ConditionalDamageIncrease> entry
      in conditionalDamageIncreases.entries) {
    for (List<SkillReport> reportList in reportsBySkill.values) {
      List<SkillReport> augmentedReports = <SkillReport>[];
      for (SkillReport report in reportList) {
        if (!entry.value.conditionCheck(report)) {
          continue;
        }
        SkillReport? newReport =
            report.augmentForConditionalDamage(entry.value, entry.key);
        if (newReport != null) {
          augmentedReports.add(newReport);
        }
      }
      reportList.addAll(augmentedReports);
    }
  }
  return reportsBySkill;
}

List<SkillReport> applyDamageDealtBuffsToReports(
  List<SkillReport> reportList,
  Map<String, double> damageBuffIncreases,
) {
  List<SkillReport> augmentedReports = <SkillReport>[];
  for (MapEntry<String, double> entry in damageBuffIncreases.entries) {
    augmentedReports.addAll(
      reportList.map(
        (SkillReport report) =>
            report.augmentForDamageDealt(entry.value, entry.key),
      ).nonNulls,
    );
  }
  return augmentedReports;
}

void augmentReports(
  List<SkillReport>? currentReports,
  SkillAugment skill,
  Character character,
  int maxLevel,
  Map<String, double> damageBuffIncreases,
  Map<StackType, int> userStackCaps, {
  Set<int>? sharedSamples,
}) {
  List<SkillReport> augmentedReports;
  if (skill is StackBasedAugment) {
    Set<int> stacks =
        sharedSamples ?? makeStacksForStackBasedEffect(skill, userStackCaps);
    augmentedReports = <SkillReport>[];
    for (int stackCount in stacks) {
      augmentedReports.addAll(
        currentReports?.map(
          (SkillReport report) =>
              report.augmentForStacks(skill, character, maxLevel, stackCount),
        ).nonNulls.toList() ?? <SkillReport>[],
      );
    }
  } else {
    augmentedReports = currentReports?.map(
      (SkillReport report) => report.augment(skill, character, maxLevel),
    ).nonNulls.toList() ?? <SkillReport>[];
  }
  if (skill is NaturalAugmentChain) {
    for (NaturalAugment chainSkill in skill.chainAugments) {
      augmentReports(
        augmentedReports,
        chainSkill,
        character,
        maxLevel,
        damageBuffIncreases,
        userStackCaps,
      );
    }
  }
  currentReports?.addAll(augmentedReports);
  // Read the actual results so replacements and prerequisite bonuses are
  // counted once, without treating unrelated unlocks as damage buffs.
  if (skill is DamageDealtBuffAugment) {
    for (SkillReport report in augmentedReports) {
      String label = skill.description;
      if (skill case StackBasedAugment effect) {
        StackType type = effect.stackType;
        int count = report.stackCounts[type]!;
        if (effect.effectForStacks(count) == 0) {
          continue;
        }
        label += ' (${type.reportChar}: $count)';
      }
      damageBuffIncreases[label] =
          report.damageIncrease.damageIncreasedBuff.percent;
    }
  }
}

Set<int> makeStacksForStackBasedEffect(
  StackBasedEffect skill,
  Map<StackType, int> userStackCaps,
) {
  int? userCap = userStackCaps[skill.stackType];
  int? cap = skill.stackCountCap;
  if (userCap != null) {
    cap = max(0, min(userCap, cap ?? userCap));
  }
  int requirement = skill.stackCountRequirement;
  if (cap != null && cap <= requirement) {
    return <int>{0, cap};
  }
  Set<int> stacks = <int>{
    0,
    ...skill.stackType.hardcodedStackSamples.map(
      (int sample) => requirement + sample,
    ),
  };
  if (cap == null) {
    stacks.addAll(
      skill.stackType.samplesForNoCap.map((int sample) => requirement + sample),
    );
  } else {
    stacks.add(cap);
    int gap = cap - requirement;
    stacks.addAll(
      skill.stackType.samplesForGap(gap).map(
        (int sample) => requirement + sample,
      ),
    );
  }
  return stacks;
}

Map<(UniqueSkill, StackType), Set<int>> _sharedStackSamples(
  List<SkillAugment> augments,
  Map<StackType, int> userStackCaps,
) {
  // Effects sharing a counter must be evaluated at the same samples, even
  // if one effect reaches its own cap before the others.
  Map<(UniqueSkill, StackType), Set<int>> samples =
      <(UniqueSkill, StackType), Set<int>>{};
  for (StackBasedAugment effect in augments.whereType<StackBasedAugment>()) {
    Set<int> counts = samples[(effect.baseSkill, effect.stackType)] ??= <int>{};
    counts.addAll(makeStacksForStackBasedEffect(effect, userStackCaps));
    // Sample the first permitted cast and the first cast at full strength.
    UniqueSkill base = effect.baseSkill;
    int? limit = userStackCaps[effect.stackType];
    void sample(int count) {
      if (limit == null || count <= limit) {
        counts.add(count);
      }
    }

    if (base is ConditionedEffect) {
      ConditionedEffect baseEffect = base as ConditionedEffect;
      for (EffectRequirement requirement in baseEffect.effectRequirements) {
        if (
          requirement is StackCountRequirement &&
          requirement.stackType == effect.stackType
        ) {
          sample(requirement.stackCount);
        }
      }
    }
    if (effect.stackType == StackType.turns && base is ConditionedSpellSkill) {
      Iterable<TurnMultipleRequirement> multipleRequirement =
          base.castRequirements.whereType<TurnMultipleRequirement>();
      for (TurnMultipleRequirement requirement in multipleRequirement) {
        int step = requirement.multipleOf;
        int maxCount = counts.reduce(max);
        for (int turn = step; turn <= maxCount; turn += step) {
          sample(turn);
        }
        sample((maxCount / step).ceil() * step);
      }
    }
  }
  for (SkillAugment skill in augments) {
    if (skill is ConditionedEffect) {
      ConditionedEffect effectSkill = skill as ConditionedEffect;
      Iterable<TurnCountRequirement> countRequirements =
          effectSkill.effectRequirements.whereType<TurnCountRequirement>();
      for (TurnCountRequirement requirement in countRequirements) {
        int turn = requirement.turnCount;
        if (turn <= (userStackCaps[StackType.turns] ?? turn)) {
          samples[(skill.baseSkill, StackType.turns)]?.add(turn);
        }
      }
    }
  }
  return samples;
}

void printReports(
  String reportHeader,
  List<SkillReport> reports,
  int Function(SkillReport, SkillReport) sortFunction,
  String Function(SkillReport) reportToString, {
  bool printReportsWithIdenticalEffects = false,
}) {
  print('=== $reportHeader ===');
  // For identical effects, show the variant requiring the fewest extras.
  reports.sort((SkillReport a, SkillReport b) {
    int order = sortFunction(a, b);
    if (order != 0) {
      return order;
    }
    int aCount = a.requirements.length + a.augments.length;
    int bCount = b.requirements.length + b.augments.length;
    return aCount.compareTo(bCount);
  });
  SkillReport? previous;
  for (SkillReport report in reports) {
    if (
      previous == null ||
      sortFunction(report, previous) != 0 ||
      printReportsWithIdenticalEffects
    ) {
      print(reportToString(report));
      previous = report;
    }
  }
  print('');
}

class SkillReport {
  // Common data attributes
  final UniqueSkill baseSkill;
  final List<SkillAugment> baseAugments;
  final List<SkillAugment> augments;
  final List<String> requirements;
  double probability;
  int mpCost;
  int tpCost;
  int delay;
  List<Element> elements;
  ReportEffectRange effectRange;
  int cooldown;
  int accModifier;
  Map<StackType, int> stackCounts;

  // Subreports
  final DamageReport damage;
  final HealReport heal;
  final MpHealReport mpHeal;
  final BuffReport buff;
  final PermBuffReport permBuff;
  final DebuffReport debuff;
  final PermDebuffReport permDebuff;
  final BuffAmplificationReport buffAmplification;
  final DebuffAmplificationReport debuffAmplification;
  final AilmentAmplificationReport ailmentAmplification;
  final AtbIncreaseReport atbIncrease;
  final AtbDecreaseReport atbDecrease;
  final AilmentReport ailment;
  final AilmentCleanseReport ailmentCleanse;
  final DebuffCleanseReport debuffCleanse;
  final DamageIncreaseReport damageIncrease;
  final DamageReductionReport damageReduction;
  final StatIncreaseReport statIncrease;
  final ResistanceIncreaseReport resIncrease;
  final TurnCountIncreaseReport turnCountIncrease;
  final StackCountIncreaseReport stackCountIncrease;

  SkillReport({
    required this.probability,
    required this.baseSkill,
    required this.mpCost,
    required this.tpCost,
    required this.delay,
    required this.elements,
    required this.effectRange,
    required this.cooldown,
    required this.accModifier,
    required this.baseAugments,
    required this.augments,
    required this.requirements,
    required this.damage,
    required this.heal,
    required this.mpHeal,
    required this.buff,
    required this.permBuff,
    required this.debuff,
    required this.permDebuff,
    required this.buffAmplification,
    required this.debuffAmplification,
    required this.ailmentAmplification,
    required this.atbIncrease,
    required this.atbDecrease,
    required this.ailment,
    required this.ailmentCleanse,
    required this.debuffCleanse,
    required this.damageIncrease,
    required this.damageReduction,
    required this.statIncrease,
    required this.resIncrease,
    required this.turnCountIncrease,
    required this.stackCountIncrease,
    required this.stackCounts,
  });

  SkillReport.fromSkill(
    UniqueSkill skill, {
    List<EffectRequirement> additionalRequirements =
        const <EffectRequirement>[],
  }) :
    probability = 100,
    baseSkill = skill,
    mpCost = skill is SpellSkill ? skill.mpCost : 0,
    tpCost = skill is TpConsumer ? (skill as TpConsumer).tpConsumed : 0,
    delay = skill is SpellSkill ? skill.delay : -1,
    elements =
        skill is SpellSkill ? skill.elements.toList() : const <Element>[],
    effectRange = switch (skill) {
      SpellSkill() => ReportEffectRange.fromSpellTargetMode(skill.targetMode),
      KoReactioner() => ReportEffectRange.fromKoEffectRange(
          (skill as KoReactioner).effectRange,
        ),
      CustomRangeEffect() => ReportEffectRange.fromSkillRange(
          (skill as CustomRangeEffect).effectRange,
        ),
      _ => ReportEffectRange.self,
    },
    cooldown = skill is CooldownSpell ? skill.cooldown : 0,
    accModifier = skill is DamageSpell ? skill.accModifier : 0,
    baseAugments = <SkillAugment>[],
    augments = <SkillAugment>[],
    requirements = <String>[
      if (skill is ElementProtectionReactioner)
        '${skill.baseSkill.prettyName} procced',
      if (skill is RaceSlayReactioner) '${skill.baseSkill.prettyName} procced',
      if (skill is FocusReactioner) 'Focus used',
      if (skill is AttackReactioner) 'Damage dealt',
      if (skill is DamageReactioner) 'Damage taken',
      if (skill is KoReactionerSkill) skill.koReactionTriggerString,
      if (skill is TurnCountResetSkill) 'Resets turn counter',
    ],
    stackCounts = const <StackType, int>{},
    damage = DamageReport.fromSkill(skill),
    heal = HealReport.fromSkill(skill),
    mpHeal = MpHealReport.fromSkill(skill),
    buff = BuffReport.fromSkill(skill),
    permBuff = PermBuffReport.fromSkill(skill),
    debuff = DebuffReport.fromSkill(skill),
    permDebuff = PermDebuffReport.fromSkill(skill),
    buffAmplification = BuffAmplificationReport.fromSkill(skill),
    debuffAmplification = DebuffAmplificationReport.fromSkill(skill),
    ailmentAmplification = AilmentAmplificationReport.fromSkill(skill),
    atbIncrease = AtbIncreaseReport.fromSkill(skill),
    atbDecrease = AtbDecreaseReport.fromSkill(skill),
    ailment = AilmentReport.fromSkill(skill),
    ailmentCleanse = AilmentCleanseReport.fromSkill(skill),
    debuffCleanse = DebuffCleanseReport.fromSkill(skill),
    damageIncrease = DamageIncreaseReport.fromSkill(skill),
    damageReduction = DamageReductionReport.fromSkill(skill),
    statIncrease = StatIncreaseReport.fromSkill(skill),
    resIncrease = ResistanceIncreaseReport.fromSkill(skill),
    turnCountIncrease = TurnCountIncreaseReport.fromSkill(skill),
    stackCountIncrease = StackCountIncreaseReport.fromSkill(skill) {
    heal.associatedDamageReport = damage;
    List<EffectRequirement> complexRequirements = <EffectRequirement>[
      ...additionalRequirements,
      if (skill is ConditionedEffect)
        ...(skill as ConditionedEffect).effectRequirements,
      if (skill is ConditionedFocusReactioner)
        ...(skill as ConditionedFocusReactioner).reactionRequirements,
      if (skill is ConditionedDamageReactioner)
        ...(skill as ConditionedDamageReactioner).reactionRequirements,
      if (skill is ConditionedAttackReactioner)
        ...(skill as ConditionedAttackReactioner).reactionRequirements,
      if (skill is ConditionedKoReactioner)
        ...(skill as ConditionedKoReactioner).reactionRequirements,
      if (skill is ConditionedSpellSkill) ...skill.castRequirements,
    ];
    Iterable<RandomNumberRequirement> rngRequirements =
        complexRequirements.whereType<RandomNumberRequirement>();
    for (RandomNumberRequirement rngRequirement in rngRequirements) {
      probability *= rngRequirement.chance / 100;
    }
    for (EffectRequirement requirement in complexRequirements) {
      if (requirement is! RandomNumberRequirement) {
        requirements.add(requirement.toString());
      }
    }
  }

  static List<SkillReport> fromStackBasedSkill(
    StackBasedSkill skill,
    Character character,
    int maxLevel,
    Map<StackType, int> userStackCaps,
  ) {
    SkillReport baseReport = SkillReport.fromSkill(UniqueSkill.dummy).clone(
      baseSkillOverride: skill,
    );
    Set<int> stacks = makeStacksForStackBasedEffect(skill, userStackCaps);
    return stacks.map(
      (int stackCount) =>
          baseReport.augmentForStacks(skill, character, maxLevel, stackCount),
    ).nonNulls.toList();
  }

  SkillReport clone({UniqueSkill? baseSkillOverride}) {
    SkillReport newReport = SkillReport(
      probability: probability,
      baseSkill: baseSkillOverride ?? baseSkill,
      mpCost: mpCost,
      tpCost: tpCost,
      delay: delay,
      elements: elements.toList(),
      effectRange: effectRange,
      cooldown: cooldown,
      accModifier: accModifier,
      damage: damage.clone(),
      heal: heal.clone(),
      mpHeal: mpHeal.clone(),
      buff: buff.clone(),
      permBuff: permBuff.clone(),
      debuff: debuff.clone(),
      permDebuff: permDebuff.clone(),
      buffAmplification: buffAmplification.clone(),
      debuffAmplification: debuffAmplification.clone(),
      ailmentAmplification: ailmentAmplification.clone(),
      atbIncrease: atbIncrease.clone(),
      atbDecrease: atbDecrease.clone(),
      ailment: ailment.clone(),
      ailmentCleanse: ailmentCleanse.clone(),
      debuffCleanse: debuffCleanse.clone(),
      damageIncrease: damageIncrease.clone(),
      damageReduction: damageReduction.clone(),
      statIncrease: statIncrease.clone(),
      resIncrease: resIncrease.clone(),
      turnCountIncrease: turnCountIncrease.clone(),
      stackCountIncrease: stackCountIncrease.clone(),
      baseAugments: baseAugments.toList(),
      augments: augments.toList(),
      requirements: requirements.toList(),
      stackCounts: Map<StackType, int>.from(stackCounts),
    );
    newReport.heal.associatedDamageReport = newReport.damage;
    return newReport;
  }

  SkillReport? _validateAugment(
    SkillAugment augment,
    Character character,
    int maxLevel,
  ) {
    bool alreadyApplied = augments.any(
      (SkillAugment present) => present.runtimeType == augment.runtimeType,
    );
    if (alreadyApplied) {
      return null;
    }

    NaturalAugment? replacedNaturalAugment(SkillAugment candidate) =>
        switch (candidate) {
      NaturalAugmentChainSkill chain => chain.baseAugment,
      SpellNaturalAugmentChainSkill chain => chain.baseAugment,
      _ => null,
    };

    SkillAugment? replacedAugment = augment is SkillAugmentChainSkill
      ? augment.baseAugment
      : replacedNaturalAugment(augment);
    bool originalApplied =
        replacedAugment != null && augments.contains(replacedAugment);
    bool replacementApplied = augment is NaturalAugment &&
        augments.any(
      (SkillAugment other) => replacedNaturalAugment(other) == augment,
    );
    if (originalApplied || replacementApplied) {
      return null;
    }

    if (augment is ConditionedEffect) {
      List<EffectRequirement> requirements =
          (augment as ConditionedEffect).effectRequirements;
      for (EffectRequirement requirement in requirements) {
        if (requirement is LearnedSkillRequirement) {
          UniqueSkill skill = requirement.skill;
          int? level = character.levelGateForSkill(skill)?.level;
          bool skillAvailable = level != null && level <= maxLevel;
          bool requiresLocalAugment =
              skill is SkillAugmentSkill && skill.baseSkill == baseSkill;
          bool missingAugment =
              requiresLocalAugment && !baseAugments.contains(skill);
          if (!skillAvailable || missingAugment) {
            return null;
          }
        }

        bool validStackCounts = stackCounts.entries.every(
          (MapEntry<StackType, int> entry) =>
              _allowsCount(requirement, entry.key, entry.value),
        );
        if (!validStackCounts) {
          return null;
        }
      }
    }

    SkillReport newReport = clone();
    if (augment is SkillAugmentSkill) {
      newReport.baseAugments.add(augment);
      if (augment is SkillAugmentChainSkill) {
        newReport.baseAugments.add(augment.baseAugment);
      }
      bool prerequisitesMet =
          augment.requiredAugments.every(newReport.baseAugments.contains);
      if (!prerequisitesMet) {
        return null;
      }
    }
    return newReport;
  }

  bool applyAugment(SkillAugment augment, double probability) {
    bool didAugment = false;
    // General augments
    if (
      augment is DelayAugment ||
      augment is CooldownAugment ||
      augment is MPCostAugment ||
      augment is TpConsumeAugment ||
      augment is AccuracyAugment ||
      augment is TurnCountResetAugment ||
      augment is ElementAugment
    ) {
      didAugment = true;
      this.probability *= probability / 100;
      // General changes already apply to the entire report.
      probability = 100;
    }
    if (augment is DelayAugment) {
      delay += augment.delay;
    }
    if (augment is CooldownAugment) {
      cooldown += augment.cooldown;
    }
    if (augment is MPCostAugment) {
      mpCost += augment.mpCost;
    }
    if (augment is TpConsumeAugment) {
      tpCost += augment.tpConsumed;
    }
    if (augment is AccuracyAugment) {
      accModifier += augment.accModifier;
    }
    if (augment is ElementAugment) {
      elements.addAll(augment.elements);
    }
    if (didAugment) {
      ReportEffectRange? newRange = checkAugmentRange(augment);
      if (newRange != null) {
        effectRange = newRange;
      }
    }
    // Subreport augments
    didAugment = damage.applyAugment(augment, probability) || didAugment;
    didAugment = heal.applyAugment(augment, probability) || didAugment;
    didAugment = mpHeal.applyAugment(augment, probability) || didAugment;
    didAugment = buff.applyAugment(augment, probability) || didAugment;
    didAugment = permBuff.applyAugment(augment, probability) || didAugment;
    didAugment = debuff.applyAugment(augment, probability) || didAugment;
    didAugment = permDebuff.applyAugment(augment, probability) || didAugment;
    didAugment =
        buffAmplification.applyAugment(augment, probability) || didAugment;
    didAugment =
        debuffAmplification.applyAugment(augment, probability) || didAugment;
    didAugment =
        ailmentAmplification.applyAugment(augment, probability) || didAugment;
    didAugment = atbIncrease.applyAugment(augment, probability) || didAugment;
    didAugment = atbDecrease.applyAugment(augment, probability) || didAugment;
    didAugment = ailment.applyAugment(augment, probability) || didAugment;
    didAugment =
        ailmentCleanse.applyAugment(augment, probability) || didAugment;
    didAugment = debuffCleanse.applyAugment(augment, probability) || didAugment;
    didAugment =
        damageIncrease.applyAugment(augment, probability) || didAugment;
    didAugment =
        damageReduction.applyAugment(augment, probability) || didAugment;
    didAugment = statIncrease.applyAugment(augment, probability) || didAugment;
    didAugment = resIncrease.applyAugment(augment, probability) || didAugment;
    didAugment =
        turnCountIncrease.applyAugment(augment, probability) || didAugment;
    didAugment =
        stackCountIncrease.applyAugment(augment, probability) || didAugment;
    return didAugment;
  }

  bool applyAugmentForStacks(StackBasedEffect effect, int stackCount) {
    bool didAugment = false;
    // Subreport stack augments
    didAugment = damage.applyAugmentForStacks(effect, stackCount) || didAugment;
    didAugment = heal.applyAugmentForStacks(effect, stackCount) || didAugment;
    didAugment = mpHeal.applyAugmentForStacks(effect, stackCount) || didAugment;
    didAugment = buff.applyAugmentForStacks(effect, stackCount) || didAugment;
    didAugment =
        permBuff.applyAugmentForStacks(effect, stackCount) || didAugment;
    didAugment = debuff.applyAugmentForStacks(effect, stackCount) || didAugment;
    didAugment =
        permDebuff.applyAugmentForStacks(effect, stackCount) || didAugment;
    didAugment = buffAmplification.applyAugmentForStacks(effect, stackCount) ||
        didAugment;
    didAugment =
        debuffAmplification.applyAugmentForStacks(effect, stackCount) ||
            didAugment;
    didAugment =
        ailmentAmplification.applyAugmentForStacks(effect, stackCount) ||
            didAugment;
    didAugment =
        atbIncrease.applyAugmentForStacks(effect, stackCount) || didAugment;
    didAugment =
        atbDecrease.applyAugmentForStacks(effect, stackCount) || didAugment;
    didAugment =
        ailment.applyAugmentForStacks(effect, stackCount) || didAugment;
    didAugment =
        ailmentCleanse.applyAugmentForStacks(effect, stackCount) || didAugment;
    didAugment =
        debuffCleanse.applyAugmentForStacks(effect, stackCount) || didAugment;
    didAugment =
        damageIncrease.applyAugmentForStacks(effect, stackCount) || didAugment;
    didAugment =
        damageReduction.applyAugmentForStacks(effect, stackCount) || didAugment;
    didAugment =
        statIncrease.applyAugmentForStacks(effect, stackCount) || didAugment;
    didAugment =
        resIncrease.applyAugmentForStacks(effect, stackCount) || didAugment;
    didAugment = turnCountIncrease.applyAugmentForStacks(effect, stackCount) ||
        didAugment;
    didAugment = stackCountIncrease.applyAugmentForStacks(effect, stackCount) ||
        didAugment;
    return didAugment;
  }

  SkillReport? augment(
    SkillAugment augment,
    Character character,
    int maxLevel,
  ) {
    SkillReport? newReport = _validateAugment(augment, character, maxLevel);
    if (newReport == null) {
      return null;
    }
    double probability = 100;
    if (augment is ConditionedEffect) {
      Iterable<RandomNumberRequirement> rngRequirements =
          (augment as ConditionedEffect).effectRequirements.whereType<
              RandomNumberRequirement>();
      for (RandomNumberRequirement rngRequirement in rngRequirements) {
        probability *= rngRequirement.chance / 100;
      }
    }
    bool didAugment = newReport.applyAugment(augment, probability);
    if (didAugment) {
      newReport.augments.add(augment);
      if (augment is TurnCountResetAugment) {
        newReport.requirements.add('Resets turn counter');
      }
      if (augment is ConditionedEffect) {
        List<EffectRequirement> requirements =
            (augment as ConditionedEffect).effectRequirements;
        for (EffectRequirement requirement in requirements) {
          if (requirement is! RandomNumberRequirement) {
            newReport.requirements.add(requirement.toString());
          }
        }
      }
    }
    return didAugment ? newReport : null;
  }

  static bool _allowsCount(
    EffectRequirement requirement,
    StackType type,
    int count,
  ) {
    if (requirement is StackCountRequirement && requirement.stackType == type) {
      return count >= requirement.stackCount;
    }
    if (type == StackType.turns) {
      if (requirement is TurnCountRequirement) {
        return count >= requirement.turnCount;
      }
      if (requirement is TurnMultipleRequirement) {
        return count % requirement.multipleOf == 0;
      }
    }
    return true;
  }

  bool _allowsStackCount(StackType type, int count) {
    for (Object source in <Object>[baseSkill, ...augments]) {
      Iterable<EffectRequirement> conditions = <EffectRequirement>[
        if (source is ConditionedEffect) ...source.effectRequirements,
        if (source is ConditionedSpellSkill) ...source.castRequirements,
      ];
      for (EffectRequirement condition in conditions) {
        if (!_allowsCount(condition, type, count)) {
          return false;
        }
      }
    }
    return true;
  }

  SkillReport? augmentForStacks(
    StackBasedEffect effect,
    Character character,
    int maxLevel,
    int stackCount,
  ) {
    int? current = stackCounts[effect.stackType];
    if (current != null && current != stackCount) {
      return null;
    }
    if (!_allowsStackCount(effect.stackType, stackCount)) {
      return null;
    }
    if (
      effect.stackType == StackType.targetBuffs ||
      effect.stackType == StackType.targetDebuffs
    ) {
      int? otherCount = switch (effect.stackType) {
        StackType.targetBuffs => stackCounts[StackType.targetDebuffs],
        StackType.targetDebuffs => stackCounts[StackType.targetBuffs],
        _ => null,
      };
      if (otherCount != null && stackCount + otherCount > 700) {
        return null;
      }
    }
    SkillReport? newReport = effect is StackBasedAugment
      ? _validateAugment(effect, character, maxLevel)
      : clone();
    if (newReport == null) {
      return null;
    }
    newReport.stackCounts[effect.stackType] = stackCount;
    bool didAugment = newReport.applyAugmentForStacks(effect, stackCount);
    if (didAugment && effect is StackBasedAugment) {
      newReport.augments.add(effect);
      if (effect is ConditionedEffect) {
        ConditionedEffect conditioned = effect as ConditionedEffect;
        for (EffectRequirement requirement in conditioned.effectRequirements) {
          if (requirement is RandomNumberRequirement) {
            newReport.probability *= requirement.chance / 100;
          } else {
            newReport.requirements.add(requirement.toString());
          }
        }
      }
      if (effect is TurnCountResetAugment) {
        newReport.requirements.add('Resets turn counter');
      }
    }
    return didAugment ? newReport : null;
  }

  SkillReport? augmentForDamageDealt(double multiplier, String requirement) {
    if (damage.power <= 0) {
      return null;
    }
    SkillReport newReport = clone();
    newReport.damage.multiplier *=
        1 + ((multiplier / 100) * damage.multiplierAmplify);
    newReport.requirements.add(requirement);
    return newReport;
  }

  SkillReport? augmentForConditionalDamage(
    ConditionalDamageIncrease increase,
    String requirement,
  ) {
    if (damage.power <= 0) {
      return null;
    }
    SkillReport newReport = clone();
    newReport.damage.atkFactor *= increase.powMultiply;
    newReport.damage.magFactor *= increase.powMultiply;
    newReport.damage.defFactor *= increase.powMultiply;
    newReport.damage.mndFactor *= increase.powMultiply;
    newReport.damage.spdFactor *= increase.powMultiply;
    newReport.damage.multiplier *= increase.multiplierMultiply;
    newReport.requirements.add(requirement);
    newReport.requirements.addAll(
      increase.additionalRequirements.map(
        (EffectRequirement effectRequirement) => effectRequirement.toString(),
      ),
    );
    return newReport;
  }

  SkillReport? augmentForBuffs(double multiplier, String requirement) {
    if (!buff.providesBuff) {
      return null;
    }
    SkillReport newReport = clone();
    newReport.buff.atk *= multiplier;
    newReport.buff.def *= multiplier;
    newReport.buff.mag *= multiplier;
    newReport.buff.mnd *= multiplier;
    newReport.buff.spd *= multiplier;
    newReport.buff.acc *= multiplier;
    newReport.buff.eva *= multiplier;
    newReport.requirements.add(requirement);
    return newReport;
  }

  SkillReport? augmentForDebuffs(AilmentData multiplier, String requirement) {
    if (!debuff.providesDebuff) {
      return null;
    }
    SkillReport newReport = clone();
    newReport.debuff.atk.applyMultiplier(multiplier);
    newReport.debuff.def.applyMultiplier(multiplier);
    newReport.debuff.mag.applyMultiplier(multiplier);
    newReport.debuff.mnd.applyMultiplier(multiplier);
    newReport.debuff.spd.applyMultiplier(multiplier);
    newReport.debuff.acc.applyMultiplier(multiplier);
    newReport.debuff.eva.applyMultiplier(multiplier);
    newReport.requirements.add(requirement);
    return newReport;
  }

  SkillReport? augmentForAilment(AilmentData multiplier, String requirement) {
    if (!ailment.inflictsAilment) {
      return null;
    }
    SkillReport newReport = clone();
    newReport.ailment.psn.applyMultiplier(multiplier);
    newReport.ailment.par.applyMultiplier(multiplier);
    newReport.ailment.hvy.applyMultiplier(multiplier);
    newReport.ailment.sil.applyMultiplier(multiplier);
    newReport.ailment.trr.applyMultiplier(multiplier);
    newReport.ailment.shk *= multiplier.chance;
    newReport.ailment.dth *= multiplier.chance;
    newReport.requirements.add(requirement);
    return newReport;
  }

  Iterable<MapEntry<StackType, int>> get nonZeroStackCounts =>
      stackCounts.entries.where(
    (MapEntry<StackType, int> entry) => entry.value > 0,
  );

  bool hasValidStackAssociation(SkillSubReport<dynamic> subreport) =>
      nonZeroStackCounts.isEmpty || subreport.affectedByStacks;

  bool get dealsDamage => damage._offense > 0 || damage.hpPercentDamage > 0;

  bool get providesHealing => damage._offense < 0 || heal.providesHealing;

  bool get providesMpHealing => mpHeal.providesHealing;

  bool get providesBuff => buff.providesBuff;

  bool get providesPermanentBuff => permBuff.providesBuff;

  bool get providesDebuff => debuff.providesDebuff;

  bool get providesPermanentDebuff => permDebuff.providesDebuff;

  bool get amplifiesBuff => buffAmplification.amplifiesBuff;

  bool get amplifiesDebuff => debuffAmplification.amplifiesDebuff;

  bool get amplifiesAilment => ailmentAmplification.amplifiesAilment;

  bool get providesAtbIncrease => atbIncrease.providesIncrease;

  bool get providesAtbDecrease => atbDecrease.providesDecrease;

  bool get inflictsAilment => ailment.inflictsAilment;

  bool get cleansesAilment => ailmentCleanse.providesCleanse;

  bool get cleansesDebuff => debuffCleanse.providesCleanse;

  bool get increasesDamage => damageIncrease.increasesDamage;

  bool get reducesDamage => damageReduction.reducesDamage;

  bool get increasesStats => statIncrease.increasesStats;

  bool get increasesResistances => resIncrease.increasesResistances;

  bool get increasesTurnCount => turnCountIncrease.increasesTurnCount;

  bool get increasesStackCount => stackCountIncrease.increasesStackCount;

  String _stackString(MapEntry<StackType, int> entry) =>
      '${entry.key.reportChar}: ${entry.value.toString().padLeft(2, '0')}';

  String get _stackCount => nonZeroStackCounts.isNotEmpty
    ? nonZeroStackCounts.map(_stackString).join(' ')
    : '----';

  String _augmentsToString() => augments.isEmpty
    ? ''
    : '\n  - AUGMENTS:\n${augments.map(
        (SkillAugment a) => '    - ${a.description}',
      ).toSet().join('\n')}';

  String _requirementsToString() => requirements.isEmpty
    ? ''
    : '\n  - REQUIREMENTS / SIDE EFFECTS:\n${requirements.map(
        (String requirement) => '    - $requirement',
      ).toSet().join('\n')}';

  String printAugmentsAndRequirements() =>
      '${_augmentsToString()}${_requirementsToString()}';

  String printReport(
    SkillSubReport<dynamic> subreport, {
    bool includeAugmentsAndRequirements = true,
  }) =>
      '${subreport.toReport()} | Dly: $delay | Acc: $accModifier | '
      'Cd: $cooldown | MP: $mpCost | TP: $tpCost | $_stackCount | '
      '${_elementsToString(elements)} | '
      '${(subreport.customRange ?? effectRange).name.upperCaseFirstChar()} | '
      '${baseSkill.prettyName}'
      '${_probabilityToString(probability * subreport.probability / 100)}'
      '${includeAugmentsAndRequirements ? printAugmentsAndRequirements() : ''}';

  static int _commonCompareTo(SkillReport foo, SkillReport bar) {
    int nameCompare =
        foo.baseSkill.prettyName.compareTo(bar.baseSkill.prettyName);
    if (nameCompare != 0) {
      return nameCompare;
    }
    int delayCompare = foo.delay.compareTo(bar.delay);
    if (delayCompare != 0) {
      return -delayCompare;
    }
    int accCompare = foo.accModifier.compareTo(bar.accModifier);
    if (accCompare != 0) {
      return -accCompare;
    }
    int cooldownCompare = foo.cooldown.compareTo(bar.cooldown);
    if (cooldownCompare != 0) {
      return cooldownCompare;
    }
    int mpCompare = foo.mpCost.compareTo(bar.mpCost);
    if (mpCompare != 0) {
      return mpCompare;
    }
    int tpCompare = foo.tpCost.compareTo(bar.tpCost);
    if (tpCompare != 0) {
      return tpCompare;
    }
    if (foo.nonZeroStackCounts.isEmpty && bar.nonZeroStackCounts.isNotEmpty) {
      return -1;
    } else if (
      foo.nonZeroStackCounts.isNotEmpty && bar.nonZeroStackCounts.isEmpty
    ) {
      return 1;
    } else if (
      foo.nonZeroStackCounts.isNotEmpty && bar.nonZeroStackCounts.isNotEmpty
    ) {
      MapEntry<StackType, int> fooEntry = foo.nonZeroStackCounts.first;
      MapEntry<StackType, int> barEntry = bar.nonZeroStackCounts.first;
      int keyCompare = fooEntry.key.index.compareTo(barEntry.key.index);
      if (keyCompare != 0) {
        return keyCompare;
      }
      int valueCompare = fooEntry.value.compareTo(barEntry.value);
      if (valueCompare != 0) {
        return -valueCompare;
      }
    }
    int elementCompare = foo.elements.length.compareTo(bar.elements.length);
    if (elementCompare != 0) {
      return -elementCompare;
    }
    int stacks = foo._stackCount.compareTo(bar._stackCount);
    if (stacks != 0) {
      return stacks;
    }
    return -foo.probability.compareTo(bar.probability);
  }

  static int damageCompareTo(SkillReport foo, SkillReport bar) {
    int damageCompare = foo.damage.compareTo(bar.damage);
    if (damageCompare != 0) {
      return -damageCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int healingCompareTo(SkillReport foo, SkillReport bar) {
    int healCompare = foo.heal.compareTo(bar.heal);
    if (healCompare != 0) {
      return -healCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int mpHealingCompareTo(SkillReport foo, SkillReport bar) {
    int healCompare = foo.mpHeal.compareTo(bar.mpHeal);
    if (healCompare != 0) {
      return -healCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int buffCompareTo(SkillReport foo, SkillReport bar) {
    int buffCompare = foo.buff.compareTo(bar.buff);
    if (buffCompare != 0) {
      return -buffCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int permanentBuffCompareTo(SkillReport foo, SkillReport bar) {
    int buffCompare = foo.permBuff.compareTo(bar.permBuff);
    if (buffCompare != 0) {
      return -buffCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int debuffCompareTo(SkillReport foo, SkillReport bar) {
    int debuffCompare = foo.debuff.compareTo(bar.debuff);
    if (debuffCompare != 0) {
      return -debuffCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int permanentDebuffCompareTo(SkillReport foo, SkillReport bar) {
    int debuffCompare = foo.permDebuff.compareTo(bar.permDebuff);
    if (debuffCompare != 0) {
      return -debuffCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int buffAmplificationCompareTo(SkillReport foo, SkillReport bar) {
    int buffAmpCompare = foo.buffAmplification.compareTo(bar.buffAmplification);
    if (buffAmpCompare != 0) {
      return -buffAmpCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int debuffAmplificationCompareTo(SkillReport foo, SkillReport bar) {
    int debuffAmpCompare =
        foo.debuffAmplification.compareTo(bar.debuffAmplification);
    if (debuffAmpCompare != 0) {
      return -debuffAmpCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int ailmentAmplificationCompareTo(SkillReport foo, SkillReport bar) {
    int ailmentAmpCompare =
        foo.ailmentAmplification.compareTo(bar.ailmentAmplification);
    if (ailmentAmpCompare != 0) {
      return -ailmentAmpCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int atbIncreaseCompareTo(SkillReport foo, SkillReport bar) {
    int atbCompare = foo.atbIncrease.compareTo(bar.atbIncrease);
    if (atbCompare != 0) {
      return -atbCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int atbDecreaseCompareTo(SkillReport foo, SkillReport bar) {
    int atbCompare = foo.atbDecrease.compareTo(bar.atbDecrease);
    if (atbCompare != 0) {
      return -atbCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int ailmentCompareTo(SkillReport foo, SkillReport bar) {
    int ailmentCompare = foo.ailment.compareTo(bar.ailment);
    if (ailmentCompare != 0) {
      return -ailmentCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int ailmentCleansingCompareTo(SkillReport foo, SkillReport bar) {
    int cleanseCompare = foo.ailmentCleanse.compareTo(bar.ailmentCleanse);
    if (cleanseCompare != 0) {
      return -cleanseCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int debuffCleansingCompareTo(SkillReport foo, SkillReport bar) {
    int cleanseCompare = foo.debuffCleanse.compareTo(bar.debuffCleanse);
    if (cleanseCompare != 0) {
      return -cleanseCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int damageIncreaseCompareTo(SkillReport foo, SkillReport bar) {
    int damageCompare = foo.damageIncrease.compareTo(bar.damageIncrease);
    if (damageCompare != 0) {
      return -damageCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int damageReductionCompareTo(SkillReport foo, SkillReport bar) {
    int damageCompare = foo.damageReduction.compareTo(bar.damageReduction);
    if (damageCompare != 0) {
      return -damageCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int statIncreaseCompareTo(SkillReport foo, SkillReport bar) {
    int statCompare = foo.statIncrease.compareTo(bar.statIncrease);
    if (statCompare != 0) {
      return -statCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int resistanceIncreaseCompareTo(SkillReport foo, SkillReport bar) {
    int resCompare = foo.resIncrease.compareTo(bar.resIncrease);
    if (resCompare != 0) {
      return -resCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int turnCountIncreaseCompareTo(SkillReport foo, SkillReport bar) {
    int turnCountCompare =
        foo.turnCountIncrease.compareTo(bar.turnCountIncrease);
    if (turnCountCompare != 0) {
      return -turnCountCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int stackCountIncreaseCompareTo(SkillReport foo, SkillReport bar) {
    int stackCountCompare =
        foo.stackCountIncrease.compareTo(bar.stackCountIncrease);
    if (stackCountCompare != 0) {
      return -stackCountCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static ReportEffectRange? checkAugmentRange(SkillAugment augment) {
    AugmentRange? newRange;
    if (augment is CustomAugmentRange) {
      newRange = augment.augmentRange;
    } else if (
      augment is SpellNaturalAugmentChainSkill &&
      augment.baseAugment is CustomAugmentRange
    ) {
      newRange = (augment.baseAugment as CustomAugmentRange).augmentRange;
    }
    return newRange != null
      ? ReportEffectRange.fromAugmentRange(newRange)
      : null;
  }
}

class PercentDuration implements Comparable<PercentDuration> {
  double percent;
  int duration;
  bool isContinuous;

  PercentDuration({
    required this.duration,
    required this.percent,
    this.isContinuous = false,
  });

  PercentDuration.continuous(this.percent) : isContinuous = true, duration = -1;

  PercentDuration clone() => PercentDuration(
    duration: duration,
    percent: percent,
    isContinuous: isContinuous,
  );

  PercentDuration.zero() : duration = 0, percent = 0, isContinuous = false;

  @override
  String toString() => percent > 0
    ? '${percent.toStringAsFixed(1)}% (${isContinuous ? 'Inf' : duration})'
    : '--';

  @override
  int compareTo(PercentDuration other) {
    int percentCompare = percent.compareTo(other.percent);
    if (percentCompare != 0) {
      return percentCompare;
    }
    if (isContinuous && !other.isContinuous) {
      return 1;
    } else if (!isContinuous && other.isContinuous) {
      return -1;
    }
    return duration.compareTo(other.duration);
  }
}

class AilmentData implements Comparable<AilmentData> {
  double duration;
  double chance;

  AilmentData({required this.duration, required this.chance});

  AilmentData clone() => AilmentData(duration: duration, chance: chance);

  AilmentData.zero() : duration = 0, chance = 0;

  @override
  String toString() => chance > 0
    ? '${duration.toStringAsFixed(0)} (${chance.toStringAsFixed(1)}%)'
    : '--';

  @override
  int compareTo(AilmentData other) {
    int durationCompare = duration.compareTo(other.duration);
    if (durationCompare != 0) {
      return durationCompare;
    }
    return chance.compareTo(other.chance);
  }

  void applyMultiplier(AilmentData multiplier) {
    duration *= multiplier.duration;
    chance *= multiplier.chance;
  }
}

class PermanentBuff implements Comparable<PermanentBuff> {
  double percent;
  double cap;

  PermanentBuff({required this.percent, required this.cap});

  PermanentBuff clone() => PermanentBuff(percent: percent, cap: cap);

  PermanentBuff.zero() : percent = 0, cap = 0;

  @override
  String toString() => percent > 0
    ? '${percent.toStringAsFixed(0)} '
        '(${cap.isFinite ? cap.toStringAsFixed(0) : '--'})'
    : '--';

  @override
  int compareTo(PermanentBuff other) {
    int percentCompare = percent.compareTo(other.percent);
    if (percentCompare != 0) {
      return percentCompare;
    }
    return cap.compareTo(other.cap);
  }
}

enum ReportEffectRange {
  self,
  counter,
  followUp,
  singleEnemy,
  rowEnemy,
  rowEnemyDiminished,
  allEnemies,
  singleAlly,
  allAlliesDiminished,
  allAlliesMinusSelf,
  allAllies,
  backline,
  party;

  factory ReportEffectRange.fromSkillRange(SkillRange range) => switch (range) {
    SkillRange.frontline => ReportEffectRange.allAllies,
    SkillRange.allEnemies => ReportEffectRange.allEnemies,
  };

  factory ReportEffectRange.fromKoEffectRange(KoEffectRange range) =>
      switch (range) {
    KoEffectRange.self => ReportEffectRange.self,
    KoEffectRange.frontline => ReportEffectRange.allAllies,
    KoEffectRange.frontlineMinusSelf => ReportEffectRange.allAlliesMinusSelf,
    KoEffectRange.backline => ReportEffectRange.backline,
  };

  factory ReportEffectRange.fromSpellTargetMode(SpellTargetMode mode) =>
      switch (mode) {
    SpellTargetMode.self => ReportEffectRange.self,
    SpellTargetMode.counter => ReportEffectRange.counter,
    SpellTargetMode.followUp => ReportEffectRange.followUp,
    SpellTargetMode.singleEnemy => ReportEffectRange.singleEnemy,
    SpellTargetMode.rowEnemyDiminished => ReportEffectRange.rowEnemyDiminished,
    SpellTargetMode.rowEnemy => ReportEffectRange.rowEnemy,
    SpellTargetMode.allEnemies => ReportEffectRange.allEnemies,
    SpellTargetMode.singleAlly => ReportEffectRange.singleAlly,
    SpellTargetMode.allAlliesDiminished =>
      ReportEffectRange.allAlliesDiminished,
    SpellTargetMode.allAllies => ReportEffectRange.allAllies,
  };

  factory ReportEffectRange.fromAugmentRange(AugmentRange range) =>
      switch (range) {
    AugmentRange.self => ReportEffectRange.self,
    AugmentRange.frontline => ReportEffectRange.allAllies,
    AugmentRange.frontlineMinusSelf => ReportEffectRange.allAlliesMinusSelf,
    AugmentRange.allEnemies => ReportEffectRange.allEnemies,
  };

  factory ReportEffectRange.fromInitiativeRange(InitiativeRange range) =>
      switch (range) {
    InitiativeRange.self => ReportEffectRange.self,
    InitiativeRange.frontline => ReportEffectRange.allAllies,
  };

  factory ReportEffectRange.fromBuffAmplificationRange(
    BuffAmplificationRange range,
  ) =>
      switch (range) {
    BuffAmplificationRange.self => ReportEffectRange.self,
    BuffAmplificationRange.counter => ReportEffectRange.counter,
    BuffAmplificationRange.followUp => ReportEffectRange.followUp,
    BuffAmplificationRange.singleAlly => ReportEffectRange.singleAlly,
    BuffAmplificationRange.frontline => ReportEffectRange.allAllies,
    BuffAmplificationRange.singleEnemy => ReportEffectRange.singleEnemy,
    BuffAmplificationRange.rowEnemy => ReportEffectRange.rowEnemy,
    BuffAmplificationRange.allEnemies => ReportEffectRange.allEnemies,
  };

  factory ReportEffectRange.fromDebuffAmplificationRange(
    DebuffAmplificationRange range,
  ) =>
      switch (range) {
    DebuffAmplificationRange.frontline => ReportEffectRange.allAllies,
    DebuffAmplificationRange.allEnemies => ReportEffectRange.allEnemies,
  };
}

abstract class SkillSubReport<R extends SkillSubReport<R>>
    implements Comparable<R> {
  double probability;

  bool affectedByStacks;

  ReportEffectRange? customRange;

  SkillSubReport({
    required this.probability,
    required this.affectedByStacks,
    this.customRange,
  });

  SkillSubReport.fromSkill({this.customRange}) :
    probability = 100,
    affectedByStacks = false;

  R clone();

  void _applyCustomRange(SkillAugment augment) {
    ReportEffectRange? newRange = SkillReport.checkAugmentRange(augment);
    if (newRange != null) {
      customRange = newRange;
    }
  }

  @nonVirtual
  bool applyAugment(SkillAugment augment, double probability) {
    bool didAugment = applyAugmentEffects(augment);
    if (didAugment) {
      this.probability *= probability / 100;
      if (augment case ConditionedEffect effect) {
        affectedByStacks |= effect.effectRequirements.any(
          (EffectRequirement condition) =>
              condition is TurnCountRequirement ||
              condition is StackCountRequirement,
        );
      }
      _applyCustomRange(augment);
    }
    return didAugment;
  }

  bool applyAugmentEffects(SkillAugment augment);

  @nonVirtual
  bool applyAugmentForStacks(StackBasedEffect effect, int stackCount) {
    bool didAugment = applyAugmentEffectsForStacks(effect, stackCount);
    if (didAugment) {
      affectedByStacks = true;
      if (effect is StackBasedAugment) {
        _applyCustomRange(effect);
      }
    }
    return didAugment;
  }

  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount);

  String toReport();

  List<Comparable<dynamic>> get comparisonAttributes;

  @override
  @nonVirtual
  int compareTo(R other) {
    List<Comparable<dynamic>> att = comparisonAttributes;
    List<Comparable<dynamic>> otherAtt = other.comparisonAttributes;
    for (int i = 0; i < min(att.length, otherAtt.length); i++) {
      int attCompare = att[i].compareTo(otherAtt[i]);
      if (attCompare != 0) {
        return attCompare;
      }
    }
    if (att.length != otherAtt.length) {
      return att.length.compareTo(otherAtt.length);
    }
    int probabilityCompare = probability.compareTo(other.probability);
    if (probabilityCompare != 0) {
      return probabilityCompare;
    }
    return 0;
  }
}

class DamageReport extends SkillSubReport<DamageReport> {
  double multiplierAmplify;
  double multiplier;
  double defGuard;
  double mndGuard;
  double atkFactor;
  double magFactor;
  double defFactor;
  double mndFactor;
  double spdFactor;
  double hpPercentDamage;

  DamageReport({
    required super.probability,
    required super.affectedByStacks,
    required this.multiplier,
    required this.defGuard,
    required this.mndGuard,
    required this.atkFactor,
    required this.magFactor,
    required this.defFactor,
    required this.mndFactor,
    required this.spdFactor,
    required this.hpPercentDamage,
    required this.multiplierAmplify,
    super.customRange,
  });

  DamageReport.fromSkill(UniqueSkill skill) :
    multiplier = skill is DamageSpell ? skill.multiplier : 0,
    defGuard = skill is DamageSpell ? skill.defGuard : 0,
    mndGuard = skill is DamageSpell ? skill.mndGuard : 0,
    atkFactor = skill is DirectSpell ? skill.atkFactor : 0,
    magFactor = skill is MagicSpell ? skill.magFactor : 0,
    defFactor = skill is OtherFactorSpell ? skill.defFactor : 0,
    mndFactor = skill is OtherFactorSpell ? skill.mndFactor : 0,
    spdFactor = skill is OtherFactorSpell ? skill.spdFactor : 0,
    hpPercentDamage = skill is HpPercentDamageSpell ? skill.hpPercentDamage : 0,
    multiplierAmplify =
        skill is DamageDealtAmplifier ? skill.dmgDealtAmplification : 1,
    super.fromSkill();

  double get _offense =>
      atkFactor + magFactor + defFactor + mndFactor + spdFactor;

  double get _defense => defGuard + mndGuard;

  double get power => (_offense / 100) * (multiplier / 100);

  double get pierce => _defense > 0 ? _offense / _defense : double.infinity;

  @override
  DamageReport clone() => DamageReport(
    probability: probability,
    affectedByStacks: affectedByStacks,
    customRange: customRange,
    multiplier: multiplier,
    defGuard: defGuard,
    mndGuard: mndGuard,
    atkFactor: atkFactor,
    magFactor: magFactor,
    defFactor: defFactor,
    mndFactor: mndFactor,
    spdFactor: spdFactor,
    hpPercentDamage: hpPercentDamage,
    multiplierAmplify: multiplierAmplify,
  );

  @override
  bool applyAugmentEffects(SkillAugment augment) {
    bool didAugment = false;
    if (augment is DamageDealtAmplifyAugment) {
      didAugment = true;
      multiplierAmplify *= augment.dmgDealtAmplification;
    }
    if (augment is MultiplierAugment) {
      didAugment = true;
      multiplier += augment.multiplier;
    }
    if (augment is MultiplierMultiplyAugment) {
      didAugment = true;
      multiplier *= augment.multiplier;
    }
    if (augment is GuardAugment) {
      didAugment = true;
      defGuard += augment.defGuard;
      mndGuard += augment.mndGuard;
    }
    if (augment is PowAugment) {
      didAugment = true;
      if (atkFactor > 0) {
        atkFactor += augment.pow;
      }
      if (magFactor > 0) {
        magFactor += augment.pow;
      }
      if (defFactor > 0) {
        defFactor += augment.pow;
      }
      if (mndFactor > 0) {
        mndFactor += augment.pow;
      }
      if (spdFactor > 0) {
        spdFactor += augment.pow;
      }
    }
    if (augment is PowMultiplyAugment) {
      didAugment = true;
      atkFactor *= augment.pow;
      magFactor *= augment.pow;
      defFactor *= augment.pow;
      mndFactor *= augment.pow;
      spdFactor *= augment.pow;
    }
    if (augment is HpPercentDamageAugment) {
      didAugment = true;
      hpPercentDamage += augment.hpPercentDamage;
    }
    return didAugment;
  }

  @override
  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount) {
    bool didAugment = false;
    if (effect is MultiplierMultiplyPerStackAugment) {
      didAugment = true;
      multiplier *= effect.multiplierForStacks(stackCount);
    }
    if (effect is PowIncreasePerStackAugment) {
      didAugment = true;
      double increaseFactor = effect.powForStacks(stackCount);
      if (atkFactor > 0) {
        atkFactor += increaseFactor;
      }
      if (magFactor > 0) {
        magFactor += increaseFactor;
      }
      if (defFactor > 0) {
        defFactor += increaseFactor;
      }
      if (mndFactor > 0) {
        mndFactor += increaseFactor;
      }
      if (spdFactor > 0) {
        spdFactor += increaseFactor;
      }
    }
    if (effect is PowMultiplyPerStackAugment) {
      didAugment = true;
      double increaseFactor = effect.powForStacks(stackCount);
      atkFactor *= increaseFactor;
      magFactor *= increaseFactor;
      defFactor *= increaseFactor;
      mndFactor *= increaseFactor;
      spdFactor *= increaseFactor;
    }
    return didAugment;
  }

  @override
  List<Comparable<dynamic>> get comparisonAttributes =>
      <Comparable<dynamic>>[power, pierce, hpPercentDamage];

  @override
  String toReport() => 'Pow: ${power > 0 ? power.toStringAsFixed(2) : '--'} | '
      'Prc: ${pierce.isFinite ? pierce.toStringAsFixed(2) : '--'} | '
      'Pct: ${hpPercentDamage > 0 ? _percentToString(hpPercentDamage) : '--'}';
}

class HealReport extends SkillSubReport<HealReport> {
  double percentDrain;
  PercentDuration hpRegen;
  double percentHeal;
  late DamageReport associatedDamageReport;

  HealReport({
    required super.probability,
    required super.affectedByStacks,
    required this.percentDrain,
    required this.hpRegen,
    required this.percentHeal,
    super.customRange,
  });

  HealReport.fromSkill(Skill skill) :
    percentDrain = skill is HpDrainSpell ? skill.hpDrainPercent : 0,
    hpRegen = skill is HpRegenBuffer
      ? PercentDuration(
          percent: (skill as HpRegenBuffer).hpRegen,
          duration: (skill as HpRegenBuffer).hpRegenDuration,
        )
      : PercentDuration.zero(),
    percentHeal =
        skill is PercentHealer ? (skill as PercentHealer).healPercent : 0,
    super.fromSkill();

  bool get providesHealing =>
      percentDrain > 0 || hpRegen.percent > 0 || percentHeal > 0;

  @override
  HealReport clone() => HealReport(
    probability: probability,
    affectedByStacks: affectedByStacks,
    customRange: customRange,
    percentDrain: percentDrain,
    hpRegen: hpRegen.clone(),
    percentHeal: percentHeal,
  );

  double get power => associatedDamageReport.power;

  @override
  bool get affectedByStacks =>
      super.affectedByStacks || associatedDamageReport.affectedByStacks;

  @override
  bool applyAugmentEffects(SkillAugment augment) {
    bool didAugment = false;
    if (augment is HpDrainAugment) {
      didAugment = true;
      percentDrain += augment.hpDrainPercent;
    }
    if (augment is HpRegenBuffAugment) {
      didAugment = true;
      hpRegen.percent += augment.hpRegen;
      hpRegen.duration += augment.hpRegenDuration;
    }
    if (augment is PercentHealAugment) {
      didAugment = true;
      percentHeal += augment.healPercent;
    }
    return didAugment;
  }

  @override
  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount) {
    bool didAugment = false;
    if (effect is PercentHealPerStackEffect) {
      didAugment = true;
      percentHeal += effect.healPercentForStacks(stackCount);
    }
    return didAugment;
  }

  @override
  List<Comparable<dynamic>> get comparisonAttributes => <Comparable<dynamic>>[
    associatedDamageReport.power < 0 ? -associatedDamageReport.power : 0,
    percentHeal,
    hpRegen,
    percentDrain,
  ];

  @override
  String toReport() =>
      'Pow: ${power < 0 ? (-power).toStringAsFixed(2) : '--'} | '
      'Fix: ${_percentToString(percentHeal)} | '
      'Rgn: $hpRegen | Drn: ${_percentToString(percentDrain)}';
}

class MpHealReport extends SkillSubReport<MpHealReport> {
  double percentHeal;
  int flatHeal;

  MpHealReport({
    required super.probability,
    required super.affectedByStacks,
    required this.percentHeal,
    required this.flatHeal,
    super.customRange,
  });

  MpHealReport.fromSkill(Skill skill) :
    percentHeal =
        skill is PercentMpHealer ? (skill as PercentMpHealer).mpHealPercent : 0,
    flatHeal = skill is FlatMpHealer ? (skill as FlatMpHealer).mpHealAmount : 0,
    super.fromSkill();

  bool get providesHealing => percentHeal > 0 || flatHeal > 0;

  @override
  MpHealReport clone() => MpHealReport(
    probability: probability,
    affectedByStacks: affectedByStacks,
    customRange: customRange,
    percentHeal: percentHeal,
    flatHeal: flatHeal,
  );

  @override
  bool applyAugmentEffects(SkillAugment augment) {
    bool didAugment = false;
    if (augment is PercentMpHealAugment) {
      didAugment = true;
      percentHeal += augment.mpHealPercent;
    }
    return didAugment;
  }

  @override
  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount) =>
      false;

  @override
  List<Comparable<dynamic>> get comparisonAttributes =>
      <Comparable<dynamic>>[percentHeal, flatHeal];

  @override
  String toReport() => 'Pct: ${_percentToString(percentHeal)} | Flt: $flatHeal';
}

class BuffReport extends SkillSubReport<BuffReport> {
  double atk;
  double def;
  double mag;
  double mnd;
  double spd;
  double acc;
  double eva;

  BuffReport({
    required super.probability,
    required super.affectedByStacks,
    required this.atk,
    required this.def,
    required this.mag,
    required this.mnd,
    required this.spd,
    required this.acc,
    required this.eva,
    super.customRange,
  });

  BuffReport.fromSkill(Skill skill) :
    atk =
        skill is AttackBuffer ? (skill as AttackBuffer).atkBuff.toDouble() : 0,
    def = skill is DefenseBuffer
      ? (skill as DefenseBuffer).defBuff.toDouble()
      : 0,
    mag = skill is MagicBuffer ? (skill as MagicBuffer).magBuff.toDouble() : 0,
    mnd = skill is MindBuffer ? (skill as MindBuffer).mndBuff.toDouble() : 0,
    spd = skill is SpeedBuffer ? (skill as SpeedBuffer).spdBuff.toDouble() : 0,
    acc = skill is AccuracyBuffer
      ? (skill as AccuracyBuffer).accBuff.toDouble()
      : 0,
    eva = skill is EvasionBuffer
      ? (skill as EvasionBuffer).evaBuff.toDouble()
      : 0,
    super.fromSkill();

  bool get providesBuff =>
      atk > 0 || def > 0 || mag > 0 || mnd > 0 || spd > 0 || acc > 0 || eva > 0;

  @override
  BuffReport clone() => BuffReport(
    probability: probability,
    affectedByStacks: affectedByStacks,
    customRange: customRange,
    atk: atk,
    def: def,
    mag: mag,
    mnd: mnd,
    spd: spd,
    acc: acc,
    eva: eva,
  );

  @override
  bool applyAugmentEffects(SkillAugment augment) {
    bool didAugment = false;
    if (augment is AttackBuffAugment) {
      didAugment = true;
      atk += augment.atkBuff;
    }
    if (augment is DefenseBuffAugment) {
      didAugment = true;
      def += augment.defBuff;
    }
    if (augment is MagicBuffAugment) {
      didAugment = true;
      mag += augment.magBuff;
    }
    if (augment is MindBuffAugment) {
      didAugment = true;
      mnd += augment.mndBuff;
    }
    if (augment is SpeedBuffAugment) {
      didAugment = true;
      spd += augment.spdBuff;
    }
    if (augment is AccuracyBuffAugment) {
      didAugment = true;
      acc += augment.accBuff;
    }
    if (augment is EvasionBuffAugment) {
      didAugment = true;
      eva += augment.evaBuff;
    }
    return didAugment;
  }

  @override
  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount) {
    bool didAugment = false;
    if (effect is AttackBuffPerStackEffect) {
      didAugment = true;
      atk += effect.atkBuffForStacks(stackCount);
    }
    if (effect is DefenseBuffPerStackEffect) {
      didAugment = true;
      def += effect.defBuffForStacks(stackCount);
    }
    if (effect is MagicBuffPerStackEffect) {
      didAugment = true;
      mag += effect.magBuffForStacks(stackCount);
    }
    if (effect is MindBuffPerStackEffect) {
      didAugment = true;
      mnd += effect.mndBuffForStacks(stackCount);
    }
    if (effect is SpeedBuffPerStackEffect) {
      didAugment = true;
      spd += effect.spdBuffForStacks(stackCount);
    }
    return didAugment;
  }

  @override
  List<Comparable<dynamic>> get comparisonAttributes =>
      <Comparable<dynamic>>[atk, def, mag, mnd, spd, acc, eva];

  @override
  String toReport() => 'ATK: ${atk > 0 ? atk.toStringAsFixed(1) : '--'} | '
      'DEF: ${def > 0 ? def.toStringAsFixed(1) : '--'} | '
      'MAG: ${mag > 0 ? mag.toStringAsFixed(1) : '--'} | '
      'MND: ${mnd > 0 ? mnd.toStringAsFixed(1) : '--'} | '
      'SPD: ${spd > 0 ? spd.toStringAsFixed(1) : '--'} | '
      'ACC: ${acc > 0 ? acc.toStringAsFixed(1) : '--'} | '
      'EVA: ${eva > 0 ? eva.toStringAsFixed(1) : '--'}';
}

class PermBuffReport extends SkillSubReport<PermBuffReport> {
  PermanentBuff atk;
  PermanentBuff def;
  PermanentBuff mag;
  PermanentBuff mnd;
  PermanentBuff spd;
  PermanentBuff acc;
  PermanentBuff eva;

  PermBuffReport({
    required super.probability,
    required super.affectedByStacks,
    required this.atk,
    required this.def,
    required this.mag,
    required this.mnd,
    required this.spd,
    required this.acc,
    required this.eva,
    super.customRange,
  });

  PermBuffReport.fromSkill(Skill skill) :
    atk = skill is PermanentAttackBuffer
      ? PermanentBuff(
          percent: (skill as PermanentAttackBuffer).permAtkBuff.toDouble(),
          cap: (skill as PermanentAttackBuffer).permAtkBuffCap,
        )
      : PermanentBuff.zero(),
    def = skill is PermanentDefenseBuffer
      ? PermanentBuff(
          percent: (skill as PermanentDefenseBuffer).permDefBuff.toDouble(),
          cap: (skill as PermanentDefenseBuffer).permDefBuffCap,
        )
      : PermanentBuff.zero(),
    mag = skill is PermanentMagicBuffer
      ? PermanentBuff(
          percent: (skill as PermanentMagicBuffer).permMagBuff.toDouble(),
          cap: (skill as PermanentMagicBuffer).permMagBuffCap,
        )
      : PermanentBuff.zero(),
    mnd = skill is PermanentMindBuffer
      ? PermanentBuff(
          percent: (skill as PermanentMindBuffer).permMndBuff.toDouble(),
          cap: (skill as PermanentMindBuffer).permMndBuffCap,
        )
      : PermanentBuff.zero(),
    spd = skill is PermanentSpeedBuffer
      ? PermanentBuff(
          percent: (skill as PermanentSpeedBuffer).permSpdBuff.toDouble(),
          cap: (skill as PermanentSpeedBuffer).permSpdBuffCap,
        )
      : PermanentBuff.zero(),
    acc = skill is PermanentAccuracyBuffer
      ? PermanentBuff(
          percent: (skill as PermanentAccuracyBuffer).permAccBuff.toDouble(),
          cap: (skill as PermanentAccuracyBuffer).permAccBuffCap,
        )
      : PermanentBuff.zero(),
    eva = skill is PermanentEvasionBuffer
      ? PermanentBuff(
          percent: (skill as PermanentEvasionBuffer).permEvaBuff.toDouble(),
          cap: (skill as PermanentEvasionBuffer).permEvaBuffCap,
        )
      : PermanentBuff.zero(),
    super.fromSkill();

  bool get providesBuff =>
      atk.percent > 0 ||
      def.percent > 0 ||
      mag.percent > 0 ||
      mnd.percent > 0 ||
      spd.percent > 0 ||
      acc.percent > 0 ||
      eva.percent > 0;

  @override
  PermBuffReport clone() => PermBuffReport(
    probability: probability,
    affectedByStacks: affectedByStacks,
    customRange: customRange,
    atk: atk.clone(),
    def: def.clone(),
    mag: mag.clone(),
    mnd: mnd.clone(),
    spd: spd.clone(),
    acc: acc.clone(),
    eva: eva.clone(),
  );

  @override
  bool applyAugmentEffects(SkillAugment augment) {
    bool didAugment = false;
    if (augment is PermanentAttackBuffAugment) {
      didAugment = true;
      atk.percent += augment.permAtkBuff;
      atk.cap += augment.permAtkBuffCap;
    }
    if (augment is PermanentDefenseBuffAugment) {
      didAugment = true;
      def.percent += augment.permDefBuff;
      def.cap += augment.permDefBuffCap;
    }
    if (augment is PermanentMagicBuffAugment) {
      didAugment = true;
      mag.percent += augment.permMagBuff;
      mag.cap += augment.permMagBuffCap;
    }
    if (augment is PermanentMindBuffAugment) {
      didAugment = true;
      mnd.percent += augment.permMndBuff;
      mnd.cap += augment.permMndBuffCap;
    }
    if (augment is PermanentSpeedBuffAugment) {
      didAugment = true;
      spd.percent += augment.permSpdBuff;
      spd.cap += augment.permSpdBuffCap;
    }
    if (augment is PermanentAccuracyBuffAugment) {
      didAugment = true;
      acc.percent += augment.permAccBuff;
      acc.cap += augment.permAccBuffCap;
    }
    if (augment is PermanentEvasionBuffAugment) {
      didAugment = true;
      eva.percent += augment.permEvaBuff;
      eva.cap += augment.permEvaBuffCap;
    }
    return didAugment;
  }

  @override
  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount) =>
      false;

  @override
  List<Comparable<dynamic>> get comparisonAttributes =>
      <Comparable<dynamic>>[atk, def, mag, mnd, spd, acc, eva];

  @override
  String toReport() => 'ATK: $atk | DEF: $def | MAG: $mag | MND: $mnd | '
      'SPD: $spd | ACC: $acc | EVA: $eva';
}

class DebuffReport extends SkillSubReport<DebuffReport> {
  AilmentData atk;
  AilmentData def;
  AilmentData mag;
  AilmentData mnd;
  AilmentData spd;
  AilmentData acc;
  AilmentData eva;

  DebuffReport({
    required super.probability,
    required super.affectedByStacks,
    required this.atk,
    required this.def,
    required this.mag,
    required this.mnd,
    required this.spd,
    required this.acc,
    required this.eva,
    super.customRange,
  });

  DebuffReport.fromSkill(Skill skill) :
    atk = skill is AttackDebuffer
      ? AilmentData(
          duration: (skill as AttackDebuffer).atkDebuff.toDouble(),
          chance: (skill as AttackDebuffer).atkDebuffChance,
        )
      : AilmentData.zero(),
    def = skill is DefenseDebuffer
      ? AilmentData(
          duration: (skill as DefenseDebuffer).defDebuff.toDouble(),
          chance: (skill as DefenseDebuffer).defDebuffChance,
        )
      : AilmentData.zero(),
    mag = skill is MagicDebuffer
      ? AilmentData(
          duration: (skill as MagicDebuffer).magDebuff.toDouble(),
          chance: (skill as MagicDebuffer).magDebuffChance,
        )
      : AilmentData.zero(),
    mnd = skill is MindDebuffer
      ? AilmentData(
          duration: (skill as MindDebuffer).mndDebuff.toDouble(),
          chance: (skill as MindDebuffer).mndDebuffChance,
        )
      : AilmentData.zero(),
    spd = skill is SpeedDebuffer
      ? AilmentData(
          duration: (skill as SpeedDebuffer).spdDebuff.toDouble(),
          chance: (skill as SpeedDebuffer).spdDebuffChance,
        )
      : AilmentData.zero(),
    acc = skill is AccuracyDebuffer
      ? AilmentData(
          duration: (skill as AccuracyDebuffer).accDebuff.toDouble(),
          chance: (skill as AccuracyDebuffer).accDebuffChance,
        )
      : AilmentData.zero(),
    eva = skill is EvasionDebuffer
      ? AilmentData(
          duration: (skill as EvasionDebuffer).evaDebuff.toDouble(),
          chance: (skill as EvasionDebuffer).evaDebuffChance,
        )
      : AilmentData.zero(),
    super.fromSkill();

  bool get providesDebuff =>
      atk.duration > 0 ||
      def.duration > 0 ||
      mag.duration > 0 ||
      mnd.duration > 0 ||
      spd.duration > 0 ||
      acc.duration > 0 ||
      eva.duration > 0;

  @override
  DebuffReport clone() => DebuffReport(
    probability: probability,
    affectedByStacks: affectedByStacks,
    customRange: customRange,
    atk: atk.clone(),
    def: def.clone(),
    mag: mag.clone(),
    mnd: mnd.clone(),
    spd: spd.clone(),
    acc: acc.clone(),
    eva: eva.clone(),
  );

  @override
  bool applyAugmentEffects(SkillAugment augment) => false;

  @override
  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount) =>
      false;

  @override
  List<Comparable<dynamic>> get comparisonAttributes =>
      <Comparable<dynamic>>[atk, def, mag, mnd, spd, acc, eva];

  @override
  String toReport() => 'ATK: $atk | DEF: $def | MAG: $mag | MND: $mnd | '
      'SPD: $spd | ACC: $acc | EVA: $eva';
}

class PermDebuffReport extends SkillSubReport<PermDebuffReport> {
  PermanentBuff atk;
  PermanentBuff def;
  PermanentBuff mag;
  PermanentBuff mnd;
  PermanentBuff spd;
  PermanentBuff acc;
  PermanentBuff eva;

  PermDebuffReport({
    required super.probability,
    required super.affectedByStacks,
    required this.atk,
    required this.def,
    required this.mag,
    required this.mnd,
    required this.spd,
    required this.acc,
    required this.eva,
    super.customRange,
  });

  PermDebuffReport.fromSkill(Skill skill) :
    atk = skill is PermanentAttackDebuffer
      ? PermanentBuff(
          percent: (skill as PermanentAttackDebuffer).permAtkDebuff.toDouble(),
          cap: (skill as PermanentAttackDebuffer).permAtkDebuffCap,
        )
      : PermanentBuff.zero(),
    def = skill is PermanentDefenseDebuffer
      ? PermanentBuff(
          percent: (skill as PermanentDefenseDebuffer).permDefDebuff.toDouble(),
          cap: (skill as PermanentDefenseDebuffer).permDefDebuffCap,
        )
      : PermanentBuff.zero(),
    mag = skill is PermanentMagicDebuffer
      ? PermanentBuff(
          percent: (skill as PermanentMagicDebuffer).permMagDebuff.toDouble(),
          cap: (skill as PermanentMagicDebuffer).permMagDebuffCap,
        )
      : PermanentBuff.zero(),
    mnd = skill is PermanentMindDebuffer
      ? PermanentBuff(
          percent: (skill as PermanentMindDebuffer).permMndDebuff.toDouble(),
          cap: (skill as PermanentMindDebuffer).permMndDebuffCap,
        )
      : PermanentBuff.zero(),
    spd = skill is PermanentSpeedDebuffer
      ? PermanentBuff(
          percent: (skill as PermanentSpeedDebuffer).permSpdDebuff.toDouble(),
          cap: (skill as PermanentSpeedDebuffer).permSpdDebuffCap,
        )
      : PermanentBuff.zero(),
    acc = skill is PermanentAccuracyDebuffer
      ? PermanentBuff(
          percent:
              (skill as PermanentAccuracyDebuffer).permAccDebuff.toDouble(),
          cap: (skill as PermanentAccuracyDebuffer).permAccDebuffCap,
        )
      : PermanentBuff.zero(),
    eva = skill is PermanentEvasionDebuffer
      ? PermanentBuff(
          percent: (skill as PermanentEvasionDebuffer).permEvaDebuff.toDouble(),
          cap: (skill as PermanentEvasionDebuffer).permEvaDebuffCap,
        )
      : PermanentBuff.zero(),
    super.fromSkill();

  bool get providesDebuff =>
      atk.percent > 0 ||
      def.percent > 0 ||
      mag.percent > 0 ||
      mnd.percent > 0 ||
      spd.percent > 0 ||
      acc.percent > 0 ||
      eva.percent > 0;

  @override
  PermDebuffReport clone() => PermDebuffReport(
    probability: probability,
    affectedByStacks: affectedByStacks,
    customRange: customRange,
    atk: atk.clone(),
    def: def.clone(),
    mag: mag.clone(),
    mnd: mnd.clone(),
    spd: spd.clone(),
    acc: acc.clone(),
    eva: eva.clone(),
  );

  @override
  bool applyAugmentEffects(SkillAugment augment) => false;

  @override
  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount) =>
      false;

  @override
  List<Comparable<dynamic>> get comparisonAttributes =>
      <Comparable<dynamic>>[atk, def, mag, mnd, spd, acc, eva];

  @override
  String toReport() => 'ATK: $atk | DEF: $def | MAG: $mag | MND: $mnd | '
      'SPD: $spd | ACC: $acc | EVA: $eva';
}

class BuffAmplificationReport extends SkillSubReport<BuffAmplificationReport> {
  double atk;
  double def;
  double mag;
  double mnd;
  double spd;
  double acc;
  double eva;

  BuffAmplificationReport({
    required super.probability,
    required super.affectedByStacks,
    required this.atk,
    required this.def,
    required this.mag,
    required this.mnd,
    required this.spd,
    required this.acc,
    required this.eva,
    super.customRange,
  });

  BuffAmplificationReport.fromSkill(Skill skill) :
    atk = skill is AttackBuffAmplifier
      ? (skill as AttackBuffAmplifier).atkBuffMultiplier
      : 1,
    def = skill is DefenseBuffAmplifier
      ? (skill as DefenseBuffAmplifier).defBuffMultiplier
      : 1,
    mag = skill is MagicBuffAmplifier
      ? (skill as MagicBuffAmplifier).magBuffMultiplier
      : 1,
    mnd = skill is MindBuffAmplifier
      ? (skill as MindBuffAmplifier).mndBuffMultiplier
      : 1,
    spd = skill is SpeedBuffAmplifier
      ? (skill as SpeedBuffAmplifier).spdBuffMultiplier
      : 1,
    acc = skill is AccuracyBuffAmplifier
      ? (skill as AccuracyBuffAmplifier).accBuffMultiplier
      : 1,
    eva = skill is EvasionBuffAmplifier
      ? (skill as EvasionBuffAmplifier).evaBuffMultiplier
      : 1,
    super.fromSkill(
      customRange: skill is BuffAmplifier
        ? ReportEffectRange.fromBuffAmplificationRange(
            (skill as BuffAmplifier).amplificationRange,
          )
        : null,
    );

  bool get amplifiesBuff =>
      atk != 1 ||
      def != 1 ||
      mag != 1 ||
      mnd != 1 ||
      spd != 1 ||
      acc != 1 ||
      eva != 1;

  @override
  BuffAmplificationReport clone() => BuffAmplificationReport(
    probability: probability,
    affectedByStacks: affectedByStacks,
    customRange: customRange,
    atk: atk,
    def: def,
    mag: mag,
    mnd: mnd,
    spd: spd,
    acc: acc,
    eva: eva,
  );

  @override
  bool applyAugmentEffects(SkillAugment augment) {
    bool didAugment = false;
    if (augment is AttackBuffAmplifyAugment) {
      didAugment = true;
      atk += augment.atkBuffMultiplier;
    }
    if (augment is DefenseBuffAmplifyAugment) {
      didAugment = true;
      def += augment.defBuffMultiplier;
    }
    if (augment is MagicBuffAmplifyAugment) {
      didAugment = true;
      mag += augment.magBuffMultiplier;
    }
    if (augment is MindBuffAmplifyAugment) {
      didAugment = true;
      mnd += augment.mndBuffMultiplier;
    }
    if (augment is SpeedBuffAmplifyAugment) {
      didAugment = true;
      spd += augment.spdBuffMultiplier;
    }
    if (augment is AccuracyBuffAmplifyAugment) {
      didAugment = true;
      acc += augment.accBuffMultiplier;
    }
    if (augment is EvasionBuffAmplifyAugment) {
      didAugment = true;
      eva += augment.evaBuffMultiplier;
    }
    return didAugment;
  }

  @override
  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount) =>
      false;

  @override
  List<Comparable<dynamic>> get comparisonAttributes =>
      <Comparable<dynamic>>[atk, def, mag, mnd, spd, acc, eva];

  @override
  String toReport() => 'ATK: ${_percentToString((atk - 1) * 100)} | '
      'DEF: ${_percentToString((def - 1) * 100)} | '
      'MAG: ${_percentToString((mag - 1) * 100)} | '
      'MND: ${_percentToString((mnd - 1) * 100)} | '
      'SPD: ${_percentToString((spd - 1) * 100)} | '
      'ACC: ${_percentToString((acc - 1) * 100)} | '
      'EVA: ${_percentToString((eva - 1) * 100)}';
}

class DebuffAmplificationReport
    extends SkillSubReport<DebuffAmplificationReport> {
  double atk;
  double def;
  double mag;
  double mnd;
  double spd;
  double acc;
  double eva;

  DebuffAmplificationReport({
    required super.probability,
    required super.affectedByStacks,
    required this.atk,
    required this.def,
    required this.mag,
    required this.mnd,
    required this.spd,
    required this.acc,
    required this.eva,
    super.customRange,
  });

  DebuffAmplificationReport.fromSkill(Skill skill) :
    atk = skill is AttackDebuffAmplifier
      ? (skill as AttackDebuffAmplifier).atkDebuffMultiplier
      : 1,
    def = skill is DefenseDebuffAmplifier
      ? (skill as DefenseDebuffAmplifier).defDebuffMultiplier
      : 1,
    mag = skill is MagicDebuffAmplifier
      ? (skill as MagicDebuffAmplifier).magDebuffMultiplier
      : 1,
    mnd = skill is MindDebuffAmplifier
      ? (skill as MindDebuffAmplifier).mndDebuffMultiplier
      : 1,
    spd = skill is SpeedDebuffAmplifier
      ? (skill as SpeedDebuffAmplifier).spdDebuffMultiplier
      : 1,
    acc = skill is AccuracyDebuffAmplifier
      ? (skill as AccuracyDebuffAmplifier).accDebuffMultiplier
      : 1,
    eva = skill is EvasionDebuffAmplifier
      ? (skill as EvasionDebuffAmplifier).evaDebuffMultiplier
      : 1,
    super.fromSkill(
      customRange: skill is DebuffAmplifier
        ? ReportEffectRange.fromDebuffAmplificationRange(
            (skill as DebuffAmplifier).amplificationRange,
          )
        : null,
    );

  bool get amplifiesDebuff =>
      atk != 1 ||
      def != 1 ||
      mag != 1 ||
      mnd != 1 ||
      spd != 1 ||
      acc != 1 ||
      eva != 1;

  @override
  DebuffAmplificationReport clone() => DebuffAmplificationReport(
    probability: probability,
    affectedByStacks: affectedByStacks,
    customRange: customRange,
    atk: atk,
    def: def,
    mag: mag,
    mnd: mnd,
    spd: spd,
    acc: acc,
    eva: eva,
  );

  @override
  bool applyAugmentEffects(SkillAugment augment) => false;

  @override
  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount) =>
      false;

  @override
  List<Comparable<dynamic>> get comparisonAttributes =>
      <Comparable<dynamic>>[atk, def, mag, mnd, spd, acc, eva];

  @override
  String toReport() => 'ATK: ${_percentToString((atk - 1) * 100)} | '
      'DEF: ${_percentToString((def - 1) * 100)} | '
      'MAG: ${_percentToString((mag - 1) * 100)} | '
      'MND: ${_percentToString((mnd - 1) * 100)} | '
      'SPD: ${_percentToString((spd - 1) * 100)} | '
      'ACC: ${_percentToString((acc - 1) * 100)} | '
      'EVA: ${_percentToString((eva - 1) * 100)}';
}

class AilmentAmplificationReport
    extends SkillSubReport<AilmentAmplificationReport> {
  double psn;
  double par;
  double hvy;
  double sil;
  double trr;

  AilmentAmplificationReport({
    required super.probability,
    required super.affectedByStacks,
    required this.psn,
    required this.par,
    required this.hvy,
    required this.sil,
    required this.trr,
    super.customRange,
  });

  AilmentAmplificationReport.fromSkill(Skill skill) :
    psn = skill is PoisonDurationAmplifier
      ? (skill as PoisonDurationAmplifier).psnDurationMultiplier
      : 1,
    par = skill is ParalysisDurationAmplifier
      ? (skill as ParalysisDurationAmplifier).parDurationMultiplier
      : 1,
    hvy = skill is HeavyDurationAmplifier
      ? (skill as HeavyDurationAmplifier).hvyDurationMultiplier
      : 1,
    sil = skill is SilenceDurationAmplifier
      ? (skill as SilenceDurationAmplifier).silDurationMultiplier
      : 1,
    trr = skill is TerrorDurationAmplifier
      ? (skill as TerrorDurationAmplifier).trrDurationMultiplier
      : 1,
    super.fromSkill(
      customRange: skill is AilmentDurationAmplifier
        ? ReportEffectRange.fromSkillRange(
            (skill as AilmentDurationAmplifier).ailmentAmplificationRange,
          )
        : null,
    );

  bool get amplifiesAilment =>
      psn != 1 || par != 1 || hvy != 1 || sil != 1 || trr != 1;

  @override
  AilmentAmplificationReport clone() => AilmentAmplificationReport(
    probability: probability,
    affectedByStacks: affectedByStacks,
    customRange: customRange,
    psn: psn,
    par: par,
    hvy: hvy,
    sil: sil,
    trr: trr,
  );

  @override
  bool applyAugmentEffects(SkillAugment augment) => false;

  @override
  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount) =>
      false;

  @override
  List<Comparable<dynamic>> get comparisonAttributes =>
      <Comparable<dynamic>>[psn, par, hvy, sil, trr];

  @override
  String toReport() => 'PSN: ${_percentToString((psn - 1) * 100)} | '
      'PAR: ${_percentToString((par - 1) * 100)} | '
      'HVY: ${_percentToString((hvy - 1) * 100)} | '
      'SIL: ${_percentToString((sil - 1) * 100)} | '
      'TRR: ${_percentToString((trr - 1) * 100)}';
}

class AtbIncreaseReport extends SkillSubReport<AtbIncreaseReport> {
  int increase;
  int initiative;
  ReportEffectRange? customRangeAtbInitiative;

  AtbIncreaseReport({
    required super.probability,
    required super.affectedByStacks,
    required this.increase,
    required this.initiative,
    this.customRangeAtbInitiative,
    super.customRange,
  });

  AtbIncreaseReport.fromSkill(Skill skill) :
    increase = skill is AtbIncreaser && skill is! AtbInitiativeIncreaser
      ? (skill as AtbIncreaser).atbIncrease
      : 0,
    initiative = skill is AtbInitiativeIncreaser
      ? (skill as AtbInitiativeIncreaser).atbIncrease
      : 0,
    customRangeAtbInitiative = skill is AtbInitiativeIncreaser
      ? ReportEffectRange.fromInitiativeRange(
          (skill as AtbInitiativeIncreaser).initiativeRange,
        )
      : null,
    super.fromSkill();

  @override
  ReportEffectRange? get customRange =>
      super.customRange ?? customRangeAtbInitiative;

  bool get providesIncrease => increase > 0 || initiative > 0;

  @override
  AtbIncreaseReport clone() => AtbIncreaseReport(
    probability: probability,
    affectedByStacks: affectedByStacks,
    customRange: customRange,
    increase: increase,
    initiative: initiative,
    customRangeAtbInitiative: customRangeAtbInitiative,
  );

  @override
  bool applyAugmentEffects(SkillAugment augment) {
    bool didAugment = false;
    if (augment is AtbIncreaseAugment) {
      didAugment = true;
      increase += augment.atbIncrease;
    }
    return didAugment;
  }

  @override
  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount) {
    bool didAugment = false;
    if (effect is AtbIncreasePerStackEffect) {
      didAugment = true;
      increase += effect.atbIncreaseForStacks(stackCount);
    }
    return didAugment;
  }

  @override
  List<Comparable<dynamic>> get comparisonAttributes =>
      <Comparable<dynamic>>[increase, initiative];

  @override
  String toReport() => 'Inc: $increase | Init: $initiative';
}

class AtbDecreaseReport extends SkillSubReport<AtbDecreaseReport> {
  int flatDecrease;
  double percentDecrease;

  AtbDecreaseReport({
    required super.probability,
    required super.affectedByStacks,
    required this.flatDecrease,
    required this.percentDecrease,
    super.customRange,
  });

  AtbDecreaseReport.fromSkill(Skill skill) :
    flatDecrease = 0,
    percentDecrease = skill is PercentAtbDecreaser
      ? (skill as PercentAtbDecreaser).atbDecreaseFactor
      : 0,
    super.fromSkill();

  bool get providesDecrease => flatDecrease > 0 || percentDecrease > 0;

  @override
  AtbDecreaseReport clone() => AtbDecreaseReport(
    probability: probability,
    affectedByStacks: affectedByStacks,
    customRange: customRange,
    flatDecrease: flatDecrease,
    percentDecrease: percentDecrease,
  );

  @override
  bool applyAugmentEffects(SkillAugment augment) {
    bool didAugment = false;
    if (augment is PercentAtbDecreaseAugment) {
      didAugment = true;
      percentDecrease += augment.atbDecreaseFactor;
    }
    return didAugment;
  }

  @override
  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount) =>
      false;

  @override
  List<Comparable<dynamic>> get comparisonAttributes =>
      <Comparable<dynamic>>[flatDecrease, percentDecrease];

  @override
  String toReport() =>
      'Flt: $flatDecrease | Pct: ${_percentToString(percentDecrease * 100)}';
}

class AilmentReport extends SkillSubReport<AilmentReport> {
  AilmentData psn;
  AilmentData par;
  AilmentData hvy;
  AilmentData sil;
  AilmentData trr;
  double shk;
  double dth;

  AilmentReport({
    required super.probability,
    required super.affectedByStacks,
    required this.psn,
    required this.par,
    required this.hvy,
    required this.sil,
    required this.trr,
    required this.shk,
    required this.dth,
    super.customRange,
  });

  AilmentReport.fromSkill(Skill skill) :
    psn = AilmentData.zero(),
    par = skill is ParalysisInflictor
      ? AilmentData(
          duration: (skill as ParalysisInflictor).parDuration.toDouble(),
          chance: (skill as ParalysisInflictor).parChance,
        )
      : AilmentData.zero(),
    hvy = skill is HeavyInflictor
      ? AilmentData(
          duration: (skill as HeavyInflictor).hvyDuration.toDouble(),
          chance: (skill as HeavyInflictor).hvyChance,
        )
      : AilmentData.zero(),
    sil = skill is SilenceInflictor
      ? AilmentData(
          duration: (skill as SilenceInflictor).silDuration.toDouble(),
          chance: (skill as SilenceInflictor).silChance,
        )
      : AilmentData.zero(),
    trr = skill is TerrorInflictor
      ? AilmentData(
          duration: (skill as TerrorInflictor).trrDuration.toDouble(),
          chance: (skill as TerrorInflictor).trrChance,
        )
      : AilmentData.zero(),
    shk = skill is ShockInflictor ? (skill as ShockInflictor).shkChance : 0,
    dth = skill is DeathInflictor ? (skill as DeathInflictor).dthChance : 0,
    super.fromSkill();

  bool get inflictsAilment =>
      shk > 0 ||
      dth > 0 ||
      psn.chance > 0 ||
      par.chance > 0 ||
      hvy.chance > 0 ||
      sil.chance > 0 ||
      trr.chance > 0;

  @override
  AilmentReport clone() => AilmentReport(
    probability: probability,
    affectedByStacks: affectedByStacks,
    customRange: customRange,
    psn: psn.clone(),
    par: par.clone(),
    hvy: hvy.clone(),
    sil: sil.clone(),
    trr: trr.clone(),
    shk: shk,
    dth: dth,
  );

  @override
  bool applyAugmentEffects(SkillAugment augment) {
    bool didAugment = false;
    if (augment is ParalysisAugment) {
      didAugment = true;
      par.duration += augment.parDuration;
      par.chance += augment.parChance;
    }
    if (augment is HeavyAugment) {
      didAugment = true;
      hvy.duration += augment.hvyDuration;
      hvy.chance += augment.hvyChance;
    }
    if (augment is TerrorAugment) {
      didAugment = true;
      trr.duration += augment.trrDuration;
      trr.chance += augment.trrChance;
    }
    if (augment is SilenceAugment) {
      didAugment = true;
      sil.duration += augment.silDuration;
      sil.chance += augment.silChance;
    }
    if (augment is ShockAugment) {
      didAugment = true;
      shk += augment.shkChance;
    }
    if (augment is DeathAugment) {
      didAugment = true;
      dth += augment.dthChance;
    }
    if (augment is SilenceMultiplierAugment) {
      didAugment = true;
      sil.duration *= augment.silDurationMult;
      sil.chance *= augment.silChanceMult;
    }
    if (augment is ShockMultiplierAugment) {
      didAugment = true;
      shk *= augment.shkChanceMult;
    }
    if (augment is ParalysisMultiplierAugment) {
      didAugment = true;
      par.duration *= augment.parDurationMult;
      par.chance *= augment.parChanceMult;
    }
    if (augment is HeavyMultiplierAugment) {
      didAugment = true;
      hvy.duration *= augment.hvyDurationMult;
      hvy.chance *= augment.hvyChanceMult;
    }
    return didAugment;
  }

  @override
  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount) {
    bool didAugment = false;
    if (effect is ParalysisPerStackEffect) {
      didAugment = true;
      par.duration += effect.parDurationForStacks(stackCount);
      par.chance += effect.parChanceForStacks(stackCount);
    }
    if (effect is SilencePerStackEffect) {
      didAugment = true;
      sil.duration += effect.silDurationForStacks(stackCount);
      sil.chance += effect.silChanceForStacks(stackCount);
    }
    if (effect is ShockPerStackEffect) {
      didAugment = true;
      shk += effect.shkChanceForStacks(stackCount);
    }
    if (effect is ParalysisMultiplierPerStackAugment) {
      didAugment = true;
      par.duration *= effect.parDurationMultForStacks(stackCount);
      par.chance *= effect.parChanceMultForStacks(stackCount);
    }
    if (effect is SilenceMultiplierPerStackAugment) {
      didAugment = true;
      sil.duration *= effect.silDurationMultForStacks(stackCount);
      sil.chance *= effect.silChanceMultForStacks(stackCount);
    }
    return didAugment;
  }

  @override
  List<Comparable<dynamic>> get comparisonAttributes =>
      <Comparable<dynamic>>[psn, par, hvy, sil, trr, shk, dth];

  @override
  String toReport() => 'PSN: $psn | PAR: $par | HVY: $hvy | SIL: $sil | '
      'TRR: $trr | SHK: ${shk > 0 ? _percentToString(shk) : '--'} | '
      'DTH: ${dth > 0 ? _percentToString(dth) : '--'}';
}

class AilmentCleanseReport extends SkillSubReport<AilmentCleanseReport> {
  Set<String> ailmentCleanses;

  AilmentCleanseReport({
    required super.probability,
    required super.affectedByStacks,
    required this.ailmentCleanses,
    super.customRange,
  });

  AilmentCleanseReport.fromSkill(Skill skill) :
    ailmentCleanses = <String>{
      if (skill is PoisonCleanser) 'PSN',
      if (skill is ParalysisCleanser) 'PAR',
      if (skill is HeavyCleanser) 'HVY',
      if (skill is SilenceCleanser) 'SIL',
      if (skill is TerrorCleanser) 'TRR',
    },
    super.fromSkill();

  bool get providesCleanse => ailmentCleanses.isNotEmpty;

  @override
  AilmentCleanseReport clone() => AilmentCleanseReport(
    probability: probability,
    affectedByStacks: affectedByStacks,
    customRange: customRange,
    ailmentCleanses: ailmentCleanses.toSet(),
  );

  @override
  bool applyAugmentEffects(SkillAugment augment) {
    bool didAugment = false;
    if (augment is PoisonCleanserAugment) {
      didAugment = true;
      ailmentCleanses.add('PSN');
    }
    if (augment is ParalysisCleanserAugment) {
      didAugment = true;
      ailmentCleanses.add('PAR');
    }
    if (augment is HeavyCleanserAugment) {
      didAugment = true;
      ailmentCleanses.add('HVY');
    }
    if (augment is SilenceCleanserAugment) {
      didAugment = true;
      ailmentCleanses.add('SIL');
    }
    if (augment is TerrorCleanserAugment) {
      didAugment = true;
      ailmentCleanses.add('TRR');
    }
    return didAugment;
  }

  @override
  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount) =>
      false;

  @override
  List<Comparable<dynamic>> get comparisonAttributes => <Comparable<dynamic>>[
    ailmentCleanses.length,
    (ailmentCleanses.toList()..sort()).join(','),
  ];

  @override
  String toReport() => ailmentCleanses.join(', ');
}

class DebuffCleanseReport extends SkillSubReport<DebuffCleanseReport> {
  Set<String> debuffCleanses;

  DebuffCleanseReport({
    required super.probability,
    required super.affectedByStacks,
    required this.debuffCleanses,
    super.customRange,
  });

  DebuffCleanseReport.fromSkill(Skill skill) :
    debuffCleanses = <String>{
      if (skill is AttackDebuffCleanser) 'ATK',
      if (skill is DefenseDebuffCleanser) 'DEF',
      if (skill is MagicDebuffCleanser) 'MAG',
      if (skill is MindDebuffCleanser) 'MND',
      if (skill is SpeedDebuffCleanser) 'SPD',
      if (skill is AccuracyDebuffCleanser) 'ACC',
      if (skill is EvasionDebuffCleanser) 'EVA',
    },
    super.fromSkill();

  bool get providesCleanse => debuffCleanses.isNotEmpty;

  @override
  DebuffCleanseReport clone() => DebuffCleanseReport(
    probability: probability,
    affectedByStacks: affectedByStacks,
    customRange: customRange,
    debuffCleanses: debuffCleanses.toSet(),
  );

  @override
  bool applyAugmentEffects(SkillAugment augment) {
    bool didAugment = false;
    if (augment is AttackDebuffCleanserAugment) {
      didAugment = true;
      debuffCleanses.add('ATK');
    }
    if (augment is DefenseDebuffCleanserAugment) {
      didAugment = true;
      debuffCleanses.add('DEF');
    }
    if (augment is MagicDebuffCleanserAugment) {
      didAugment = true;
      debuffCleanses.add('MAG');
    }
    if (augment is MindDebuffCleanserAugment) {
      didAugment = true;
      debuffCleanses.add('MND');
    }
    if (augment is SpeedDebuffCleanserAugment) {
      didAugment = true;
      debuffCleanses.add('SPD');
    }
    if (augment is AccuracyDebuffCleanserAugment) {
      didAugment = true;
      debuffCleanses.add('ACC');
    }
    if (augment is EvasionDebuffCleanserAugment) {
      didAugment = true;
      debuffCleanses.add('EVA');
    }
    return didAugment;
  }

  @override
  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount) =>
      false;

  @override
  List<Comparable<dynamic>> get comparisonAttributes => <Comparable<dynamic>>[
    debuffCleanses.length,
    (debuffCleanses.toList()..sort()).join(','),
  ];

  @override
  String toReport() => debuffCleanses.join(', ');
}

class DamageIncreaseReport extends SkillSubReport<DamageIncreaseReport> {
  PercentDuration damageIncreasedBuff;

  DamageIncreaseReport({
    required super.probability,
    required super.affectedByStacks,
    required this.damageIncreasedBuff,
    super.customRange,
  });

  DamageIncreaseReport.fromSkill(Skill skill) :
    damageIncreasedBuff = skill is DamageDealtBuffer
      ? PercentDuration(
          percent: (skill as DamageDealtBuffer).dmgDealtBuff,
          duration: (skill as DamageDealtBuffer).dmgDealtBuffDuration,
        )
      : PercentDuration.zero(),
    super.fromSkill();

  bool get increasesDamage => damageIncreasedBuff.percent > 0;

  @override
  DamageIncreaseReport clone() => DamageIncreaseReport(
    probability: probability,
    affectedByStacks: affectedByStacks,
    customRange: customRange,
    damageIncreasedBuff: damageIncreasedBuff.clone(),
  );

  @override
  bool applyAugmentEffects(SkillAugment augment) {
    bool didAugment = false;
    if (augment is DamageDealtBuffAugment) {
      didAugment = true;
      damageIncreasedBuff.percent += augment.dmgDealtBuff;
      damageIncreasedBuff.duration += augment.dmgDealtBuffDuration;
    }
    return didAugment;
  }

  @override
  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount) {
    bool didAugment = false;
    if (effect is DamageDealtBuffPerStackEffect) {
      didAugment = true;
      damageIncreasedBuff.percent += effect.dmgDealtBuffForStacks(stackCount);
      damageIncreasedBuff.duration +=
          effect.dmgDealtBuffDurationForStacks(stackCount);
    }
    return didAugment;
  }

  @override
  List<Comparable<dynamic>> get comparisonAttributes =>
      <Comparable<dynamic>>[damageIncreasedBuff];

  @override
  String toReport() => 'Dmg Increase: $damageIncreasedBuff';
}

class DamageReductionReport extends SkillSubReport<DamageReductionReport> {
  PercentDuration damageReceivedBuff;

  DamageReductionReport({
    required super.probability,
    required super.affectedByStacks,
    required this.damageReceivedBuff,
    super.customRange,
  });

  DamageReductionReport.fromSkill(Skill skill) :
    damageReceivedBuff = switch (skill) {
      DamageReceivedBuffer() => PercentDuration(
          percent: (skill as DamageReceivedBuffer).dmgReceivedBuff,
          duration: (skill as DamageReceivedBuffer).dmgReceivedBuffDuration,
        ),
      PercentDamageReducer() => PercentDuration.continuous(
          (skill as PercentDamageReducer).dmgReducedPercent,
        ),
      _ => PercentDuration.zero(),
    },
    super.fromSkill();

  bool get reducesDamage => damageReceivedBuff.percent > 0;

  @override
  DamageReductionReport clone() => DamageReductionReport(
    probability: probability,
    affectedByStacks: affectedByStacks,
    customRange: customRange,
    damageReceivedBuff: damageReceivedBuff.clone(),
  );

  @override
  bool applyAugmentEffects(SkillAugment augment) {
    bool didAugment = false;
    if (augment is DamageReceivedBuffAugment) {
      didAugment = true;
      damageReceivedBuff.percent += augment.dmgReceivedBuff;
      damageReceivedBuff.duration += augment.dmgReceivedBuffDuration;
    }
    if (augment is PercentDamageReduceAugment) {
      didAugment = true;
      damageReceivedBuff.percent += augment.dmgReducedPercent;
    }
    return didAugment;
  }

  @override
  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount) =>
      false;

  @override
  List<Comparable<dynamic>> get comparisonAttributes =>
      <Comparable<dynamic>>[damageReceivedBuff];

  @override
  String toReport() => 'Dmg Reduction: $damageReceivedBuff';
}

class StatIncreaseReport extends SkillSubReport<StatIncreaseReport> {
  bool isFlatIncrease;
  int atk;
  int def;
  int mag;
  int mnd;
  int spd;
  int acc;
  int eva;

  StatIncreaseReport({
    required super.probability,
    required super.affectedByStacks,
    required this.atk,
    required this.def,
    required this.mag,
    required this.mnd,
    required this.spd,
    required this.acc,
    required this.eva,
    required this.isFlatIncrease,
    super.customRange,
  });

  StatIncreaseReport.fromSkill(Skill skill) :
    atk = skill is AttackIncreaser ? (skill as AttackIncreaser).atkIncrease : 0,
    def =
        skill is DefenseIncreaser ? (skill as DefenseIncreaser).defIncrease : 0,
    mag = skill is MagicIncreaser ? (skill as MagicIncreaser).magIncrease : 0,
    mnd = skill is MindIncreaser ? (skill as MindIncreaser).mndIncrease : 0,
    spd = skill is SpeedIncreaser ? (skill as SpeedIncreaser).spdIncrease : 0,
    acc = skill is AccuracyIncreaser
      ? (skill as AccuracyIncreaser).accIncrease
      : 0,
    eva =
        skill is EvasionIncreaser ? (skill as EvasionIncreaser).evaIncrease : 0,
    isFlatIncrease = skill is FlatIncreaser,
    super.fromSkill();

  bool get increasesStats =>
      atk > 0 || def > 0 || mag > 0 || mnd > 0 || spd > 0 || acc > 0 || eva > 0;

  @override
  StatIncreaseReport clone() => StatIncreaseReport(
    probability: probability,
    affectedByStacks: affectedByStacks,
    customRange: customRange,
    atk: atk,
    def: def,
    mag: mag,
    mnd: mnd,
    spd: spd,
    acc: acc,
    eva: eva,
    isFlatIncrease: isFlatIncrease,
  );

  @override
  bool applyAugmentEffects(SkillAugment augment) {
    bool didAugment = false;
    if (augment is AttackIncreaseAugment) {
      didAugment = true;
      atk += augment.atkIncrease;
    }
    if (augment is DefenseIncreaseAugment) {
      didAugment = true;
      def += augment.defIncrease;
    }
    if (augment is MagicIncreaseAugment) {
      didAugment = true;
      mag += augment.magIncrease;
    }
    if (augment is MindIncreaseAugment) {
      didAugment = true;
      mnd += augment.mndIncrease;
    }
    if (augment is SpeedIncreaseAugment) {
      didAugment = true;
      spd += augment.spdIncrease;
    }
    if (augment is AccuracyIncreaseAugment) {
      didAugment = true;
      acc += augment.accIncrease;
    }
    if (augment is EvasionIncreaseAugment) {
      didAugment = true;
      eva += augment.evaIncrease;
    }
    return didAugment;
  }

  @override
  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount) {
    bool didAugment = false;
    if (effect is AttackIncreasePerStackEffect) {
      didAugment = true;
      atk += effect.atkIncreaseForStacks(stackCount);
    }
    if (effect is DefenseIncreasePerStackEffect) {
      didAugment = true;
      def += effect.defIncreaseForStacks(stackCount);
    }
    if (effect is MagicIncreasePerStackEffect) {
      didAugment = true;
      mag += effect.magIncreaseForStacks(stackCount);
    }
    if (effect is MindIncreasePerStackEffect) {
      didAugment = true;
      mnd += effect.mndIncreaseForStacks(stackCount);
    }
    if (effect is SpeedIncreasePerStackEffect) {
      didAugment = true;
      spd += effect.spdIncreaseForStacks(stackCount);
    }
    if (effect is AccuracyIncreasePerStackEffect) {
      didAugment = true;
      acc += effect.accIncreaseForStacks(stackCount);
    }
    if (effect is EvasionIncreasePerStackEffect) {
      didAugment = true;
      eva += effect.evaIncreaseForStacks(stackCount);
    }
    return didAugment;
  }

  @override
  List<Comparable<dynamic>> get comparisonAttributes =>
      <Comparable<dynamic>>[atk, def, mag, mnd, spd, acc, eva];

  String get _flat => isFlatIncrease ? '+' : '';

  @override
  String toReport() => 'ATK: ${atk > 0 ? '$_flat$atk' : '--'} | '
      'DEF: ${def > 0 ? '$_flat$def' : '--'} | '
      'MAG: ${mag > 0 ? '$_flat$mag' : '--'} | '
      'MND: ${mnd > 0 ? '$_flat$mnd' : '--'} | '
      'SPD: ${spd > 0 ? '$_flat$spd' : '--'} | '
      'ACC: ${acc > 0 ? '$_flat$acc' : '--'} | '
      'EVA: ${eva > 0 ? '$_flat$eva' : '--'}';
}

class ResistanceIncreaseReport
    extends SkillSubReport<ResistanceIncreaseReport> {
  int psn;
  int par;
  int hvy;
  int shk;
  int trr;
  int sil;
  int dth;
  int dbf;

  ResistanceIncreaseReport({
    required super.probability,
    required super.affectedByStacks,
    required this.psn,
    required this.par,
    required this.hvy,
    required this.shk,
    required this.trr,
    required this.sil,
    required this.dth,
    required this.dbf,
    super.customRange,
  });

  ResistanceIncreaseReport.fromSkill(Skill skill) :
    psn = skill is PoisonResIncreaser
      ? (skill as PoisonResIncreaser).psnIncrease
      : 0,
    par = skill is ParalysisResIncreaser
      ? (skill as ParalysisResIncreaser).parIncrease
      : 0,
    hvy = skill is HeavyResIncreaser
      ? (skill as HeavyResIncreaser).hvyIncrease
      : 0,
    shk = skill is ShockResIncreaser
      ? (skill as ShockResIncreaser).shkIncrease
      : 0,
    trr = skill is TerrorResIncreaser
      ? (skill as TerrorResIncreaser).trrIncrease
      : 0,
    sil = skill is SilenceResIncreaser
      ? (skill as SilenceResIncreaser).silIncrease
      : 0,
    dth = skill is DeathResIncreaser
      ? (skill as DeathResIncreaser).dthIncrease
      : 0,
    dbf = skill is DebuffResIncreaser
      ? (skill as DebuffResIncreaser).dbfIncrease
      : 0,
    super.fromSkill();

  bool get increasesResistances =>
      psn > 0 ||
      par > 0 ||
      hvy > 0 ||
      shk > 0 ||
      trr > 0 ||
      sil > 0 ||
      dth > 0 ||
      dbf > 0;

  @override
  ResistanceIncreaseReport clone() => ResistanceIncreaseReport(
    probability: probability,
    affectedByStacks: affectedByStacks,
    customRange: customRange,
    psn: psn,
    par: par,
    hvy: hvy,
    shk: shk,
    trr: trr,
    sil: sil,
    dth: dth,
    dbf: dbf,
  );

  @override
  bool applyAugmentEffects(SkillAugment augment) {
    bool didAugment = false;
    if (augment is PoisonResIncreaseAugment) {
      didAugment = true;
      psn += augment.psnIncrease;
    }
    if (augment is ParalysisResIncreaseAugment) {
      didAugment = true;
      par += augment.parIncrease;
    }
    if (augment is HeavyResIncreaseAugment) {
      didAugment = true;
      hvy += augment.hvyIncrease;
    }
    if (augment is ShockResIncreaseAugment) {
      didAugment = true;
      shk += augment.shkIncrease;
    }
    if (augment is TerrorResIncreaseAugment) {
      didAugment = true;
      trr += augment.trrIncrease;
    }
    if (augment is SilenceResIncreaseAugment) {
      didAugment = true;
      sil += augment.silIncrease;
    }
    if (augment is DeathResIncreaseAugment) {
      didAugment = true;
      dth += augment.dthIncrease;
    }
    if (augment is DebuffResIncreaseAugment) {
      didAugment = true;
      dbf += augment.dbfIncrease;
    }
    return didAugment;
  }

  @override
  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount) =>
      false;

  @override
  List<Comparable<dynamic>> get comparisonAttributes =>
      <Comparable<dynamic>>[psn, par, hvy, sil, trr, shk, dth, dbf];

  @override
  String toReport() => 'PSN: ${psn > 0 ? psn : '--'} | '
      'PAR: ${par > 0 ? par : '--'} | '
      'HVY: ${hvy > 0 ? hvy : '--'} | '
      'SHK: ${shk > 0 ? shk : '--'} | '
      'TRR: ${trr > 0 ? trr : '--'} | '
      'SIL: ${sil > 0 ? sil : '--'} | '
      'DTH: ${dth > 0 ? dth : '--'} | '
      'DBF: ${dbf > 0 ? dbf : '--'}';
}

class TurnCountIncreaseReport extends SkillSubReport<TurnCountIncreaseReport> {
  int turnCountIncrease;

  TurnCountIncreaseReport({
    required super.probability,
    required super.affectedByStacks,
    required this.turnCountIncrease,
    super.customRange,
  });

  TurnCountIncreaseReport.fromSkill(Skill skill) :
    turnCountIncrease = skill is TurnCountIncrease
      ? (skill as TurnCountIncrease).turnCountIncrease
      : 0,
    super.fromSkill();

  bool get increasesTurnCount => turnCountIncrease != 0;

  @override
  TurnCountIncreaseReport clone() => TurnCountIncreaseReport(
    probability: probability,
    affectedByStacks: affectedByStacks,
    customRange: customRange,
    turnCountIncrease: turnCountIncrease,
  );

  @override
  bool applyAugmentEffects(SkillAugment augment) {
    bool didAugment = false;
    if (augment is TurnCountIncreaseAugment) {
      didAugment = true;
      turnCountIncrease += augment.turnCountIncrease;
    }
    return didAugment;
  }

  @override
  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount) =>
      false;

  @override
  List<Comparable<dynamic>> get comparisonAttributes =>
      <Comparable<dynamic>>[turnCountIncrease];

  @override
  String toReport() => 'Turn Count: $turnCountIncrease';
}

class ComparablePair<T extends Comparable<dynamic>,
    U extends Comparable<dynamic>> implements Comparable<ComparablePair<T, U>> {
  final T first;
  final U second;

  const ComparablePair(this.first, this.second);

  @override
  int compareTo(ComparablePair<T, U> other) {
    int firstCompare = first.compareTo(other.first);
    if (firstCompare != 0) {
      return firstCompare;
    }
    return second.compareTo(other.second);
  }
}

class StackCountIncreaseReport
    extends SkillSubReport<StackCountIncreaseReport> {
  final List<ComparablePair<StackType, int>> stackCountIncrease;

  final bool isInitiativeEffect;

  StackCountIncreaseReport({
    required super.probability,
    required super.affectedByStacks,
    required this.stackCountIncrease,
    required this.isInitiativeEffect,
    super.customRange,
  });

  StackCountIncreaseReport.fromSkill(Skill skill) :
    stackCountIncrease = <ComparablePair<StackType, int>>[
      if (skill is StackCountIncreaser)
        ComparablePair<StackType, int>(
          (skill as StackCountIncreaser).stackType,
          (skill as StackCountIncreaser).stackCountIncrease,
        ),
    ],
    isInitiativeEffect = skill is StackCountInitiativeIncreaser,
    super.fromSkill();

  bool get increasesStackCount => stackCountIncrease.isNotEmpty;

  @override
  StackCountIncreaseReport clone() => StackCountIncreaseReport(
    probability: probability,
    affectedByStacks: affectedByStacks,
    customRange: customRange,
    isInitiativeEffect: isInitiativeEffect,
    stackCountIncrease: stackCountIncrease.toList(),
  );

  @override
  bool applyAugmentEffects(SkillAugment augment) {
    bool didAugment = false;
    if (augment is StackCountIncreaseAugment) {
      didAugment = true;
      int currentIndex = stackCountIncrease.indexWhere(
        (ComparablePair<StackType, int> increase) =>
            increase.first == augment.stackType,
      );
      if (currentIndex < 0) {
        stackCountIncrease.add(
          ComparablePair<StackType, int>(
            augment.stackType,
            augment.stackCountIncrease,
          ),
        );
      } else {
        ComparablePair<StackType, int> current =
            stackCountIncrease[currentIndex];
        stackCountIncrease[currentIndex] = ComparablePair<StackType, int>(
          current.first,
          current.second + augment.stackCountIncrease,
        );
      }
    }
    return didAugment;
  }

  @override
  bool applyAugmentEffectsForStacks(StackBasedEffect effect, int stackCount) =>
      false;

  @override
  List<Comparable<dynamic>> get comparisonAttributes => stackCountIncrease;

  String get _initiativeString => isInitiativeEffect ? ' (Init)' : '';

  @override
  String toReport() => stackCountIncrease.map(
    (ComparablePair<StackType, int> increase) =>
        '${increase.first.name.upperCaseFirstChar()}: '
        '${increase.second}$_initiativeString',
  ).join(' | ');
}

String _elementsToString(Iterable<Element> elements) => elements.isEmpty
  ? '---'
  : elements.map((Element el) => el.name.toUpperCase()).join('/');

String _percentToString(double percent) =>
    percent != 0 ? '${percent.toStringAsFixed(1)}%' : '--';

String _probabilityToString(double probability) =>
    probability < 100 ? ' (${_percentToString(probability)})' : '';
