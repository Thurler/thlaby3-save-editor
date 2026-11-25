import 'package:tfields/extensions.dart';
import 'package:thlaby3_save_editor/save/enums/skills/focus_reaction.dart';
import 'package:thlaby3_save_editor/save/enums/skills/skill.dart';
import 'package:thlaby3_save_editor/save/enums/skills/synergy.dart';
import 'package:thlaby3_save_editor/save/enums/skills/training.dart';
import 'package:thlaby3_save_editor/save/enums/skills/unique.dart';
import 'package:thlaby3_save_editor/save/enums/spells/maribel.dart';
import 'package:thlaby3_save_editor/save/enums/spells/meiling.dart';
import 'package:thlaby3_save_editor/save/enums/spells/reimu.dart';
import 'package:thlaby3_save_editor/save/enums/spells/renko.dart';
import 'package:thlaby3_save_editor/save/skill_tree.dart';

/// A struct containing a character's base stats
class BaseStats {
  final double hp;
  final double atk;
  final double def;
  final double mag;
  final double mnd;
  final double spd;
  final int acc;
  final int eva;

  const BaseStats({
    required this.hp,
    required this.atk,
    required this.def,
    required this.mag,
    required this.mnd,
    required this.spd,
    required this.acc,
    required this.eva,
  });

  const BaseStats.zero() :
    hp = 0,
    atk = 0,
    def = 0,
    mag = 0,
    mnd = 0,
    spd = 0,
    acc = 0,
    eva = 0;
}

/// The characters in the game and the static data relating to their in-game
/// attributes
enum Character {
  reimu(
    <Mastery>[Mastery.mythical, Mastery.divine, Mastery.arcane],
    <Personality>[
      Personality.prodigy,
      Personality.freeSpirited,
      Personality.facilitator,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{
        1: yinYangOrb,
        2: PassiveSkill.hakureiProtection,
        5: barrierTalisman,
        7: recoveryTalisman,
      },
      LevelGate.second: <int, UniqueSkill>{
        0: armoredYinYangOrb,
        1: yinYangOrbParAffix,
        4: youkaiBuster,
        5: reimuPrivileges,
        6: barrierTalisman2,
        7: recoveryTalisman2,
        8: persuasionNeedle,
        10: focusedRecitation,
      },
      LevelGate.third: <int, UniqueSkill>{
        0: armoredYinYangOrb2,
        1: yinYangOrbPow,
        2: PassiveSkill.hakureiProtection2,
        5: greatHakureiBarrier,
        6: hakureiTalisman,
        7: flashExorcismBarrier,
      },
      LevelGate.fourth: <int, UniqueSkill>{
        2: PassiveSkill.hakureiProtection3,
        4: youkaiBuster2,
        5: reimuPrivileges2,
        6: greatHakureiBarrierTurn,
        8: persuasionNeedleMultiplier,
        9: dreamSeal,
        11: finalPrayer,
      },
      LevelGate.fifth: <int, UniqueSkill>{
        0: armoredYinYangOrbBoost,
        1: yinYangOrbDelay,
        2: PassiveSkill.hakureiProtectionRange,
        3: youkaiBusterShield,
        5: greatHakureiBarrierSelfProtect,
        6: greatHakureiBarrierRegen,
        7: flashExorcismBarrierDelay,
        8: persuasionNeedleGuard,
        10: finalPrayer2,
      },
      LevelGate.sixth: <int, UniqueSkill>{
        0: yinYangOrbParBoost,
        4: reimuPrivilegesPerm,
        5: reimuPrivilegesShare,
        7: flashExorcismBarrierTurn,
        8: persuasionNeedleHpDrain,
        9: dreamSealTurn,
        10: dreamSealDamageAmplifier,
        11: finalPrayerRange,
      },
      LevelGate.seventh: <int, UniqueSkill>{
        0: yinYangOrbDelay2,
        1: yinYangOrbCooldownPow,
        3: PassiveSkill.turnCounterPreservation,
        6: flashExorcismBarrierDamageTaken,
        7: greatHakureiBarrierRegen2,
      },
      LevelGate.eighth: <int, UniqueSkill>{
        4: PassiveSkill.turnCounterPreservation2,
        6: flashExorcismBarrierDamageTaken2,
        11: trueFinalPrayer,
      },
    },
    baseStats: BaseStats(
      hp: 13.6,
      atk: 10.8,
      def: 9.8,
      mag: 12.4,
      mnd: 11.8,
      spd: 11,
      acc: 98,
      eva: 2,
    ),
  ),
  renko(
    <Mastery>[Mastery.cultural, Mastery.madness, Mastery.engineering],
    <Personality>[
      Personality.facilitator,
      Personality.brainy,
      Personality.altruistic,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{
        2: eagerSupport,
        3: readingStars,
        4: firstAid,
      },
      LevelGate.second: <int, UniqueSkill>{
        0: warningBeacon,
        1: PassiveSkill.beaconSpecialist,
        2: signalBeacon,
        5: knowledgeStrangeStrings,
      },
      LevelGate.third: <int, UniqueSkill>{
        0: swiftBeacon,
        1: targetBeacon,
        2: eagerSupportMentalCare,
        4: firstAidTraining,
        5: maryShield,
      },
      LevelGate.fourth: <int, UniqueSkill>{
        0: warningBeacon2,
        1: PassiveSkill.adeptBeaconSpecialist,
        2: signalBeacon2,
        3: abilityReadStars,
        4: abilityReadMoon,
        5: knowledgeStrangeStrings2,
        7: PassiveSkill.learningListExpansion1,
        8: firCldDamage,
        9: wndNtrDamage,
        10: mysSpiDamage,
        11: drkPhyDamage,
      },
      LevelGate.fifth: <int, UniqueSkill>{
        0: swiftBeacon2,
        1: targetBeacon2,
        2: eagerSupportSelfCare,
        4: PassiveSkill.firstAidEmergencySmoke,
        5: maryKnight,
        8: directDamage,
        10: magicDamage,
      },
      LevelGate.sixth: <int, UniqueSkill>{
        1: assaultBeacon,
        3: eagerSupportDevotedHeart,
        4: skillfulTreatment,
        5: knowledgeStrangeStringsShield,
        7: PassiveSkill.learningListExpansion2,
        8: firCldDamage2,
        9: wndNtrDamage2,
        10: mysSpiDamage2,
        11: drkPhyDamage2,
      },
      LevelGate.seventh: <int, UniqueSkill>{
        0: assaultBeaconTurnGauge,
        1: assaultBeaconTurnConversion,
        3: celestialStasis,
        8: ailmentBoost,
        10: buffDebuffBoost,
      },
      LevelGate.eighth: <int, UniqueSkill>{
        0: assaultBeacon2,
        2: assaultBeaconHpLoss,
        3: celestialStasisTurnGauge,
        4: celestialStasisTurnConversion,
        7: PassiveSkill.learningListExpansion3,
        8: directDamage2,
        9: PassiveSkill.learningCooldown,
        10: PassiveSkill.learningMpCost,
        11: magicDamage2,
      },
    },
    baseStats: BaseStats(
      hp: 12.4,
      atk: 7.8,
      def: 8,
      mag: 7.8,
      mnd: 7.2,
      spd: 11.4,
      acc: 98,
      eva: 4,
    ),
  ),
  maribel(
    <Mastery>[Mastery.cultural, Mastery.divine, Mastery.arcane],
    <Personality>[
      Personality.upfront,
      Personality.airheaded,
      Personality.innerFacing,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{
        1: hazyBarrierDefense,
        3: hazyBarrierAttack,
        5: relativePsychology,
      },
      LevelGate.second: <int, UniqueSkill>{
        2: noviceBarrier,
        3: disorderlyBarrier,
        4: hazyBarrierAttackLucidification,
        5: boundaryManipulation,
      },
      LevelGate.third: <int, UniqueSkill>{
        1: noviceBarrierRecovery,
        2: noviceBarrier2,
        3: disorderlyBarrierThirdLayer,
        4: boundaryAnchoring,
        5: abilitySeeBarriers,
        6: relativePsychologySecrets,
        7: abilityUnbridled,
        8: quickCharge,
        9: renkosEyes,
      },
      LevelGate.fourth: <int, UniqueSkill>{
        1: noviceBarrierRecovery2,
        2: noviceBarrier3,
        4: hazyBarrierAttackSpi,
        5: overflowingAnomalousPower,
        6: PassiveSkill.abilityFiddleBarriers,
        8: abilityUnbridledGuardPierce,
      },
      LevelGate.fifth: <int, UniqueSkill>{
        2: chaosBarrier,
        3: disorderlyBarrierFourthLayer,
        4: PassiveSkill.hazyBuffAbsorption,
        5: abilityUnderstandBoundaries,
        6: relativePsychologyMastery,
        7: abilityUnbridledPowerControl,
        8: focusedRecitation,
      },
      LevelGate.sixth: <int, UniqueSkill>{
        3: chaosBarrierBoundary,
        4: hazyMoonBarrier,
        5: overflowingAnomalousPowerAnomaly,
        8: abilityUnbridledGuardPierce2,
        9: quickCharge2,
      },
      LevelGate.seventh: <int, UniqueSkill>{
        1: noviceBarrierKnowledge,
        2: chaosBarrierDoubleBoost,
        3: disorderlyBarrierExpansion,
        6: PassiveSkill.boundaryFantasyReality,
        7: abilityUnbridledPowerDevelopment,
        9: renkosPartner,
      },
      LevelGate.eighth: <int, UniqueSkill>{
        4: PassiveSkill.maryMagician,
        5: overflowingAnomalousPowerFearsome,
        6: overflowingAnomalousPowerBudding,
        7: abilityUnbridledPowerAwakening,
        9: PassiveSkill.allEncompassingGuardPierce,
      },
    },
    additionalSkillRequirements: <UniqueSkill, List<Skill>>{
      focusedRecitation: <Skill>[quickCharge],
    },
    baseStats: BaseStats(
      hp: 9.8,
      atk: 5.2,
      def: 9.6,
      mag: 12.4,
      mnd: 8.8,
      spd: 13,
      acc: 108,
      eva: 1,
    ),
  ),
  meiling(
    <Mastery>[Mastery.vigor, Mastery.botanical, Mastery.heavy],
    <Personality>[
      Personality.laborer,
      Personality.easygoing,
      Personality.sturdy,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{
        0: blossomingLightOrb,
        2: combo,
        6: restorativeQigong,
        8: focusedGuard,
        9: bondsScarletDevilMansion,
      },
      LevelGate.second: <int, UniqueSkill>{
        1: qiCrestBlossomingLightOrb,
        2: combo2,
        3: mountainBreakingCannon,
        5: qigongEnvelopment,
        6: restorativeQigongAilmentRecovery,
        7: colorfulRain,
        8: initialQigongGain,
        9: gatekeepersDuty,
      },
      LevelGate.third: <int, UniqueSkill>{
        1: qiCrestBlossomingLightOrbQigongGain,
        2: directAttackCounter,
        3: mountainBreakingCannonQigongGain,
        4: painToQigong,
        5: qigongToStats,
        6: parSlay,
        7: colorfulRainQigongGain,
      },
      LevelGate.fourth: <int, UniqueSkill>{
        1: qiCrestBlossomingLightOrbParAffix,
        2: qiCrestStarPulseShot,
        3: mountainBreakingCannon2,
        4: qiCrestMountainBreakingCannon,
        5: qigongEnvelopment2,
        6: qigongFromParFoes,
        7: PassiveSkill.parRemovalDown,
        8: initialQigongGain2,
      },
      LevelGate.fifth: <int, UniqueSkill>{
        1: qiCrestBlossomingLightOrb2,
        2: directAttackCounter2,
        3: mountainBreakingCannonDelay,
        4: painToQigong2,
        6: parSlay2,
        7: colorfulRainQigongRecoveryUp,
        8: focusedGuard2,
        9: bondsScarletDevilMansion2,
      },
      LevelGate.sixth: <int, UniqueSkill>{
        1: qiCrestBlossomingLightOrbParBoost,
        2: qiCrestStarPulseShotQigongParAffix,
        3: mountainBreakingCannon3,
        4: masterfulMountainBreakingCannon,
        5: qigongEnvelopment3,
        6: PassiveSkill.masterfulQigongEnvelopment,
        7: PassiveSkill.parRemovalDown2,
        8: initialQigongGain3,
        9: gatekeepersDuty2,
      },
      LevelGate.seventh: <int, UniqueSkill>{
        2: directAttackCounter3,
        3: mountainBreakingCannonQigongGain2,
        4: painToQigong3,
        5: jiQigongResultsTraining,
        6: jiQigongMuscleSolstice,
        9: bondsScarletDevilMansion3,
      },
      LevelGate.eighth: <int, UniqueSkill>{
        2: masterfulEarthMovingStarPulseShot,
        4: masterfulMountainBreakingCannonGuardPierce,
        5: jiQigongCulminationTraining,
        6: PassiveSkill.jiQigong2,
      },
    },
    baseStats: BaseStats(
      hp: 18.2,
      atk: 11.6,
      def: 11.6,
      mag: 4,
      mnd: 8.8,
      spd: 10.8,
      acc: 98,
      eva: 8,
    ),
  ),
  alice(
    <Mastery>[Mastery.inorganic, Mastery.arcane, Mastery.engineering],
    <Personality>[
      Personality.perfectionist,
      Personality.creative,
      Personality.actuallyNice,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{
        1: UncategorizedUniqueSkill.manipulatePuppet,
        4: UncategorizedUniqueSkill.artfulSacrifice,
        5: UncategorizedUniqueSkill.shanghaiDolls,
      },
      LevelGate.second: <int, UniqueSkill>{
        3: UncategorizedUniqueSkill.tripwire,
        4: UncategorizedUniqueSkill.artfulSacrificeAcc,
        5: UncategorizedUniqueSkill.artfulSacrificeGunpowder,
        6: UncategorizedUniqueSkill.shanghaiDollsHvy,
        7: UncategorizedUniqueSkill.inorganicExpert,
      },
      LevelGate.third: <int, UniqueSkill>{
        0: UncategorizedUniqueSkill.manipulatePuppet2,
        1: UncategorizedUniqueSkill.mercilessPursuit,
        5: UncategorizedUniqueSkill.hangedHouraiDolls,
        6: UncategorizedUniqueSkill.dollGuard,
        7: UncategorizedUniqueSkill.inorganicExpert2,
        8: quickCharge,
        9: UncategorizedUniqueSkill.mAliceCannonAlice,
      },
      LevelGate.fourth: <int, UniqueSkill>{
        0: UncategorizedUniqueSkill.manipulatePuppetShanghaiOption,
        1: UncategorizedUniqueSkill.manipulatePuppetDuration,
        2: UncategorizedUniqueSkill.tripwireWireArt,
        3: UncategorizedUniqueSkill.tripwire2,
        8: UncategorizedUniqueSkill.soldierOfCross,
        9: UncategorizedUniqueSkill.efficientPuppeteering,
      },
      LevelGate.fifth: <int, UniqueSkill>{
        0: UncategorizedUniqueSkill.manipulatePuppetHouraiOption,
        1: UncategorizedUniqueSkill.mercilessPursuit2,
        2: UncategorizedUniqueSkill.littleLegion,
        3: UncategorizedUniqueSkill.tripwireAilmentBoost,
        4: UncategorizedUniqueSkill.suicideSquad,
        5: UncategorizedUniqueSkill.dollCrusader,
        6: UncategorizedUniqueSkill.inorganicExpertDamageTaken,
      },
      LevelGate.sixth: <int, UniqueSkill>{
        0: UncategorizedUniqueSkill.manipulatePuppetMpCut,
        1: UncategorizedUniqueSkill.manipulatePuppetDuration2,
        2: UncategorizedUniqueSkill.tripwireHighWireArt,
        3: UncategorizedUniqueSkill.littleLegionDamageRange,
        4: UncategorizedUniqueSkill.suicideSquadSize,
        5: UncategorizedUniqueSkill.returnInanimateness,
        6: UncategorizedUniqueSkill.dollGuard2,
      },
      LevelGate.seventh: <int, UniqueSkill>{
        0: UncategorizedUniqueSkill.manipulatePuppetTripwireOption,
        1: UncategorizedUniqueSkill.ailmentChance,
        2: UncategorizedUniqueSkill.littleLegionAtkAffix,
        4: UncategorizedUniqueSkill.returnInanimatenessBombLobbing,
        5: UncategorizedUniqueSkill.dollCrusader2,
        6: UncategorizedUniqueSkill.guardianMarionette,
        8: quickCharge2,
        9: UncategorizedUniqueSkill.mAliceCannonAlice2,
      },
      LevelGate.eighth: <int, UniqueSkill>{
        0: UncategorizedUniqueSkill.manipulatePuppetOptionChance,
        3: UncategorizedUniqueSkill.dollsWar,
        4: UncategorizedUniqueSkill.suicideSquadSize2,
        9: UncategorizedUniqueSkill.efficientPuppeteering2,
      },
    },
  ),
  nitori(
    <Mastery>[Mastery.engineering, Mastery.cultural, Mastery.heavy],
    <Personality>[
      Personality.cheapskate,
      Personality.diligent,
      Personality.outgoing,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  aya(
    <Mastery>[Mastery.weaponry, Mastery.bestial, Mastery.inorganic],
    <Personality>[
      Personality.speedy,
      Personality.nihilist,
      Personality.perfectionist,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  patchouli(
    <Mastery>[Mastery.arcane, Mastery.elemental, Mastery.cultural],
    <Personality>[Personality.brainy, Personality.loner, Personality.dense],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  cirno(
    <Mastery>[Mastery.vigor, Mastery.elemental, Mastery.botanical],
    <Personality>[
      Personality.prankster,
      Personality.lively,
      Personality.courageous,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  keine(
    <Mastery>[Mastery.cultural, Mastery.mythical, Mastery.protective],
    <Personality>[
      Personality.diligent,
      Personality.altruistic,
      Personality.caretaker,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  doremy(
    <Mastery>[Mastery.madness, Mastery.garment, Mastery.vigor],
    <Personality>[
      Personality.freeSpirited,
      Personality.mysterious,
      Personality.supportive,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  yukari(
    <Mastery>[Mastery.mythical, Mastery.arcane, Mastery.cultural],
    <Personality>[
      Personality.overwhelmingPresence,
      Personality.innerFacing,
      Personality.caretaker,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  marisa(
    <Mastery>[Mastery.arcane, Mastery.garment, Mastery.elemental],
    <Personality>[
      Personality.hardWorker,
      Personality.heroic,
      Personality.passionate,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  koishi(
    <Mastery>[Mastery.madness, Mastery.inorganic, Mastery.garment],
    <Personality>[
      Personality.selfReliant,
      Personality.innerFacing,
      Personality.finisher,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  sumireko(
    <Mastery>[Mastery.divine, Mastery.engineering, Mastery.cultural],
    <Personality>[
      Personality.challengeSeeker,
      Personality.courageous,
      Personality.heroic,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  ran(
    <Mastery>[Mastery.bestial, Mastery.arcane, Mastery.divine],
    <Personality>[Personality.alluring, Personality.earnest, Personality.loyal],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  chen(
    <Mastery>[Mastery.bestial, Mastery.vigor, Mastery.botanical],
    <Personality>[Personality.lively, Personality.clumsy, Personality.speedy],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  sanae(
    <Mastery>[Mastery.garment, Mastery.cultural, Mastery.engineering],
    <Personality>[
      Personality.laidback,
      Personality.supportive,
      Personality.harmonyWithNature,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  kanako(
    <Mastery>[Mastery.heavy, Mastery.engineering, Mastery.inorganic],
    <Personality>[
      Personality.divine,
      Personality.outgoing,
      Personality.overwhelmingPresence,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  suwako(
    <Mastery>[Mastery.botanical, Mastery.mythical, Mastery.garment],
    <Personality>[
      Personality.cheerful,
      Personality.airheaded,
      Personality.divine,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  remilia(
    <Mastery>[Mastery.heavy, Mastery.vigor, Mastery.mythical],
    <Personality>[
      Personality.grandiose,
      Personality.overwhelmingPresence,
      Personality.thorough,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  sakuya(
    <Mastery>[Mastery.weaponry, Mastery.inorganic, Mastery.madness],
    <Personality>[
      Personality.mysterious,
      Personality.secretlyCrazy,
      Personality.coolHeaded,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  junko(
    <Mastery>[Mastery.divine, Mastery.arcane, Mastery.bestial],
    <Personality>[
      Personality.coolHeaded,
      Personality.mysterious,
      Personality.divine,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  hecatia(
    <Mastery>[Mastery.heavy, Mastery.elemental, Mastery.madness],
    <Personality>[
      Personality.nonconformist,
      Personality.divine,
      Personality.selfReliant,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  youmu(
    <Mastery>[Mastery.weaponry, Mastery.protective, Mastery.inorganic],
    <Personality>[
      Personality.hardWorker,
      Personality.laborer,
      Personality.dense,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  rumia(
    <Mastery>[Mastery.elemental, Mastery.vigor, Mastery.garment],
    <Personality>[
      Personality.laidback,
      Personality.dense,
      Personality.airheaded,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  kogasa(
    <Mastery>[Mastery.inorganic, Mastery.botanical, Mastery.protective],
    <Personality>[
      Personality.laborer,
      Personality.sensitive,
      Personality.loyal,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  reisen(
    <Mastery>[Mastery.madness, Mastery.bestial, Mastery.divine],
    <Personality>[
      Personality.thorough,
      Personality.hardWorker,
      Personality.facilitator,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  rin(
    <Mastery>[Mastery.bestial, Mastery.weaponry, Mastery.madness],
    <Personality>[
      Personality.upfront,
      Personality.alluring,
      Personality.nihilist,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  kasen(
    <Mastery>[Mastery.botanical, Mastery.bestial, Mastery.heavy],
    <Personality>[
      Personality.caretaker,
      Personality.goodPerson,
      Personality.harmonyWithNature,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  yuugi(
    <Mastery>[Mastery.heavy, Mastery.protective, Mastery.madness],
    <Personality>[
      Personality.competitive,
      Personality.challengeSeeker,
      Personality.sturdy,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  suika(
    <Mastery>[Mastery.inorganic, Mastery.heavy, Mastery.weaponry],
    <Personality>[
      Personality.crude,
      Personality.freeSpirited,
      Personality.thorough,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  wriggle(
    <Mastery>[Mastery.botanical, Mastery.protective, Mastery.elemental],
    <Personality>[
      Personality.harmonyWithNature,
      Personality.clumsy,
      Personality.laborer,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  mystia(
    <Mastery>[Mastery.bestial, Mastery.vigor, Mastery.weaponry],
    <Personality>[
      Personality.laidback,
      Personality.cheerful,
      Personality.passionate,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  eirin(
    <Mastery>[Mastery.mythical, Mastery.divine, Mastery.weaponry],
    <Personality>[
      Personality.intellectual,
      Personality.brainy,
      Personality.coolHeaded,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  byakuren(
    <Mastery>[Mastery.arcane, Mastery.mythical, Mastery.vigor],
    <Personality>[
      Personality.altruistic,
      Personality.goodPerson,
      Personality.speedy,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  iku(
    <Mastery>[Mastery.garment, Mastery.protective, Mastery.elemental],
    <Personality>[
      Personality.supportive,
      Personality.harmonyWithNature,
      Personality.easygoing,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  momiji(
    <Mastery>[Mastery.protective, Mastery.weaponry, Mastery.bestial],
    <Personality>[Personality.loyal, Personality.earnest, Personality.diligent],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  tenshi(
    <Mastery>[Mastery.protective, Mastery.botanical, Mastery.heavy],
    <Personality>[Personality.crude, Personality.grandiose, Personality.sturdy],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  yuyuko(
    <Mastery>[Mastery.garment, Mastery.heavy, Mastery.divine],
    <Personality>[
      Personality.freeSpirited,
      Personality.prankster,
      Personality.alluring,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  mokou(
    <Mastery>[Mastery.elemental, Mastery.vigor, Mastery.mythical],
    <Personality>[
      Personality.solitary,
      Personality.challengeSeeker,
      Personality.actuallyNice,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  kokoro(
    <Mastery>[Mastery.inorganic, Mastery.weaponry, Mastery.madness],
    <Personality>[
      Personality.laidback,
      Personality.solitary,
      Personality.clumsy,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  satori(
    <Mastery>[Mastery.garment, Mastery.madness, Mastery.botanical],
    <Personality>[
      Personality.coolHeaded,
      Personality.loner,
      Personality.sensitive,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  utsuho(
    <Mastery>[Mastery.elemental, Mastery.bestial, Mastery.vigor],
    <Personality>[
      Personality.airheaded,
      Personality.cheerful,
      Personality.nonconformist,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  kaguya(
    <Mastery>[Mastery.elemental, Mastery.mythical, Mastery.cultural],
    <Personality>[
      Personality.thorough,
      Personality.nihilist,
      Personality.finisher,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  flandre(
    <Mastery>[Mastery.madness, Mastery.heavy, Mastery.arcane],
    <Personality>[
      Personality.secretlyCrazy,
      Personality.loner,
      Personality.competitive,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  sagume(
    <Mastery>[Mastery.protective, Mastery.mythical, Mastery.divine],
    <Personality>[
      Personality.soltiary,
      Personality.creative,
      Personality.mysterious,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  ),
  miko(
    <Mastery>[Mastery.mythical, Mastery.weaponry, Mastery.inorganic],
    <Personality>[
      Personality.prodigy,
      Personality.grandiose,
      Personality.nonconformist,
    ],
    <LevelGate, Map<int, UniqueSkill>>{
      LevelGate.first: <int, UniqueSkill>{},
      LevelGate.second: <int, UniqueSkill>{},
      LevelGate.third: <int, UniqueSkill>{},
      LevelGate.fourth: <int, UniqueSkill>{},
      LevelGate.fifth: <int, UniqueSkill>{},
      LevelGate.sixth: <int, UniqueSkill>{},
      LevelGate.seventh: <int, UniqueSkill>{},
      LevelGate.eighth: <int, UniqueSkill>{},
    },
  );

  /// The filename to use when reading character portraits
  String get filename => (index + 1).toString().padLeft(3, '0');

  /// The unique skills in this character's unique skill tree
  final Map<LevelGate, Map<int, UniqueSkill>> uniqueSkills;

  /// A flattened version of [uniqueSkills]
  Iterable<UniqueSkill> get flattenedUniqueSkills => uniqueSkills.values.expand(
    (Map<int, UniqueSkill> skillMap) => skillMap.values,
  );

  /// A flattened version of [uniqueSkills], but capped for [level]
  Iterable<UniqueSkill> flattenedUniqueSkillsForLevel(int level) {
    return uniqueSkills.entries.where(
      (MapEntry<LevelGate, Map<int, UniqueSkill>> entry) =>
          entry.key.level <= level,
    ).map(
      (MapEntry<LevelGate, Map<int, UniqueSkill>> entry) => entry.value,
    ).expand(
      (Map<int, UniqueSkill> skillMap) => skillMap.values,
    );
  }

  /// Returns the level gate associated with a given [skill]
  LevelGate? levelGateForSkill(UniqueSkill skill) =>
      uniqueSkills.keys.firstWhereOrNull(
    (LevelGate level) => uniqueSkills[level]!.values.contains(skill),
  );

  /// A map for additional requirements to be applied alongside the skill's
  /// requirements. Usually used by generic skills that occupy different
  /// positions in different characters's trees
  final Map<UniqueSkill, List<Skill>> additionalSkillRequirements;

  /// The masteries this character has in the training skill tree
  final List<Mastery> masteries;

  /// The personalities this character has in the training skill tree
  final List<Personality> personalities;

  /// The character's base stats
  final BaseStats baseStats;

  const Character(
    this.masteries,
    this.personalities,
    this.uniqueSkills, {
    this.additionalSkillRequirements = const <UniqueSkill, List<Skill>>{},
    this.baseStats = const BaseStats.zero(),
  });
}
