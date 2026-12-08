import 'package:thlaby3_save_editor/save/enums/element.dart';
import 'package:thlaby3_save_editor/save/enums/skills/skill_augment.dart';
import 'package:thlaby3_save_editor/save/enums/spells/alice.dart';
import 'package:thlaby3_save_editor/save/enums/spells/maribel.dart';
import 'package:thlaby3_save_editor/save/enums/spells/meiling.dart';
import 'package:thlaby3_save_editor/save/enums/spells/reimu.dart';
import 'package:thlaby3_save_editor/save/enums/spells/renko.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell.dart';

/// A mixin for augments that apply to a spell, as opposed to a generic skill
mixin SpellAugment on SkillAugment {
  /// The spell the augment acts on
  @override
  SpellSkill get baseSkill;
}

/// A mixin for skills that augment a spell's functionalities
mixin SpellAugmentSkill on SkillAugmentSkill implements SpellAugment {
  static const List<SpellAugmentSkill> values = <SpellAugmentSkill>[
    // Reimu spell augments
    yinYangOrbParAffix,
    yinYangOrbPow,
    yinYangOrbDelay,
    yinYangOrbParBoost,
    yinYangOrbDelay2,
    yinYangOrbCooldownPow,
    barrierTalisman2,
    recoveryTalisman2,
    greatHakureiBarrierTurn,
    greatHakureiBarrierSelfProtect,
    greatHakureiBarrierRegen,
    greatHakureiBarrierRegen2,
    persuasionNeedleMultiplier,
    persuasionNeedleGuard,
    persuasionNeedleHpDrain,
    flashExorcismBarrierDelay,
    flashExorcismBarrierTurn,
    flashExorcismBarrierDamageTaken,
    flashExorcismBarrierDamageTaken2,
    dreamSealTurn,
    dreamSealDamageAmplifier,
    // Renko spell augments
    eagerSupportMentalCare,
    eagerSupportSelfCare,
    eagerSupportDevotedHeart,
    firstAidTraining,
    warningBeacon2,
    signalBeacon2,
    swiftBeacon2,
    targetBeacon2,
    assaultBeaconTurnGauge,
    assaultBeaconTurnConversion,
    assaultBeacon2,
    assaultBeaconHpLoss,
    celestialStasisTurnGauge,
    celestialStasisTurnConversion,
    // Maribel spell augments
    hazyBarrierAttackLucidification,
    hazyBarrierAttackSpi,
    noviceBarrierRecovery,
    noviceBarrierRecovery2,
    noviceBarrier2,
    noviceBarrier3,
    noviceBarrierKnowledge,
    disorderlyBarrierThirdLayer,
    disorderlyBarrierFourthLayer,
    disorderlyBarrierExpansion,
    abilityUnbridledGuardPierce,
    abilityUnbridledPowerControl,
    abilityUnbridledGuardPierce2,
    abilityUnbridledPowerDevelopment,
    abilityUnbridledPowerAwakening,
    chaosBarrierBoundary,
    chaosBarrierDoubleBoost,
    overflowingAnomalousPowerAnomaly,
    overflowingAnomalousPowerFearsome,
    overflowingAnomalousPowerBudding,
    // Meiling spell augments
    restorativeQigongAilmentRecovery,
    qiCrestBlossomingLightOrbQigongGain,
    qiCrestBlossomingLightOrbParAffix,
    qiCrestBlossomingLightOrb2,
    qiCrestBlossomingLightOrbParBoost,
    qiCrestStarPulseShotQigongParAffix,
    mountainBreakingCannonQigongGain,
    mountainBreakingCannon2,
    mountainBreakingCannonDelay,
    mountainBreakingCannon3,
    mountainBreakingCannonQigongGain2,
    masterfulMountainBreakingCannonGuardPierce,
    colorfulRainQigongGain,
    colorfulRainQigongRecoveryUp,
    qigongEnvelopment2,
    qigongEnvelopment3,
    directAttackCounter2,
    directAttackCounter3,
    // Alice spell augments
    artfulSacrificeAcc,
    artfulSacrificeGunpowder,
    shanghaiDollsHvy,
    manipulatePuppet2,
    tripwireWireArt,
    tripwire2,
    tripwireAilmentBoost,
  ];
}

/// A mixin for skills that augment another natural augment, effectively
/// replacing it
mixin SpellNaturalAugmentChainSkill on SpellAugmentSkill {
  /// The augment the augment acts on
  NaturalAugment get baseAugment;
}

/// A mixin for skills that augment another augment skill, effectively replacing
/// it
mixin SpellAugmentChainSkill on SkillAugmentChainSkill, SpellAugmentSkill {
  /// The augment the augment acts on
  @override
  SpellAugmentSkill get baseAugment;
}

/// A mixin for augments that change a spell's delay
mixin DelayAugment on SpellAugment {
  /// How much post-use delay increases by
  int get delay;
}

/// A mixin for augments that change a spell's mp cost
mixin MPCostAugment on SpellAugment {
  /// How much the mp cost increases by
  int get mpCost;
}

/// A mixin for augments that change a spell's cooldown
mixin CooldownAugment on SpellAugment {
  /// How much post-use cooldown increases by
  int get cooldown;
}

/// A mixin for augments that change a spell's elements
mixin ElementAugment on SpellAugment {
  /// The new elements associated with the spell
  List<Element> get elements;
}

/// A mixin for augments that change a spell's pow
mixin PowAugment on SpellAugment {
  @override
  DamageSpell get baseSkill;

  /// How much pow increases by
  double get pow;
}

/// A mixin for augments that change a spell's pow multiplicatively
mixin PowMultiplyAugment on SpellAugment {
  @override
  DamageSpell get baseSkill;

  /// How much pow increases by
  double get pow;
}

/// A mixin for augments that change a spell's multiplier
mixin MultiplierAugment on SpellAugment {
  @override
  DamageSpell get baseSkill;

  /// How much multiplier increases by
  double get multiplier;
}

/// A mixin for augments that change a spell's multiplier multiplicatively
mixin MultiplierMultiplyAugment on SpellAugment {
  @override
  DamageSpell get baseSkill;

  /// How much multiplier is multiplied by
  double get multiplier;
}

/// A mixin for augments that change a spell's guard factors
mixin GuardAugment on SpellAugment {
  @override
  DamageSpell get baseSkill;

  /// How much the defense guard factor increases by
  double get defGuard;

  /// How much the mind guard factor increases by
  double get mndGuard;
}

/// A mixin for augments that change a spell's accuracy modifier
mixin AccuracyAugment on SpellAugment {
  @override
  DamageSpell get baseSkill;

  /// How much the accuracy modifier increases by
  int get accModifier;
}

/// A mixin for augments that change a fixed hp percent damage
mixin HpPercentDamageAugment on SpellAugment {
  /// How much more percentage of current HP is dealt as damage
  double get hpPercentDamage;
}

/// A mixin for augments that change a spell's hp drain percent
mixin HpDrainAugment on SpellAugment {
  @override
  DamageSpell get baseSkill;

  /// How much more percentage of damage dealt that becomes HP heal
  double get hpDrainPercent;
}

/// A mixin for augments that change a spell's damage dealt buffs amplification
mixin DamageDealtAmplifyAugment on SpellAugment {
  @override
  DamageSpell get baseSkill;

  /// How much to increase the damage dealt buff amplification by
  double get dmgDealtAmplification;
}
