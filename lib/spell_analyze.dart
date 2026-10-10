// ignore_for_file: avoid_print

import 'package:tfields/extensions.dart';
import 'package:thlaby3_save_editor/save/enums/character.dart';
import 'package:thlaby3_save_editor/save/enums/element.dart';
import 'package:thlaby3_save_editor/save/enums/skills/ailment.dart';
import 'package:thlaby3_save_editor/save/enums/skills/buff.dart';
import 'package:thlaby3_save_editor/save/enums/skills/debuff.dart';
import 'package:thlaby3_save_editor/save/enums/skills/element.dart';
import 'package:thlaby3_save_editor/save/enums/skills/focus_reaction.dart';
import 'package:thlaby3_save_editor/save/enums/skills/heal.dart';
import 'package:thlaby3_save_editor/save/enums/skills/ko_reaction.dart';
import 'package:thlaby3_save_editor/save/enums/skills/race.dart';
import 'package:thlaby3_save_editor/save/enums/skills/requirement.dart';
import 'package:thlaby3_save_editor/save/enums/skills/skill.dart';
import 'package:thlaby3_save_editor/save/enums/skills/skill_augment.dart';
import 'package:thlaby3_save_editor/save/enums/skills/stat.dart';
import 'package:thlaby3_save_editor/save/enums/skills/turn_count.dart';
import 'package:thlaby3_save_editor/save/enums/skills/unique.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell_augment.dart';

typedef CondtionalDamageIncrease = ({
  double increase,
  bool Function(SkillReport) conditionCheck,
});

void main() {
  Iterable<SkillReport> char = makeReports(Character.renko);
  printReports(
    'Damage Report',
    char.where((SkillReport report) => report.dealsDamage).toList(),
    SkillReport.damageCompareTo,
    (SkillReport report) => report.toDamageReport(),
  );
  printReports(
    'Healing Report',
    char.where((SkillReport report) => report.providesHealing).toList(),
    SkillReport.healingCompareTo,
    (SkillReport report) => report.toHealingReport(),
  );
  printReports(
    'MP Healing Report',
    char.where((SkillReport report) => report.providesMpHealing).toList(),
    SkillReport.mpHealingCompareTo,
    (SkillReport report) => report.toMPHealingReport(),
  );
  printReports(
    'Buff Report',
    char.where((SkillReport report) => report.providesBuff).toList(),
    SkillReport.buffCompareTo,
    (SkillReport report) => report.toBuffReport(),
  );
  printReports(
    'Permanent Buff Report',
    char.where((SkillReport report) => report.providesPermanentBuff).toList(),
    SkillReport.permanentBuffCompareTo,
    (SkillReport report) => report.toPermanentBuffReport(),
  );
  printReports(
    'ATB Increase Report',
    char.where((SkillReport report) => report.providesAtbIncrease).toList(),
    SkillReport.atbIncreaseCompareTo,
    (SkillReport report) => report.toAtbIncreaseReport(),
  );
  printReports(
    'Ailment Report',
    char.where((SkillReport report) => report.inflictsAilment).toList(),
    SkillReport.ailmentCompareTo,
    (SkillReport report) => report.toAilmentReport(),
  );
  printReports(
    'Ailment Cleanse Report',
    char.where((SkillReport report) => report.cleansesAilment).toList(),
    SkillReport.ailmentCleansingCompareTo,
    (SkillReport report) => report.toAilmentCleansingReport(),
  );
  printReports(
    'Debuff Cleanse Report',
    char.where((SkillReport report) => report.cleansesDebuff).toList(),
    SkillReport.debuffCleansingCompareTo,
    (SkillReport report) => report.toDebuffCleansingReport(),
  );
  printReports(
    'Damage Increase Report',
    char.where((SkillReport report) => report.increasesDamage).toList(),
    SkillReport.damageIncreaseCompareTo,
    (SkillReport report) => report.toDamageIncreaseReport(),
  );
  printReports(
    'Damage Reduction Report',
    char.where((SkillReport report) => report.reducesDamage).toList(),
    SkillReport.damageReductionCompareTo,
    (SkillReport report) => report.toDamageReductionReport(),
  );
  printReports(
    'Stat Increase Report',
    char.where((SkillReport report) => report.increasesStats).toList(),
    SkillReport.statIncreaseCompareTo,
    (SkillReport report) => report.toStatIncreaseReport(),
  );
  printReports(
    'Resistance Increase Report',
    char.where((SkillReport report) => report.increasesResistances).toList(),
    SkillReport.resistanceIncreaseCompareTo,
    (SkillReport report) => report.toResistanceIncreaseReport(),
  );
}

Iterable<SkillReport> makeReports(Character character) {
  List<UniqueSkill> baseSkills = <UniqueSkill>[];
  List<SkillAugment> augments = <SkillAugment>[];
  for (UniqueSkill skill in character.flattenedUniqueSkills) {
    if (skill is SkillAugment) {
      augments.add(skill as SkillAugment);
    } else {
      baseSkills.add(skill);
    }
    if (skill is NaturallyAugmentedSkill) {
      augments.addAll(skill.naturalAugments);
    }
  }
  Map<UniqueSkill, List<SkillReport>> reportsBySkill =
      <UniqueSkill, List<SkillReport>>{};
  Map<String, double> damageIncreases = <String, double>{};
  Map<String, CondtionalDamageIncrease> conditionalDamageIncreases =
      <String, CondtionalDamageIncrease>{};
  for (UniqueSkill skill in baseSkills) {
    reportsBySkill[skill] = <SkillReport>[SkillReport.fromSkill(skill)];
    if (skill is DamageDealtBuffer) {
      damageIncreases[skill.prettyName] =
          (skill as DamageDealtBuffer).dmgDealtBuff;
    }
    if (skill is ElementMultiplierEnhancer) {
      ElementMultiplierEnhancer elementSkill =
          skill as ElementMultiplierEnhancer;
      conditionalDamageIncreases[skill.prettyName] = (
        increase: 100 * (elementSkill.multiplierIncrease - 1),
        conditionCheck: (SkillReport report) {
          if (report.baseSkill is! DamageSpell) {
            return false;
          }
          return report.elements.any(
            (Element element) => elementSkill.elements.contains(element),
          );
        },
      );
    }
  }
  for (SkillAugment skill in augments) {
    augmentReports(reportsBySkill[skill.baseSkill], skill, damageIncreases);
  }
  for (List<SkillReport> reportList in reportsBySkill.values) {
    List<SkillReport> augmentedReports = <SkillReport>[];
    for (MapEntry<String, double> entry in damageIncreases.entries) {
      augmentedReports.addAll(
        reportList.map(
          (SkillReport report) =>
              report.augmentForDamageDealt(entry.value, entry.key),
        ).nonNulls,
      );
    }
    reportList.addAll(augmentedReports);
  }
  for (List<SkillReport> reportList in reportsBySkill.values) {
    List<SkillReport> augmentedReports = <SkillReport>[];
    for (MapEntry<String, CondtionalDamageIncrease> entry
        in conditionalDamageIncreases.entries) {
      for (SkillReport report in reportList) {
        if (!entry.value.conditionCheck(report)) {
          continue;
        }
        SkillReport? newReport =
            report.augmentForDamageDealt(entry.value.increase, entry.key);
        if (newReport != null) {
          augmentedReports.add(newReport);
        }
      }
    }
    reportList.addAll(augmentedReports);
  }
  return reportsBySkill.values.expand((List<SkillReport> reports) => reports);
}

void augmentReports(
  List<SkillReport>? currentReports,
  SkillAugment skill,
  Map<String, double> damageIncreases,
) {
  List<SkillReport> augmentedReports;
  if (skill is TurnCountBasedAugment) {
    Set<int> turns = <int>{1};
    if (skill.turnCountCap != null) {
      int cap = skill.turnCountCap!;
      turns.addAll(<int>[cap ~/ 4, cap ~/ 2, cap * 3 ~/ 4, cap]);
    } else {
      turns.addAll(<int>[5, 10, 15, 20]);
    }
    augmentedReports = <SkillReport>[];
    for (int turnCount in turns) {
      augmentedReports.addAll(
        currentReports?.map(
          (SkillReport report) => report.augmentForTurns(skill, turnCount),
        ).nonNulls.toList() ?? <SkillReport>[],
      );
    }
  } else {
    augmentedReports = currentReports?.map(
      (SkillReport report) => report.augment(skill),
    ).nonNulls.toList() ?? <SkillReport>[];
  }
  if (skill is NaturalAugmentChain) {
    for (NaturalAugment chainSkill in skill.chainAugments) {
      augmentReports(augmentedReports, chainSkill, damageIncreases);
    }
  }
  currentReports?.addAll(augmentedReports);
  if (skill is DamageDealtBuffer) {
    damageIncreases[skill.description] =
        (skill as DamageDealtBuffer).dmgDealtBuff;
  }
}

void printReports(
  String reportHeader,
  List<SkillReport> reports,
  int Function(SkillReport, SkillReport) sortFunction,
  String Function(SkillReport) reportToString, {
  bool printReportsWithIdenticalEffects = false,
}) {
  print('=== $reportHeader ===');
  reports.sort(sortFunction);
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
      return -1;
    } else if (!isContinuous && other.isContinuous) {
      return 1;
    }
    return duration.compareTo(other.duration);
  }
}

class AilmentData implements Comparable<AilmentData> {
  int duration;
  double chance;

  AilmentData({required this.duration, required this.chance});

  AilmentData clone() => AilmentData(duration: duration, chance: chance);

  AilmentData.zero() : duration = 0, chance = 0;

  @override
  String toString() =>
      chance > 0 ? '$duration (${chance.toStringAsFixed(1)}%)' : '--';

  @override
  int compareTo(AilmentData other) {
    int durationCompare = duration.compareTo(other.duration);
    if (durationCompare != 0) {
      return durationCompare;
    }
    return chance.compareTo(other.chance);
  }
}

enum ReportEffectRange {
  self,
  singleEnemy,
  rowEnemyDiminished,
  allEnemies,
  singleAlly,
  allAlliesDiminished,
  allAlliesMinusSelf,
  allAllies,
  backline,
  party;

  factory ReportEffectRange.fromKoEffectRange(KoEffectRange range) =>
      switch (range) {
    KoEffectRange.self => ReportEffectRange.self,
    KoEffectRange.frontline => ReportEffectRange.allAllies,
    KoEffectRange.frontlineMinusSelf => ReportEffectRange.allAlliesMinusSelf,
    KoEffectRange.backline => ReportEffectRange.backline,
  };

  factory ReportEffectRange.fromSpellTargetMode(SpellTargetMode mode) =>
      switch (mode) {
    SpellTargetMode.singleEnemy => ReportEffectRange.singleEnemy,
    SpellTargetMode.rowEnemyDiminished => ReportEffectRange.rowEnemyDiminished,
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
  };

  factory ReportEffectRange.fromInitiativeRange(InitiativeRange range) =>
      switch (range) {
    InitiativeRange.self => ReportEffectRange.self,
    InitiativeRange.frontline => ReportEffectRange.allAllies,
  };
}

class SkillReport {
  // Common data attributes
  UniqueSkill baseSkill;
  int mpCost;
  int delay;
  List<Element> elements;
  ReportEffectRange effectRange;
  int cooldown;
  int accModifier;
  int? turnCount;
  List<SkillAugment> baseAugments;
  List<SkillAugment> augments;
  List<String> requirements;
  double probabilityGeneral;

  // Damage attributes
  double probabilityDamage;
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

  // Heal attributes
  double probabilityHeal;
  double percentDrain;
  PercentDuration hpRegen;
  double percentHeal;

  // MP heal attributes
  double probabilityMpHeal;
  double percentMpHeal;
  int flatMpHeal;

  // Buff attributes
  double probabilityBuff;
  int atkBuff;
  int defBuff;
  int magBuff;
  int mndBuff;
  int spdBuff;
  int accBuff;
  int evaBuff;

  // Permanent Buff attributes
  double probabilityPermBuff;
  int permAtkBuff;
  int permDefBuff;
  int permMagBuff;
  int permMndBuff;
  int permSpdBuff;
  int permAccBuff;
  int permEvaBuff;

  // ATB increase attributes
  double probabilityAtbIncrease;
  int atbIncrease;
  int atbInitiative;
  ReportEffectRange? customRangeAtbInitiative;

  // Ailment attributes
  double probabilityAilment;
  AilmentData psn;
  AilmentData par;
  AilmentData hvy;
  AilmentData sil;
  AilmentData trr;
  double shk;
  double dth;

  // Ailment cleanses
  double probabilityAilmentCleanse;
  List<String> ailmentCleanses;

  // Debuff cleanses
  double probabilityDebuffCleanse;
  List<String> debuffCleanses;

  // Damage increase
  double probabilityDmgIncrease;
  ReportEffectRange? customRangeDmgIncrease;
  PercentDuration damageIncreasedBuff;

  // Damage reduction
  double probabilityDmgReduction;
  ReportEffectRange? customRangeDmgReduction;
  PercentDuration damageReceivedBuff;

  // Stat increase
  double probabilityStatIncrease;
  int atkIncrease;
  int defIncrease;
  int magIncrease;
  int mndIncrease;
  int spdIncrease;
  int accIncrease;
  int evaIncrease;

  // Resistance increase
  double probabilityResIncrease;
  int psnIncrease;
  int parIncrease;
  int hvyIncrease;
  int shkIncrease;
  int trrIncrease;
  int silIncrease;
  int dthIncrease;
  int dbfIncrease;

  SkillReport({
    required this.probabilityGeneral,
    required this.probabilityDamage,
    required this.probabilityHeal,
    required this.probabilityMpHeal,
    required this.probabilityBuff,
    required this.probabilityPermBuff,
    required this.probabilityAtbIncrease,
    required this.probabilityAilment,
    required this.probabilityAilmentCleanse,
    required this.probabilityDebuffCleanse,
    required this.probabilityDmgIncrease,
    required this.probabilityDmgReduction,
    required this.probabilityStatIncrease,
    required this.probabilityResIncrease,
    required this.baseSkill,
    required this.mpCost,
    required this.delay,
    required this.elements,
    required this.effectRange,
    required this.cooldown,
    required this.accModifier,
    required this.baseAugments,
    required this.augments,
    required this.requirements,
    required this.multiplier,
    required this.defGuard,
    required this.mndGuard,
    required this.atkFactor,
    required this.magFactor,
    required this.defFactor,
    required this.mndFactor,
    required this.spdFactor,
    required this.hpPercentDamage,
    required this.percentDrain,
    required this.hpRegen,
    required this.percentHeal,
    required this.percentMpHeal,
    required this.flatMpHeal,
    required this.atkBuff,
    required this.defBuff,
    required this.magBuff,
    required this.mndBuff,
    required this.spdBuff,
    required this.accBuff,
    required this.evaBuff,
    required this.permAtkBuff,
    required this.permDefBuff,
    required this.permMagBuff,
    required this.permMndBuff,
    required this.permSpdBuff,
    required this.permAccBuff,
    required this.permEvaBuff,
    required this.atbIncrease,
    required this.atbInitiative,
    required this.psn,
    required this.par,
    required this.hvy,
    required this.sil,
    required this.trr,
    required this.shk,
    required this.dth,
    required this.ailmentCleanses,
    required this.debuffCleanses,
    required this.damageIncreasedBuff,
    required this.damageReceivedBuff,
    required this.multiplierAmplify,
    required this.atkIncrease,
    required this.defIncrease,
    required this.magIncrease,
    required this.mndIncrease,
    required this.spdIncrease,
    required this.accIncrease,
    required this.evaIncrease,
    required this.psnIncrease,
    required this.parIncrease,
    required this.hvyIncrease,
    required this.shkIncrease,
    required this.trrIncrease,
    required this.silIncrease,
    required this.dthIncrease,
    required this.dbfIncrease,
    this.customRangeAtbInitiative,
    this.customRangeDmgIncrease,
    this.customRangeDmgReduction,
    this.turnCount,
  });

  SkillReport.fromSkill(UniqueSkill skill) :
    probabilityGeneral = 100,
    probabilityDamage = 100,
    probabilityHeal = 100,
    probabilityMpHeal = 100,
    probabilityBuff = 100,
    probabilityPermBuff = 100,
    probabilityAtbIncrease = 100,
    probabilityAilment = 100,
    probabilityAilmentCleanse = 100,
    probabilityDebuffCleanse = 100,
    probabilityDmgIncrease = 100,
    probabilityDmgReduction = 100,
    probabilityStatIncrease = 100,
    probabilityResIncrease = 100,
    baseSkill = skill,
    multiplierAmplify = skill is DamageDealtAmplifyAugment
      ? (skill as DamageDealtAmplifyAugment).dmgDealtAmplification
      : 1,
    mpCost = skill is SpellSkill ? skill.mpCost : 0,
    delay = skill is SpellSkill ? skill.delay : -1,
    elements = skill is SpellSkill ? skill.elements : const <Element>[],
    effectRange = switch (skill) {
      SpellSkill() => ReportEffectRange.fromSpellTargetMode(skill.targetMode),
      KoReactioner() => ReportEffectRange.fromKoEffectRange(
          (skill as KoReactioner).effectRange,
        ),
      _ => ReportEffectRange.self,
    },
    cooldown = skill is CooldownSpell ? skill.cooldown : 0,
    accModifier = skill is DamageSpell ? skill.accModifier : 0,
    baseAugments = <SkillAugment>[],
    augments = <SkillAugment>[],
    requirements = <String>[
      if (skill is ConditionedEffect)
        ...(skill as ConditionedEffect).effectRequirements.map(
          (EffectRequirement req) => req.toString(),
        ),
      if (skill is ElementProtectionReactioner)
        '${skill.baseSkill.prettyName} procced',
      if (skill is RaceSlayReactioner) '${skill.baseSkill.prettyName} procced',
      if (skill is FocusReactioner) 'Focus used',
      if (skill is ConditionedFocusReactioner)
        ...(skill as ConditionedFocusReactioner).reactionRequirements.map(
          (EffectRequirement req) => req.toString(),
        ),
      if (skill is KoReactionerSkill) skill.koReactionTriggerString,
      if (skill is ConditionedKoReactioner)
        ...(skill as ConditionedKoReactioner).reactionRequirements.map(
          (EffectRequirement req) => req.toString(),
        ),
      if (skill is ConditionedSpellSkill)
        ...skill.castRequirements.map(
          (EffectRequirement req) => req.toString(),
        ),
    ],
    turnCount = null,
    multiplier = skill is DamageSpell ? skill.multiplier : 0,
    defGuard = skill is DamageSpell ? skill.defGuard : 0,
    mndGuard = skill is DamageSpell ? skill.mndGuard : 0,
    atkFactor = skill is DirectSpell ? skill.atkFactor : 0,
    magFactor = skill is MagicSpell ? skill.magFactor : 0,
    defFactor = skill is OtherFactorSpell ? skill.defFactor : 0,
    mndFactor = skill is OtherFactorSpell ? skill.mndFactor : 0,
    spdFactor = skill is OtherFactorSpell ? skill.spdFactor : 0,
    hpPercentDamage = skill is HpPercentDamageSpell ? skill.hpPercentDamage : 0,
    percentDrain = skill is HpDrainSpell ? skill.hpDrainPercent : 0,
    hpRegen = skill is HpRegenBuffer
      ? PercentDuration(
          percent: (skill as HpRegenBuffer).hpRegen,
          duration: (skill as HpRegenBuffer).hpRegenDuration,
        )
      : PercentDuration.zero(),
    percentHeal =
        skill is PercentHealer ? (skill as PercentHealer).healPercent : 0,
    percentMpHeal =
        skill is PercentMpHealer ? (skill as PercentMpHealer).mpHealPercent : 0,
    flatMpHeal =
        skill is FlatMpHealer ? (skill as FlatMpHealer).mpHealAmount : 0,
    atkBuff = skill is AttackBuffer ? (skill as AttackBuffer).atkBuff : 0,
    defBuff = skill is DefenseBuffer ? (skill as DefenseBuffer).defBuff : 0,
    magBuff = skill is MagicBuffer ? (skill as MagicBuffer).magBuff : 0,
    mndBuff = skill is MindBuffer ? (skill as MindBuffer).mndBuff : 0,
    spdBuff = skill is SpeedBuffer ? (skill as SpeedBuffer).spdBuff : 0,
    accBuff = skill is AccuracyBuffer ? (skill as AccuracyBuffer).accBuff : 0,
    evaBuff = skill is EvasionBuffer ? (skill as EvasionBuffer).evaBuff : 0,
    permAtkBuff = skill is PermanentAttackBuffer
      ? (skill as PermanentAttackBuffer).permAtkBuff
      : 0,
    permDefBuff = skill is PermanentDefenseBuffer
      ? (skill as PermanentDefenseBuffer).permDefBuff
      : 0,
    permMagBuff = skill is PermanentMagicBuffer
      ? (skill as PermanentMagicBuffer).permMagBuff
      : 0,
    permMndBuff = skill is PermanentMindBuffer
      ? (skill as PermanentMindBuffer).permMndBuff
      : 0,
    permSpdBuff = skill is PermanentSpeedBuffer
      ? (skill as PermanentSpeedBuffer).permSpdBuff
      : 0,
    permAccBuff = skill is PermanentAccuracyBuffer
      ? (skill as PermanentAccuracyBuffer).permAccBuff
      : 0,
    permEvaBuff = skill is PermanentEvasionBuffer
      ? (skill as PermanentEvasionBuffer).permEvaBuff
      : 0,
    atbIncrease = skill is AtbIncreaser && skill is! AtbInitiativeIncreaser
      ? (skill as AtbIncreaser).atbIncrease
      : 0,
    atbInitiative = skill is AtbInitiativeIncreaser
      ? (skill as AtbInitiativeIncreaser).atbIncrease
      : 0,
    customRangeAtbInitiative = skill is AtbInitiativeIncreaser
      ? ReportEffectRange.fromInitiativeRange(
          (skill as AtbInitiativeIncreaser).initiativeRange,
        )
      : null,
    psn = AilmentData.zero(),
    par = skill is ParalysisInflictor
      ? AilmentData(
          duration: (skill as ParalysisInflictor).parDuration,
          chance: (skill as ParalysisInflictor).parChance,
        )
      : AilmentData.zero(),
    hvy = AilmentData.zero(),
    sil = skill is SilenceInflictor
      ? AilmentData(
          duration: (skill as SilenceInflictor).silDuration,
          chance: (skill as SilenceInflictor).silChance,
        )
      : AilmentData.zero(),
    trr = AilmentData.zero(),
    shk = 0,
    dth = 0,
    ailmentCleanses = <String>[
      if (skill is PoisonCleanser) 'PSN',
      if (skill is ParalysisCleanser) 'PAR',
      if (skill is HeavyCleanser) 'HVY',
      if (skill is SilenceCleanser) 'SIL',
      if (skill is TerrorCleanser) 'TRR',
    ],
    debuffCleanses = <String>[
      if (skill is AttackDebuffCleanser) 'ATK',
      if (skill is DefenseDebuffCleanser) 'DEF',
      if (skill is MagicDebuffCleanser) 'MAG',
      if (skill is MindDebuffCleanser) 'MND',
      if (skill is SpeedDebuffCleanser) 'SPD',
      if (skill is AccuracyDebuffCleanser) 'ACC',
      if (skill is EvasionDebuffCleanser) 'EVA',
    ],
    damageIncreasedBuff = skill is DamageDealtBuffer
      ? PercentDuration(
          percent: (skill as DamageDealtBuffer).dmgDealtBuff,
          duration: (skill as DamageDealtBuffer).dmgDealtBuffDuration,
        )
      : PercentDuration.zero(),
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
    atkIncrease =
        skill is AttackIncreaser ? (skill as AttackIncreaser).atkIncrease : 0,
    defIncrease =
        skill is DefenseIncreaser ? (skill as DefenseIncreaser).defIncrease : 0,
    magIncrease =
        skill is MagicIncreaser ? (skill as MagicIncreaser).magIncrease : 0,
    mndIncrease =
        skill is MindIncreaser ? (skill as MindIncreaser).mndIncrease : 0,
    spdIncrease =
        skill is SpeedIncreaser ? (skill as SpeedIncreaser).spdIncrease : 0,
    accIncrease = skill is AccuracyIncreaser
      ? (skill as AccuracyIncreaser).accIncrease
      : 0,
    evaIncrease =
        skill is EvasionIncreaser ? (skill as EvasionIncreaser).evaIncrease : 0,
    psnIncrease = skill is PoisonResIncreaser
      ? (skill as PoisonResIncreaser).psnIncrease
      : 0,
    parIncrease = skill is ParalysisResIncreaser
      ? (skill as ParalysisResIncreaser).parIncrease
      : 0,
    hvyIncrease = skill is HeavyResIncreaser
      ? (skill as HeavyResIncreaser).hvyIncrease
      : 0,
    shkIncrease = skill is ShockResIncreaser
      ? (skill as ShockResIncreaser).shkIncrease
      : 0,
    trrIncrease = skill is TerrorResIncreaser
      ? (skill as TerrorResIncreaser).trrIncrease
      : 0,
    silIncrease = skill is SilenceResIncreaser
      ? (skill as SilenceResIncreaser).silIncrease
      : 0,
    dthIncrease = skill is DeathResIncreaser
      ? (skill as DeathResIncreaser).dthIncrease
      : 0,
    dbfIncrease = skill is DebuffResIncreaser
      ? (skill as DebuffResIncreaser).dbfIncrease
      : 0;

  SkillReport clone() => SkillReport(
    probabilityGeneral: probabilityGeneral,
    probabilityDamage: probabilityDamage,
    probabilityHeal: probabilityHeal,
    probabilityMpHeal: probabilityMpHeal,
    probabilityBuff: probabilityBuff,
    probabilityPermBuff: probabilityPermBuff,
    probabilityAtbIncrease: probabilityAtbIncrease,
    probabilityAilment: probabilityAilment,
    probabilityAilmentCleanse: probabilityAilmentCleanse,
    probabilityDebuffCleanse: probabilityDebuffCleanse,
    probabilityDmgIncrease: probabilityDmgIncrease,
    probabilityDmgReduction: probabilityDmgReduction,
    probabilityStatIncrease: probabilityStatIncrease,
    probabilityResIncrease: probabilityResIncrease,
    baseSkill: baseSkill,
    multiplierAmplify: multiplierAmplify,
    mpCost: mpCost,
    delay: delay,
    elements: elements,
    effectRange: effectRange,
    customRangeAtbInitiative: customRangeAtbInitiative,
    customRangeDmgIncrease: customRangeDmgIncrease,
    customRangeDmgReduction: customRangeDmgReduction,
    cooldown: cooldown,
    accModifier: accModifier,
    multiplier: multiplier,
    defGuard: defGuard,
    mndGuard: mndGuard,
    atkFactor: atkFactor,
    magFactor: magFactor,
    defFactor: defFactor,
    mndFactor: mndFactor,
    spdFactor: spdFactor,
    hpPercentDamage: hpPercentDamage,
    percentDrain: percentDrain,
    hpRegen: hpRegen.clone(),
    percentHeal: percentHeal,
    percentMpHeal: percentMpHeal,
    flatMpHeal: flatMpHeal,
    atkBuff: atkBuff,
    defBuff: defBuff,
    magBuff: magBuff,
    mndBuff: mndBuff,
    spdBuff: spdBuff,
    accBuff: accBuff,
    evaBuff: evaBuff,
    permAtkBuff: permAtkBuff,
    permDefBuff: permDefBuff,
    permMagBuff: permMagBuff,
    permMndBuff: permMndBuff,
    permSpdBuff: permSpdBuff,
    permAccBuff: permAccBuff,
    permEvaBuff: permEvaBuff,
    atbIncrease: atbIncrease,
    atbInitiative: atbInitiative,
    psn: psn.clone(),
    par: par.clone(),
    hvy: hvy.clone(),
    sil: sil.clone(),
    trr: trr.clone(),
    shk: shk,
    dth: dth,
    ailmentCleanses: ailmentCleanses.toList(),
    debuffCleanses: debuffCleanses.toList(),
    damageIncreasedBuff: damageIncreasedBuff.clone(),
    damageReceivedBuff: damageReceivedBuff.clone(),
    baseAugments: baseAugments.toList(),
    augments: augments.toList(),
    requirements: requirements.toList(),
    turnCount: turnCount,
    atkIncrease: atkIncrease,
    defIncrease: defIncrease,
    magIncrease: magIncrease,
    mndIncrease: mndIncrease,
    spdIncrease: spdIncrease,
    accIncrease: accIncrease,
    evaIncrease: evaIncrease,
    psnIncrease: psnIncrease,
    parIncrease: parIncrease,
    hvyIncrease: hvyIncrease,
    shkIncrease: shkIncrease,
    trrIncrease: trrIncrease,
    silIncrease: silIncrease,
    dthIncrease: dthIncrease,
    dbfIncrease: dbfIncrease,
  );

  SkillReport? _validateAugment(SkillAugment augment) {
    SkillReport newReport = clone();
    if (
      augment is SkillAugmentChainSkill &&
      augments.contains(augment.baseAugment)
    ) {
      return null;
    }
    if (
      augment is SpellNaturalAugmentChainSkill &&
      augments.contains(augment.baseAugment)
    ) {
      return null;
    }
    if (augment is SkillAugmentSkill) {
      newReport.baseAugments.add(augment);
      List<SkillAugmentSkill> requiredAugments =
          augment.requiredAugments.toList();
      if (augment is SkillAugmentChainSkill) {
        newReport.baseAugments.add(augment.baseAugment);
        requiredAugments.remove(augment.baseAugment);
      }
      if (
        requiredAugments.isNotEmpty &&
        requiredAugments.any(
          (SkillAugment required) => !newReport.baseAugments.contains(required),
        )
      ) {
        return null;
      }
    }
    return newReport;
  }

  bool applyAugment(SkillAugment augment, double probability) {
    bool didAugment = false;
    // General augments
    if (augment is DelayAugment || augment is CooldownAugment) {
      didAugment = true;
      probabilityGeneral *= probability / 100;
    }
    if (augment is DelayAugment) {
      delay += augment.delay;
    }
    if (augment is CooldownAugment) {
      cooldown += augment.cooldown;
    }
    // Damage augments
    if (
      augment is DamageDealtAmplifyAugment ||
      augment is MultiplierAugment ||
      augment is GuardAugment ||
      augment is PowAugment
    ) {
      didAugment = true;
      probabilityDamage *= probability / 100;
    }
    if (augment is DamageDealtAmplifyAugment) {
      multiplierAmplify = augment.dmgDealtAmplification;
    }
    if (augment is MultiplierAugment) {
      multiplier += augment.multiplier;
    }
    if (augment is GuardAugment) {
      defGuard += augment.defGuard;
      mndGuard += augment.mndGuard;
    }
    if (augment is PowAugment) {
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
    // Heal augments
    if (
      augment is HpDrainAugment ||
      augment is HpRegenBuffAugment ||
      augment is PercentHealAugment
    ) {
      didAugment = true;
      probabilityHeal *= probability / 100;
    }
    if (augment is HpDrainAugment) {
      percentDrain += augment.hpDrainPercent;
    }
    if (augment is HpRegenBuffAugment) {
      hpRegen.percent += augment.hpRegen;
      hpRegen.duration += augment.hpRegenDuration;
    }
    if (augment is PercentHealAugment) {
      percentHeal += augment.healPercent;
    }
    // MP Heal augments
    if (augment is PercentMpHealAugment) {
      didAugment = true;
      percentMpHeal += augment.mpHealPercent;
      probabilityMpHeal *= probability / 100;
    }
    // Buff augments
    if (
      augment is AttackBuffAugment ||
      augment is DefenseBuffAugment ||
      augment is MagicBuffAugment ||
      augment is MindBuffAugment ||
      augment is SpeedBuffAugment ||
      augment is AccuracyBuffAugment ||
      augment is EvasionBuffAugment
    ) {
      didAugment = true;
      probabilityBuff *= probability / 100;
    }
    if (augment is AttackBuffAugment) {
      atkBuff += augment.atkBuff;
    }
    if (augment is DefenseBuffAugment) {
      defBuff += augment.defBuff;
    }
    if (augment is MagicBuffAugment) {
      magBuff += augment.magBuff;
    }
    if (augment is MindBuffAugment) {
      mndBuff += augment.mndBuff;
    }
    if (augment is SpeedBuffAugment) {
      spdBuff += augment.spdBuff;
    }
    if (augment is AccuracyBuffAugment) {
      accBuff += augment.accBuff;
    }
    if (augment is EvasionBuffAugment) {
      evaBuff += augment.evaBuff;
    }
    // Permanent buff augments
    if (
      augment is PermanentAttackBuffAugment ||
      augment is PermanentDefenseBuffAugment ||
      augment is PermanentMagicBuffAugment ||
      augment is PermanentMindBuffAugment ||
      augment is PermanentSpeedBuffAugment ||
      augment is PermanentAccuracyBuffAugment ||
      augment is PermanentEvasionBuffAugment
    ) {
      didAugment = true;
      probabilityPermBuff *= probability / 100;
    }
    if (augment is PermanentAttackBuffAugment) {
      permAtkBuff += augment.permAtkBuff;
    }
    if (augment is PermanentDefenseBuffAugment) {
      permDefBuff += augment.permDefBuff;
    }
    if (augment is PermanentMagicBuffAugment) {
      permMagBuff += augment.permMagBuff;
    }
    if (augment is PermanentMindBuffAugment) {
      permMndBuff += augment.permMndBuff;
    }
    if (augment is PermanentSpeedBuffAugment) {
      permSpdBuff += augment.permSpdBuff;
    }
    if (augment is PermanentAccuracyBuffAugment) {
      permAccBuff += augment.permAccBuff;
    }
    if (augment is PermanentEvasionBuffAugment) {
      permEvaBuff += augment.permEvaBuff;
    }
    // ATB increase augments
    if (augment is AtbIncreaseAugment) {
      didAugment = true;
      atbIncrease += augment.atbIncrease;
      probabilityAtbIncrease *= probability / 100;
    }
    // Ailment augments
    if (augment is ParalysisAugment) {
      didAugment = true;
      par.duration += augment.parDuration;
      par.chance += augment.parChance;
      probabilityAilment *= probability / 100;
    }
    // Ailment cleanse augments
    if (
      augment is PoisonCleanserAugment ||
      augment is ParalysisCleanserAugment ||
      augment is HeavyCleanserAugment ||
      augment is SilenceCleanserAugment ||
      augment is TerrorCleanserAugment
    ) {
      didAugment = true;
      probabilityAilmentCleanse *= probability / 100;
    }
    if (augment is PoisonCleanserAugment) {
      ailmentCleanses.add('PSN');
    }
    if (augment is ParalysisCleanserAugment) {
      ailmentCleanses.add('PAR');
    }
    if (augment is HeavyCleanserAugment) {
      ailmentCleanses.add('HVY');
    }
    if (augment is SilenceCleanserAugment) {
      ailmentCleanses.add('SIL');
    }
    if (augment is TerrorCleanserAugment) {
      ailmentCleanses.add('TRR');
    }
    // Debuff cleanse augments
    if (
      augment is AttackDebuffCleanserAugment ||
      augment is DefenseDebuffCleanserAugment ||
      augment is MagicDebuffCleanserAugment ||
      augment is MindDebuffCleanserAugment ||
      augment is SpeedDebuffCleanserAugment ||
      augment is AccuracyDebuffCleanserAugment ||
      augment is EvasionDebuffCleanserAugment
    ) {
      didAugment = true;
      probabilityDebuffCleanse *= probability / 100;
    }
    if (augment is AttackDebuffCleanserAugment) {
      debuffCleanses.add('ATK');
    }
    if (augment is DefenseDebuffCleanserAugment) {
      debuffCleanses.add('DEF');
    }
    if (augment is MagicDebuffCleanserAugment) {
      debuffCleanses.add('MAG');
    }
    if (augment is MindDebuffCleanserAugment) {
      debuffCleanses.add('MND');
    }
    if (augment is SpeedDebuffCleanserAugment) {
      debuffCleanses.add('SPD');
    }
    if (augment is AccuracyDebuffCleanserAugment) {
      debuffCleanses.add('ACC');
    }
    if (augment is EvasionDebuffCleanserAugment) {
      debuffCleanses.add('EVA');
    }
    // Damage dealt augments
    if (augment is DamageDealtBuffAugment) {
      didAugment = true;
      damageIncreasedBuff.percent += augment.dmgDealtBuff;
      damageIncreasedBuff.duration += augment.dmgDealtBuffDuration;
      probabilityDmgIncrease *= probability / 100;
    }
    // Damage received augments
    if (
      augment is DamageReceivedBuffAugment ||
      augment is PercentDamageReduceAugment
    ) {
      didAugment = true;
      probabilityDmgReduction *= probability / 100;
    }
    if (augment is DamageReceivedBuffAugment) {
      damageReceivedBuff.percent += augment.dmgReceivedBuff;
      damageReceivedBuff.duration += augment.dmgReceivedBuffDuration;
    }
    if (augment is PercentDamageReduceAugment) {
      damageReceivedBuff.percent += augment.dmgReducedPercent;
    }
    // Stat increase augments
    if (
      augment is AttackIncreaseAugment ||
      augment is DefenseIncreaseAugment ||
      augment is MagicIncreaseAugment ||
      augment is MindIncreaseAugment ||
      augment is SpeedIncreaseAugment ||
      augment is AccuracyIncreaseAugment ||
      augment is EvasionIncreaseAugment
    ) {
      didAugment = true;
      probabilityStatIncrease *= probability / 100;
    }
    if (augment is AttackIncreaseAugment) {
      atkIncrease += augment.atkIncrease;
    }
    if (augment is DefenseIncreaseAugment) {
      defIncrease += augment.defIncrease;
    }
    if (augment is MagicIncreaseAugment) {
      magIncrease += augment.magIncrease;
    }
    if (augment is MindIncreaseAugment) {
      mndIncrease += augment.mndIncrease;
    }
    if (augment is SpeedIncreaseAugment) {
      spdIncrease += augment.spdIncrease;
    }
    if (augment is AccuracyIncreaseAugment) {
      accIncrease += augment.accIncrease;
    }
    if (augment is EvasionIncreaseAugment) {
      evaIncrease += augment.evaIncrease;
    }
    // Resistance increase augments
    if (
      augment is PoisonResIncreaseAugment ||
      augment is ParalysisResIncreaseAugment ||
      augment is HeavyResIncreaseAugment ||
      augment is ShockResIncreaseAugment ||
      augment is TerrorResIncreaseAugment ||
      augment is SilenceResIncreaseAugment ||
      augment is DeathResIncreaseAugment ||
      augment is DebuffResIncreaseAugment
    ) {
      didAugment = true;
      probabilityResIncrease *= probability / 100;
    }
    if (augment is PoisonResIncreaseAugment) {
      psnIncrease += augment.psnIncrease;
    }
    if (augment is ParalysisResIncreaseAugment) {
      parIncrease += augment.parIncrease;
    }
    if (augment is HeavyResIncreaseAugment) {
      hvyIncrease += augment.hvyIncrease;
    }
    if (augment is ShockResIncreaseAugment) {
      shkIncrease += augment.shkIncrease;
    }
    if (augment is TerrorResIncreaseAugment) {
      trrIncrease += augment.trrIncrease;
    }
    if (augment is SilenceResIncreaseAugment) {
      silIncrease += augment.silIncrease;
    }
    if (augment is DeathResIncreaseAugment) {
      dthIncrease += augment.dthIncrease;
    }
    if (augment is DebuffResIncreaseAugment) {
      dbfIncrease += augment.dbfIncrease;
    }
    return didAugment;
  }

  bool applyAugmentForTurns(SkillAugment augment, int turnCount) {
    bool didAugment = false;
    if (augment is MultiplierMultiplyPerTurnAugment) {
      didAugment = true;
      multiplier *= augment.multiplierForTurns(turnCount);
    }
    if (augment is DefenseBuffPerTurnAugment) {
      didAugment = true;
      defBuff += augment.defBuffForTurns(turnCount);
    }
    if (augment is MindBuffPerTurnAugment) {
      didAugment = true;
      mndBuff += augment.mndBuffForTurns(turnCount);
    }
    return didAugment;
  }

  SkillReport? augment(SkillAugment augment) {
    SkillReport? newReport = _validateAugment(augment);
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
      if (augment is ConditionedEffect) {
        List<EffectRequirement> requirements =
            (augment as ConditionedEffect).effectRequirements;
        for (EffectRequirement requirement in requirements) {
          if (requirement is! RandomNumberRequirement) {
            newReport.requirements.add(requirement.toString());
          }
        }
      }
      if (augment is CustomAugmentRange) {
        ReportEffectRange newRange =
            ReportEffectRange.fromAugmentRange(augment.augmentRange);
        if (augment is DamageDealtBuffAugment) {
          newReport.customRangeDmgIncrease = newRange;
        }
        if (augment is DamageReceivedBuffAugment) {
          newReport.customRangeDmgReduction = newRange;
        }
      }
    }
    return didAugment ? newReport : null;
  }

  SkillReport? augmentForTurns(SkillAugment augment, int turnCount) {
    SkillReport? newReport = _validateAugment(augment);
    if (newReport == null) {
      return null;
    }
    newReport.turnCount = turnCount;
    bool didAugment = newReport.applyAugmentForTurns(augment, turnCount);
    if (didAugment) {
      newReport.augments.add(augment);
      if (augment is TurnCountResetAugment) {
        newReport.requirements.add('Resets turn counter');
      }
    }
    return didAugment ? newReport : null;
  }

  SkillReport? augmentForDamageDealt(double multiplier, String requirement) {
    if (power <= 0) {
      return null;
    }
    SkillReport newReport = clone();
    newReport.multiplier *= 1 + ((multiplier / 100) * multiplierAmplify);
    newReport.requirements.add(requirement);
    return newReport;
  }

  double get _offense =>
      atkFactor + magFactor + defFactor + mndFactor + spdFactor;

  double get _defense => defGuard + mndGuard;

  double get power => (_offense / 100) * (multiplier / 100);

  double get pierce => _defense > 0 ? _offense / _defense : double.infinity;

  bool get dealsDamage => _offense > 0;

  bool get providesHealing =>
      _offense < 0 ||
      percentDrain > 0 ||
      hpRegen.percent > 0 ||
      percentHeal > 0;

  bool get providesMpHealing => percentMpHeal > 0 || flatMpHeal > 0;

  bool get providesBuff =>
      atkBuff > 0 ||
      defBuff > 0 ||
      magBuff > 0 ||
      mndBuff > 0 ||
      spdBuff > 0 ||
      accBuff > 0 ||
      evaBuff > 0;

  bool get providesPermanentBuff =>
      permAtkBuff > 0 ||
      permDefBuff > 0 ||
      permMagBuff > 0 ||
      permMndBuff > 0 ||
      permSpdBuff > 0 ||
      permAccBuff > 0 ||
      permEvaBuff > 0;

  bool get providesAtbIncrease => atbIncrease > 0 || atbInitiative > 0;

  bool get inflictsAilment =>
      shk > 0 ||
      dth > 0 ||
      psn.chance > 0 ||
      par.chance > 0 ||
      hvy.chance > 0 ||
      sil.chance > 0 ||
      trr.chance > 0;

  bool get cleansesAilment => ailmentCleanses.isNotEmpty;

  bool get cleansesDebuff => debuffCleanses.isNotEmpty;

  bool get increasesDamage => damageIncreasedBuff.percent > 0;

  bool get reducesDamage => damageReceivedBuff.percent > 0;

  bool get increasesStats =>
      atkIncrease > 0 ||
      defIncrease > 0 ||
      magIncrease > 0 ||
      mndIncrease > 0 ||
      spdIncrease > 0 ||
      accIncrease > 0 ||
      evaIncrease > 0;

  bool get increasesResistances =>
      psnIncrease > 0 ||
      parIncrease > 0 ||
      hvyIncrease > 0 ||
      shkIncrease > 0 ||
      trrIncrease > 0 ||
      silIncrease > 0 ||
      dthIncrease > 0 ||
      dbfIncrease > 0;

  String _elementsToString() => elements.isEmpty
    ? '---'
    : elements.map((Element el) => el.name.toUpperCase()).join('/');

  String _percentToString(double percent) =>
      percent > 0 ? '${percent.toStringAsFixed(1)}%' : '--';

  String _probabilityToString(double probability) =>
      probability < 100 ? ' (${_percentToString(probability)})' : '';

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

  String _commonReport(
    double probability, {
    ReportEffectRange? rangeOverride,
  }) =>
      'Dly: $delay | Acc: $accModifier | Cd: $cooldown | '
      'MP: $mpCost | T: ${turnCount?.toString().padLeft(2, '0') ?? '--'} | '
      '${_elementsToString()} | '
      '${(rangeOverride ?? effectRange).name.upperCaseFirstChar()} | '
      '${baseSkill.prettyName}'
      '${_probabilityToString(probability)}';
  //'${_probabilityToString(probability)}'
  //'${_augmentsToString()}'
  //'${_requirementsToString()}';

  String toDamageReport() => 'Pow: ${power.toStringAsFixed(2)} | '
      'Prc: ${pierce.toStringAsFixed(2)} | '
      '${_commonReport(probabilityGeneral * probabilityDamage / 100)}';

  String toHealingReport() =>
      'Pow: ${power < 0 ? (-power).toStringAsFixed(2) : '--'} | '
      'Fix: ${_percentToString(percentHeal)} | '
      'Rgn: $hpRegen | '
      'Drn: ${_percentToString(percentDrain)} | '
      '${_commonReport(probabilityGeneral * probabilityHeal / 100)}';

  String toMPHealingReport() => 'Pct: ${_percentToString(percentMpHeal)} | '
      'Flt: $flatMpHeal | '
      '${_commonReport(probabilityGeneral * probabilityMpHeal / 100)}';

  String toBuffReport() => 'ATK: ${atkBuff > 0 ? atkBuff : '--'} | '
      'DEF: ${defBuff > 0 ? defBuff : '--'} | '
      'MAG: ${magBuff > 0 ? magBuff : '--'} | '
      'MND: ${mndBuff > 0 ? mndBuff : '--'} | '
      'SPD: ${spdBuff > 0 ? spdBuff : '--'} | '
      'ACC: ${accBuff > 0 ? accBuff : '--'} | '
      'EVA: ${evaBuff > 0 ? evaBuff : '--'} | '
      '${_commonReport(probabilityGeneral * probabilityBuff / 100)}';

  String toPermanentBuffReport() =>
      'ATK: ${permAtkBuff > 0 ? permAtkBuff : '--'} | '
      'DEF: ${permDefBuff > 0 ? permDefBuff : '--'} | '
      'MAG: ${permMagBuff > 0 ? permMagBuff : '--'} | '
      'MND: ${permMndBuff > 0 ? permMndBuff : '--'} | '
      'SPD: ${permSpdBuff > 0 ? permSpdBuff : '--'} | '
      'ACC: ${permAccBuff > 0 ? permAccBuff : '--'} | '
      'EVA: ${permEvaBuff > 0 ? permEvaBuff : '--'} | '
      '${_commonReport(probabilityGeneral * probabilityPermBuff / 100)}';

  String toAtbIncreaseReport() => 'Inc: $atbIncrease | '
      'Init: $atbInitiative | '
      '${_commonReport(
    probabilityGeneral * probabilityAtbIncrease / 100,
    rangeOverride: customRangeAtbInitiative,
  )}';

  String toAilmentReport() => 'PSN: $psn | PAR: $par | HVY: $hvy | SIL: $sil | '
      'TRR: $trr | SHK: ${shk > 0 ? shk : '--'} | '
      'DTH: ${dth > 0 ? dth : '--'} | '
      '${_commonReport(probabilityGeneral * probabilityAilment / 100)}';

  String toAilmentCleansingReport() => '${ailmentCleanses.join(', ')} | '
      '${_commonReport(probabilityGeneral * probabilityAilmentCleanse / 100)}';

  String toDebuffCleansingReport() => '${debuffCleanses.join(', ')} | '
      '${_commonReport(probabilityGeneral * probabilityDebuffCleanse / 100)}';

  String toDamageIncreaseReport() => 'Dmg Increase: $damageIncreasedBuff | '
      '${_commonReport(
    probabilityGeneral * probabilityDmgIncrease / 100,
    rangeOverride: customRangeDmgIncrease,
  )}';

  String toDamageReductionReport() => 'Dmg Reduction: $damageReceivedBuff | '
      '${_commonReport(
    probabilityGeneral * probabilityDmgReduction / 100,
    rangeOverride: customRangeDmgReduction,
  )}';

  String toStatIncreaseReport() =>
      'ATK: ${atkIncrease > 0 ? atkIncrease : '--'} | '
      'DEF: ${defIncrease > 0 ? defIncrease : '--'} | '
      'MAG: ${magIncrease > 0 ? magIncrease : '--'} | '
      'MND: ${mndIncrease > 0 ? mndIncrease : '--'} | '
      'SPD: ${spdIncrease > 0 ? spdIncrease : '--'} | '
      'ACC: ${accIncrease > 0 ? accIncrease : '--'} | '
      'EVA: ${evaIncrease > 0 ? evaIncrease : '--'} | '
      '${_commonReport(probabilityGeneral * probabilityStatIncrease / 100)}';

  String toResistanceIncreaseReport() =>
      'PSN: ${psnIncrease > 0 ? psnIncrease : '--'} | '
      'PAR: ${parIncrease > 0 ? parIncrease : '--'} | '
      'HVY: ${hvyIncrease > 0 ? hvyIncrease : '--'} | '
      'SHK: ${shkIncrease > 0 ? shkIncrease : '--'} | '
      'TRR: ${trrIncrease > 0 ? trrIncrease : '--'} | '
      'SIL: ${silIncrease > 0 ? silIncrease : '--'} | '
      'DTH: ${dthIncrease > 0 ? dthIncrease : '--'} | '
      'DBF: ${dbfIncrease > 0 ? dbfIncrease : '--'} | '
      '${_commonReport(probabilityGeneral * probabilityResIncrease / 100)}';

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
    int turnCompare = (foo.turnCount ?? 0).compareTo(bar.turnCount ?? 0);
    if (turnCompare != 0) {
      return -turnCompare;
    }
    return -foo.probabilityGeneral.compareTo(bar.probabilityGeneral);
  }

  static int damageCompareTo(SkillReport foo, SkillReport bar) {
    int powerCompare = foo.power.compareTo(bar.power);
    if (powerCompare != 0) {
      return -powerCompare;
    }
    int pierceCompare = foo.pierce.compareTo(bar.pierce);
    if (pierceCompare != 0) {
      return -pierceCompare;
    }
    int probabilityCompare =
        foo.probabilityDamage.compareTo(bar.probabilityDamage);
    if (probabilityCompare != 0) {
      return -probabilityCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int healingCompareTo(SkillReport foo, SkillReport bar) {
    int powerCompare = (-foo.power).compareTo(-bar.power);
    if (powerCompare != 0) {
      return -powerCompare;
    }
    int healCompare = foo.percentHeal.compareTo(bar.percentHeal);
    if (healCompare != 0) {
      return -healCompare;
    }
    int regenCompare = foo.hpRegen.compareTo(bar.hpRegen);
    if (regenCompare != 0) {
      return -regenCompare;
    }
    int drainCompare = foo.percentDrain.compareTo(bar.percentDrain);
    if (drainCompare != 0) {
      return -drainCompare;
    }
    int probabilityCompare = foo.probabilityHeal.compareTo(bar.probabilityHeal);
    if (probabilityCompare != 0) {
      return -probabilityCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int mpHealingCompareTo(SkillReport foo, SkillReport bar) {
    int percentCompare = foo.percentMpHeal.compareTo(bar.percentMpHeal);
    if (percentCompare != 0) {
      return -percentCompare;
    }
    int flatCompare = foo.flatMpHeal.compareTo(bar.flatMpHeal);
    if (flatCompare != 0) {
      return -flatCompare;
    }
    int probabilityCompare =
        foo.probabilityMpHeal.compareTo(bar.probabilityMpHeal);
    if (probabilityCompare != 0) {
      return -probabilityCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int buffCompareTo(SkillReport foo, SkillReport bar) {
    int atkCompare = foo.atkBuff.compareTo(bar.atkBuff);
    if (atkCompare != 0) {
      return -atkCompare;
    }
    int defCompare = foo.defBuff.compareTo(bar.defBuff);
    if (defCompare != 0) {
      return -defCompare;
    }
    int magCompare = foo.magBuff.compareTo(bar.magBuff);
    if (magCompare != 0) {
      return -magCompare;
    }
    int mndCompare = foo.mndBuff.compareTo(bar.mndBuff);
    if (mndCompare != 0) {
      return -mndCompare;
    }
    int spdCompare = foo.spdBuff.compareTo(bar.spdBuff);
    if (spdCompare != 0) {
      return -spdCompare;
    }
    int accCompare = foo.accBuff.compareTo(bar.accBuff);
    if (accCompare != 0) {
      return -accCompare;
    }
    int evaCompare = foo.evaBuff.compareTo(bar.evaBuff);
    if (evaCompare != 0) {
      return -evaCompare;
    }
    int probabilityCompare = foo.probabilityBuff.compareTo(bar.probabilityBuff);
    if (probabilityCompare != 0) {
      return -probabilityCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int permanentBuffCompareTo(SkillReport foo, SkillReport bar) {
    int atkCompare = foo.permAtkBuff.compareTo(bar.permAtkBuff);
    if (atkCompare != 0) {
      return -atkCompare;
    }
    int defCompare = foo.permDefBuff.compareTo(bar.permDefBuff);
    if (defCompare != 0) {
      return -defCompare;
    }
    int magCompare = foo.permMagBuff.compareTo(bar.permMagBuff);
    if (magCompare != 0) {
      return -magCompare;
    }
    int mndCompare = foo.permMndBuff.compareTo(bar.permMndBuff);
    if (mndCompare != 0) {
      return -mndCompare;
    }
    int spdCompare = foo.permSpdBuff.compareTo(bar.permSpdBuff);
    if (spdCompare != 0) {
      return -spdCompare;
    }
    int accCompare = foo.permAccBuff.compareTo(bar.permAccBuff);
    if (accCompare != 0) {
      return -accCompare;
    }
    int evaCompare = foo.permEvaBuff.compareTo(bar.permEvaBuff);
    if (evaCompare != 0) {
      return -evaCompare;
    }
    int probabilityCompare =
        foo.probabilityPermBuff.compareTo(bar.probabilityPermBuff);
    if (probabilityCompare != 0) {
      return -probabilityCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int atbIncreaseCompareTo(SkillReport foo, SkillReport bar) {
    int increaseCompare = foo.atbIncrease.compareTo(bar.atbIncrease);
    if (increaseCompare != 0) {
      return -increaseCompare;
    }
    int initiativeCompare = foo.atbInitiative.compareTo(bar.atbInitiative);
    if (initiativeCompare != 0) {
      return -initiativeCompare;
    }
    int probabilityCompare =
        foo.probabilityAtbIncrease.compareTo(bar.probabilityAtbIncrease);
    if (probabilityCompare != 0) {
      return -probabilityCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int ailmentCompareTo(SkillReport foo, SkillReport bar) {
    int psnCompare = foo.psn.compareTo(bar.psn);
    if (psnCompare != 0) {
      return -psnCompare;
    }
    int parCompare = foo.par.compareTo(bar.par);
    if (parCompare != 0) {
      return -parCompare;
    }
    int hvyCompare = foo.hvy.compareTo(bar.hvy);
    if (hvyCompare != 0) {
      return -hvyCompare;
    }
    int silCompare = foo.sil.compareTo(bar.sil);
    if (silCompare != 0) {
      return -silCompare;
    }
    int trrCompare = foo.trr.compareTo(bar.trr);
    if (trrCompare != 0) {
      return -trrCompare;
    }
    int shkCompare = foo.shk.compareTo(bar.shk);
    if (shkCompare != 0) {
      return -shkCompare;
    }
    int dthCompare = foo.dth.compareTo(bar.dth);
    if (dthCompare != 0) {
      return -dthCompare;
    }
    int probabilityCompare =
        foo.probabilityAilment.compareTo(bar.probabilityAilment);
    if (probabilityCompare != 0) {
      return -probabilityCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int ailmentCleansingCompareTo(SkillReport foo, SkillReport bar) {
    int countCompare =
        foo.ailmentCleanses.length.compareTo(bar.ailmentCleanses.length);
    if (countCompare != 0) {
      return -countCompare;
    }
    int probabilityCompare =
        foo.probabilityAilmentCleanse.compareTo(bar.probabilityAilmentCleanse);
    if (probabilityCompare != 0) {
      return -probabilityCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int debuffCleansingCompareTo(SkillReport foo, SkillReport bar) {
    int countCompare =
        foo.debuffCleanses.length.compareTo(bar.debuffCleanses.length);
    if (countCompare != 0) {
      return -countCompare;
    }
    int probabilityCompare =
        foo.probabilityDebuffCleanse.compareTo(bar.probabilityDebuffCleanse);
    if (probabilityCompare != 0) {
      return -probabilityCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int damageIncreaseCompareTo(SkillReport foo, SkillReport bar) {
    int damageCompare =
        foo.damageIncreasedBuff.compareTo(bar.damageIncreasedBuff);
    if (damageCompare != 0) {
      return -damageCompare;
    }
    int probabilityCompare =
        foo.probabilityDmgIncrease.compareTo(bar.probabilityDmgIncrease);
    if (probabilityCompare != 0) {
      return -probabilityCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int damageReductionCompareTo(SkillReport foo, SkillReport bar) {
    int damageCompare =
        foo.damageReceivedBuff.compareTo(bar.damageReceivedBuff);
    if (damageCompare != 0) {
      return -damageCompare;
    }
    int probabilityCompare =
        foo.probabilityDmgReduction.compareTo(bar.probabilityDmgReduction);
    if (probabilityCompare != 0) {
      return -probabilityCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int statIncreaseCompareTo(SkillReport foo, SkillReport bar) {
    int atkCompare = foo.atkIncrease.compareTo(bar.atkIncrease);
    if (atkCompare != 0) {
      return -atkCompare;
    }
    int defCompare = foo.defIncrease.compareTo(bar.defIncrease);
    if (defCompare != 0) {
      return -defCompare;
    }
    int magCompare = foo.magIncrease.compareTo(bar.magIncrease);
    if (magCompare != 0) {
      return -magCompare;
    }
    int mndCompare = foo.mndIncrease.compareTo(bar.mndIncrease);
    if (mndCompare != 0) {
      return -mndCompare;
    }
    int spdCompare = foo.spdIncrease.compareTo(bar.spdIncrease);
    if (spdCompare != 0) {
      return -spdCompare;
    }
    int accCompare = foo.accIncrease.compareTo(bar.accIncrease);
    if (accCompare != 0) {
      return -accCompare;
    }
    int evaCompare = foo.evaIncrease.compareTo(bar.evaIncrease);
    if (evaCompare != 0) {
      return -evaCompare;
    }
    int probabilityCompare =
        foo.probabilityStatIncrease.compareTo(bar.probabilityStatIncrease);
    if (probabilityCompare != 0) {
      return -probabilityCompare;
    }
    return _commonCompareTo(foo, bar);
  }

  static int resistanceIncreaseCompareTo(SkillReport foo, SkillReport bar) {
    int psnCompare = foo.psnIncrease.compareTo(bar.psnIncrease);
    if (psnCompare != 0) {
      return -psnCompare;
    }
    int parCompare = foo.parIncrease.compareTo(bar.parIncrease);
    if (parCompare != 0) {
      return -parCompare;
    }
    int hvyCompare = foo.hvyIncrease.compareTo(bar.hvyIncrease);
    if (hvyCompare != 0) {
      return -hvyCompare;
    }
    int silCompare = foo.silIncrease.compareTo(bar.silIncrease);
    if (silCompare != 0) {
      return -silCompare;
    }
    int trrCompare = foo.trrIncrease.compareTo(bar.trrIncrease);
    if (trrCompare != 0) {
      return -trrCompare;
    }
    int shkCompare = foo.shkIncrease.compareTo(bar.shkIncrease);
    if (shkCompare != 0) {
      return -shkCompare;
    }
    int dthCompare = foo.dthIncrease.compareTo(bar.dthIncrease);
    if (dthCompare != 0) {
      return -dthCompare;
    }
    int dbfCompare = foo.dbfIncrease.compareTo(bar.dbfIncrease);
    if (dbfCompare != 0) {
      return -dbfCompare;
    }
    int probabilityCompare =
        foo.probabilityResIncrease.compareTo(bar.probabilityResIncrease);
    if (probabilityCompare != 0) {
      return -probabilityCompare;
    }
    return _commonCompareTo(foo, bar);
  }
}
