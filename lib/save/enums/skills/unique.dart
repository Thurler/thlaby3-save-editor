import 'package:thlaby3_save_editor/save/enums/skills/focus_reaction.dart';
import 'package:thlaby3_save_editor/save/enums/skills/skill.dart';
import 'package:thlaby3_save_editor/save/enums/skills/skill_augment.dart';
import 'package:thlaby3_save_editor/save/enums/skills/synergy.dart';
import 'package:thlaby3_save_editor/save/enums/spells/alice.dart';
import 'package:thlaby3_save_editor/save/enums/spells/maribel.dart';
import 'package:thlaby3_save_editor/save/enums/spells/meiling.dart';
import 'package:thlaby3_save_editor/save/enums/spells/reimu.dart';
import 'package:thlaby3_save_editor/save/enums/spells/renko.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell_augment.dart';

// TODO(me): Determine how the following interactions resolve so they are
// properly mapped with their behavior
//
// - (Generic) Do damage-enhancing effects apply to healing as well?
// - (Generic) Do the element-based protections stack for multiple elements?
//             E.g. Does FIR and CLD protection both proc for a FIR+CLD attack
// - (Generic) Do the race-based damage amplifiers stack for multiple races?
//             E.g. Does Youkai and Other bonus both proc for a dual race enemy
// - (Renko) Does Eager Support roll the cleanses separately?
// - (Renko) Do the element damage enhancements stack with themselves?
// - (Renko) Do the direct/magic enhancements stack with each other?
// - (Maribel) Do non-hazy spells get 100% absorption when focused?
//
// DONE: These have been answered already
// - (Generic) Does Quick Charge proc instead of Quick Charge+ if the user only
//             has 2 TP? YES
// - (Renko) Is Assault Beacon Turn Conversion max capped at 48% buff, 24+48=72%
//           or 24+8+48=80%? 80%

/// A mixin to unify all character unique skills, be they spells, passives or
/// augments
mixin UniqueSkill implements Skill {
  static const List<UniqueSkill> values = <UniqueSkill>[
    ...UncategorizedUniqueSkill.values,
    ...PassiveSkill.values,
    ...SkillAugmentSkill.values,
    ...SpellSkill.values,
    ...SpellAugmentSkill.values,
    ...BaseSynergySkill.values,
    ...SyngerySkillAugment.values,
    ...SyngerySkillAugmentChain.values,
    // Generic unique skills
    focusedRecitation,
    quickCharge,
    quickCharge2,
    // Reimu unique skills
    armoredYinYangOrb,
    armoredYinYangOrbBoost,
    youkaiBuster,
    youkaiBusterShield,
    reimuPrivileges,
    reimuPrivilegesShare,
    finalPrayer,
    finalPrayerRange,
    trueFinalPrayer,
    // Renko unique skills
    readingStars,
    knowledgeStrangeStrings,
    knowledgeStrangeStringsShield,
    maryShield,
    abilityReadStars,
    abilityReadMoon,
    firCldDamage,
    wndNtrDamage,
    mysSpiDamage,
    drkPhyDamage,
    directDamage,
    magicDamage,
    ailmentBoost,
    buffDebuffBoost,
    // Maribel unique skills
    relativePsychology,
    boundaryManipulation,
    boundaryAnchoring,
    abilitySeeBarriers,
    relativePsychologySecrets,
    renkosEyes,
    // Meiling unique skills
    combo,
    focusedGuard,
    initialQigongGain,
    gatekeepersDuty,
    painToQigong,
    qigongToStats,
    parSlay,
    qigongFromParFoes,
    jiQigongResultsTraining,
    jiQigongMuscleSolstice,
    // Alice unique skills
    inorganicExpert,
    inorganicExpertDamageTaken,
    mercilessPursuit,
    dollGuard,
    mAliceCannonAlice,
    dollCrusader,
  ];

  static const UniqueSkill dummy = _DummySkill();

  @override
  List<UniqueSkill> get requirements;

  List<UniqueSkill> get allRequirements {
    List<UniqueSkill> result = requirements.toList();
    for (UniqueSkill requirement in requirements) {
      result.addAll(requirement.allRequirements);
    }
    return result;
  }
}

class _DummySkill with UniqueSkill {
  const _DummySkill();

  @override
  String get prettyName => '';

  @override
  int get cost => 0;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];
}

/// Enumeration of passive skills that don't have effects that are relevant to
/// the other classes
enum PassiveSkill with UniqueSkill {
  // Generic passives
  inexhaustibleEnergy('Inexhaustible Energy', 2),
  inexhaustibleEnergy2(
    'Inexhaustible Energy+',
    2,
    requirements: <UniqueSkill>[inexhaustibleEnergy],
  ),
  // Reimu passives
  hakureiProtection("Hakurei's Divine Protection", 3),
  hakureiProtection2(
    "Hakurei's Divine Protection: Effect ↑",
    2,
    requirements: <UniqueSkill>[hakureiProtection],
  ),
  hakureiProtection3(
    "Hakurei's Divine Protection: Effect ↑+",
    2,
    requirements: <UniqueSkill>[hakureiProtection2],
  ),
  hakureiProtectionRange(
    "Hakurei's Divine Protection: Range ↑",
    2,
    requirements: <UniqueSkill>[hakureiProtection3],
  ),
  turnCounterPreservation(
    'Turn Counter Preservation',
    5,
    requirements: <UniqueSkill>[hakureiProtectionRange],
  ),
  turnCounterPreservation2(
    'Turn Counter Preservation+',
    5,
    requirements: <UniqueSkill>[turnCounterPreservation, reimuPrivilegesShare],
  ),
  // Renko passives
  beaconSpecialist('Beacon Specialist', 3),
  adeptBeaconSpecialist(
    'Adept Beacon Specialist',
    3,
    requirements: <UniqueSkill>[swiftBeacon, beaconSpecialist, targetBeacon],
  ),
  learningListExpansion1('Learning Expansion #1', 4),
  firstAidEmergencySmoke(
    'First Aid: Emergency Smoke Treatment',
    3,
    requirements: <UniqueSkill>[firstAidTraining],
  ),
  learningListExpansion2(
    'Learning Expansion #2',
    5,
    requirements: <UniqueSkill>[learningListExpansion1],
  ),
  learningListExpansion3(
    'Learning Expansion #3',
    6,
    requirements: <UniqueSkill>[PassiveSkill.learningListExpansion2],
  ),
  learningCooldown(
    'Learning Cooldown ↓',
    5,
    requirements: <UniqueSkill>[ailmentBoost, mysSpiDamage2],
  ),
  learningMpCost(
    'Learning MP Cost ↓',
    5,
    requirements: <UniqueSkill>[wndNtrDamage2, buffDebuffBoost],
  ),
  // Maribel passives
  abilityFiddleBarriers(
    'Ability to Fiddle With Barriers',
    3,
    requirements: <UniqueSkill>[abilitySeeBarriers],
  ),
  hazyBuffAbsorption(
    'Hazy Buff Absorption',
    5,
    requirements: <UniqueSkill>[
      hazyBarrierAttackSpi,
      boundaryAnchoring,
      overflowingAnomalousPower,
    ],
  ),
  boundaryFantasyReality(
    'Boundary Between Fantasy and Reality',
    5,
    requirements: <UniqueSkill>[
      abilityUnderstandBoundaries,
      relativePsychologyMastery,
    ],
  ),
  maryMagician(
    'Mary the Magician',
    6,
    requirements: <UniqueSkill>[
      disorderlyBarrierExpansion,
      hazyMoonBarrier,
      PassiveSkill.hazyBuffAbsorption,
    ],
  ),
  allEncompassingGuardPierce(
    'All-Encompassing Guard Pierce',
    3,
    requirements: <UniqueSkill>[
      abilityUnbridledGuardPierce2,
      focusedRecitation,
      quickCharge2,
    ],
  ),
  parRemovalDown(
    'PAR Removal Chance ↓',
    2,
    requirements: <UniqueSkill>[parSlay],
  ),
  masterfulQigongEnvelopment(
    'Masterful Qigong Envelopment',
    5,
    requirements: <UniqueSkill>[qigongEnvelopment2, qigongFromParFoes],
  ),
  parRemovalDown2(
    'PAR Removal Chance ↓+',
    2,
    requirements: <UniqueSkill>[PassiveSkill.parRemovalDown],
  ),
  jiQigong2(
    'Ji Qigong: Duration ↑',
    2,
    requirements: <UniqueSkill>[PassiveSkill.masterfulQigongEnvelopment],
  ),
  manipulatePuppetShanghaiOption(
    'Manipulate Puppet: Shanghai Dolls Option',
    3,
    requirements: <UniqueSkill>[manipulatePuppet2],
  ),
  manipulatePuppetDuration(
    'Manipulate Puppet: Duration ↑',
    3,
    requirements: <UniqueSkill>[manipulatePuppet2],
  ),
  efficientPuppeteering(
    'Efficient Puppeteering',
    3,
    requirements: <UniqueSkill>[quickCharge, mAliceCannonAlice],
  ),
  manipulatePuppetHouraiOption(
    'Manipulate Puppet: Hanged Hourai Dolls Option',
    3,
    requirements: <UniqueSkill>[PassiveSkill.manipulatePuppetShanghaiOption],
  ),
  suicideSquad(
    'Suicide Squad',
    4,
    requirements: <UniqueSkill>[tripwire, artfulSacrifice, hangedHouraiDolls],
  ),
  manipulatePuppetMpCut(
    'Manipulate Puppet: MP Cut',
    3,
    requirements: <UniqueSkill>[PassiveSkill.manipulatePuppetShanghaiOption],
  ),
  manipulatePuppetDuration2(
    'Manipulate Puppet: Duration ↑+',
    3,
    requirements: <UniqueSkill>[PassiveSkill.manipulatePuppetDuration],
  ),
  skill('Skill', 3);

  @override
  final String prettyName;

  @override
  final int cost;

  @override
  final List<UniqueSkill> requirements;

  const PassiveSkill(
    this.prettyName,
    this.cost, {
    this.requirements = const <UniqueSkill>[],
  });
}

enum UncategorizedUniqueSkill with UniqueSkill {
  // Generic skills
  tryTryAgain('Try, Try Again!', 4),
  bondsBakaQuartet('Bonds of the Baka Quartet', 3),
  imFineOnMyOwn("I'm Fine On My Own!", 3),
  bondsBakaQuartet2(
    'Bonds of the Baka Quartet+',
    2,
    requirements: <UniqueSkill>[bondsBakaQuartet],
  ),
  imFineOnMyOwn2(
    "I'm Fine On My Own!+",
    2,
    requirements: <UniqueSkill>[imFineOnMyOwn],
  ),
  bondsBakaQuartet3(
    'Bonds of the Baka Quartet++',
    2,
    requirements: <UniqueSkill>[bondsBakaQuartet2],
  ),
  imFineOnMyOwn3(
    "I'm Fine On My Own!++",
    2,
    requirements: <UniqueSkill>[imFineOnMyOwn2],
  ),
  justHitHarder('Just Hit Harder', 4),
  bondsPalaceEarthSpirits('Bonds of the Palace of the Earth Spirits', 3),
  bondsPalaceEarthSpirits2(
    'Bonds of the Palace of the Earth Spirits+',
    2,
    requirements: <UniqueSkill>[bondsPalaceEarthSpirits],
  ),
  beatdown('Beatdown', 3),
  surpriseAttack('Surprise Attack', 3),
  accelerate('Accelerate', 4),
  extraAttack('Extra Attack', 3),
  instantAttack('Instant Attack', 3),
  intimidation('Intimidation', 3),
  justJumpThemHarder('Just Jump Them Harder', 3),
  accelerate2('Accelerate+', 3, requirements: <UniqueSkill>[accelerate]),
  instantAttack2(
    'Instant Attack+',
    4,
    requirements: <UniqueSkill>[instantAttack],
  ),
  intimidationKnowHow(
    'Intimidation Know-How',
    2,
    requirements: <UniqueSkill>[intimidation],
  ),
  accelerate3('Accelerate++', 3, requirements: <UniqueSkill>[accelerate2]),
  extraAttack2('Extra Attack+', 4, requirements: <UniqueSkill>[extraAttack]),
  bondsMoriyaShrine('Bonds of the Moriya Shrine', 3),
  bondsMoriyaShrine2(
    'Bonds of the Moriya Shrine+',
    2,
    requirements: <UniqueSkill>[bondsMoriyaShrine],
  ),
  bondsMoriyaShrine3(
    'Bonds of the Moriya Shrine++',
    2,
    requirements: <UniqueSkill>[bondsMoriyaShrine2],
  ),
  grandPresence('Grand Presence', 3),
  grandPresence2(
    'Grand Presence+',
    3,
    requirements: <UniqueSkill>[grandPresence],
  ),
  grandPresence3(
    'Grand Presence++',
    4,
    requirements: <UniqueSkill>[grandPresence2],
  ),
  adversity('Adversity', 3),
  adversity2('Adversity+', 2, requirements: <UniqueSkill>[adversity]),
  masterAndServantOfHakugyokurou('Master and Servant of Hakugyokurou', 3),
  managerOfGhosts('Manager of Ghosts', 3),
  masterAndServantOfHakugyokurou2(
    'Master and Servant of Hakugyokurou+',
    2,
    requirements: <UniqueSkill>[masterAndServantOfHakugyokurou],
  ),
  managerOfGhosts2(
    'Manager of Ghosts+',
    2,
    requirements: <UniqueSkill>[managerOfGhosts],
  ),
  masterAndServantOfHakugyokurou3(
    'Master and Servant of Hakugyokurou++',
    2,
    requirements: <UniqueSkill>[masterAndServantOfHakugyokurou2],
  ),
  bondsEientei('Bonds of Eientei', 3),
  bondsEientei2(
    'Bonds of Eientei+',
    2,
    requirements: <UniqueSkill>[bondsEientei],
  ),
  peopleOfTheMoon('People of the Moon', 3),
  bondsEientei3(
    'Bonds of Eientei++',
    2,
    requirements: <UniqueSkill>[bondsEientei2],
  ),
  bondsPalaceEarthSpirits3(
    'Bonds of the Palace of the Earth Spirits++',
    2,
    requirements: <UniqueSkill>[bondsPalaceEarthSpirits2],
  ),
  bigFourOfTheMountain('Big Four of the Mountain?', 3),
  bigFourOfTheMountain2(
    'Big Four of the Mountain?+',
    2,
    requirements: <UniqueSkill>[bigFourOfTheMountain],
  ),
  bigFourOfTheMountain3(
    'Big Four of the Mountain?++',
    2,
    requirements: <UniqueSkill>[bigFourOfTheMountain2],
  ),
  hundredYearSolitude('Hundred-Year Solitude', 3),
  hundredYearSolitude2(
    'Hundred-Year Solitude+',
    3,
    requirements: <UniqueSkill>[hundredYearSolitude],
  ),
  noblePeopleOfTheMoon(
    'Noble People of the Moon',
    3,
    requirements: <UniqueSkill>[peopleOfTheMoon],
  ),
  bondsHeaven('Bonds of Heaven', 2),
  bondsHeaven2('Bonds of Heaven+', 2, requirements: <UniqueSkill>[bondsHeaven]),
  eyesWhichPerceiveTruth('Eyes Which Perceive Truth', 4),
  eyesWhichPerceiveTruth2(
    'Eyes Which Perceive Truth+',
    3,
    requirements: <UniqueSkill>[eyesWhichPerceiveTruth],
  ),
  // Alice skills
  tripwireHighWireArt(
    'Tripwire: Highly-Skilled Wire Art',
    3,
    requirements: <UniqueSkill>[tripwireWireArt],
  ),
  littleLegionDamageRange(
    'Little Legion: Damage Range ↑',
    3,
    requirements: <UniqueSkill>[littleLegion],
  ),
  suicideSquadSize(
    'Suicide Squad: Squad Size ↑',
    3,
    requirements: <UniqueSkill>[PassiveSkill.suicideSquad],
  ),
  returnInanimateness(
    'Magic Puppeteering "Return Inanimateness"',
    3,
    requirements: <UniqueSkill>[PassiveSkill.suicideSquad],
  ),
  dollGuard2('Doll Guard+', 3, requirements: <UniqueSkill>[dollCrusader]),
  manipulatePuppetTripwireOption(
    'Manipulate Puppet: Tripwire Option',
    3,
    requirements: <UniqueSkill>[PassiveSkill.manipulatePuppetHouraiOption],
  ),
  ailmentChance(
    'Ailment Chance ↑',
    5,
    requirements: <UniqueSkill>[mercilessPursuit2],
  ),
  littleLegionAtkAffix(
    'Little Legion: ATK ↓ Affix',
    3,
    requirements: <UniqueSkill>[littleLegion],
  ),
  returnInanimatenessBombLobbing(
    'Return Inanimateness: Bomb-Lobbing Witch',
    3,
    requirements: <UniqueSkill>[returnInanimateness],
  ),
  dollCrusader2('Doll Crusader+', 3, requirements: <UniqueSkill>[dollCrusader]),
  guardianMarionette(
    'Knight Sign "Guardian Marionette"',
    3,
    requirements: <UniqueSkill>[dollGuard2, soldierOfCross],
  ),
  // Copies from focus_reaction.dart
  //quickCharge2(
  //  'Quick Charge+',
  //  2,
  //  requirements: <UniqueSkill>[quickCharge],
  //),
  mAliceCannonAlice2(
    'Malice Cannon (Alice)+',
    3,
    requirements: <UniqueSkill>[mAliceCannonAlice],
  ),
  manipulatePuppetOptionChance(
    'Manipulate Puppet: Option Chance ↑',
    3,
    requirements: <UniqueSkill>[PassiveSkill.manipulatePuppetMpCut],
  ),
  dollsWar(
    '''War Puppeteering "Dolls' War"''',
    3,
    requirements: <UniqueSkill>[littleLegionDamageRange, suicideSquadSize],
  ),
  suicideSquadSize2(
    'Suicide Squad: Squad Size ↑+',
    3,
    requirements: <UniqueSkill>[suicideSquadSize],
  ),
  efficientPuppeteering2(
    'Efficient Puppeteering+',
    5,
    requirements: <UniqueSkill>[
      quickCharge2,
      PassiveSkill.efficientPuppeteering,
      mAliceCannonAlice2,
    ],
  ),
  // Nitori skills
  kappaObservations('Observations of a Kappa', 3),
  kappaWaterfall('''Water Sign "Kappa's Illusionary Waterfall"''', 3),
  extendingArm('Kappa "Exteeeending Aaaaarm"', 3),
  basicMaintenance('Basic Maintenance', 3),
  kappaWaterfallDef(
    "Kappa's Illusionary Waterfall: DEF ↓ Affix",
    3,
    requirements: <UniqueSkill>[kappaWaterfall],
  ),
  kappaWaterfallGadgetCooling(
    "Kappa's Illusionary Waterfall: Gadget-Cooling Feature",
    3,
    requirements: <UniqueSkill>[kappaWaterfall],
  ),
  portableUtilityDevice('Portable Utility Device', 3),
  kappaWaterfallHeatPump(
    "Kappa's Illusionary Waterfall: Heat Pump",
    3,
    requirements: <UniqueSkill>[kappaWaterfallDef],
  ),
  abilityManipulateWater('Ability to Manipulate Water', 3),
  thrillingQuenchHandling(
    'Thrilling Quench Handling',
    3,
    requirements: <UniqueSkill>[kappaWaterfallGadgetCooling],
  ),
  piercingExtendingArm(
    'Great Kappa "Piercing Exteeeending Aaaaarm"',
    3,
    requirements: <UniqueSkill>[extendingArm],
  ),
  opticalCamouflage('Optics "Optical Camouflage"', 3),
  exhaustUtilizationSystem(
    'Exhaust Utilization System',
    3,
    requirements: <UniqueSkill>[portableUtilityDevice],
  ),
  properMaintenance(
    'Proper Maintenance',
    3,
    requirements: <UniqueSkill>[basicMaintenance, kappaObservations],
  ),
  kappaObservations2(
    'Observations of a Kappa+',
    3,
    requirements: <UniqueSkill>[kappaObservations],
  ),
  overdrive('Overdrive', 3),
  kappaWaterfallImprovedCooling(
    "Kappa's Illusionary Waterfall: Improved Cooling",
    3,
    requirements: <UniqueSkill>[
      abilityManipulateWater,
      kappaWaterfallGadgetCooling,
    ],
  ),
  accelDrive(
    'Accel Drive',
    3,
    requirements: <UniqueSkill>[thrillingQuenchHandling],
  ),
  dividingEdge(
    'River Sign "Dividing Edge"',
    3,
    requirements: <UniqueSkill>[opticalCamouflage],
  ),
  exhaustIncinerator('Explosive Flames "Exhaust Incinerator"', 3),
  portableUtilityDevice2(
    'Portable Utility Device: Effect ↑',
    3,
    requirements: <UniqueSkill>[portableUtilityDevice],
  ),
  exhaustDefensiveSystem(
    'Exhaust Defensive System',
    3,
    requirements: <UniqueSkill>[exhaustUtilizationSystem],
  ),
  exhaustPropulsionSystem(
    'Exhaust Propulsion System',
    3,
    requirements: <UniqueSkill>[exhaustUtilizationSystem],
  ),
  kappaWaterfallAcidicRecycling(
    "Kappa's Illusionary Waterfall: Acidic Wastewater Recycling",
    3,
    requirements: <UniqueSkill>[kappaWaterfallHeatPump],
  ),
  abilityManipulateWater2(
    'Ability to Manipulate Water+',
    3,
    requirements: <UniqueSkill>[abilityManipulateWater],
  ),
  superHighHeatQuenchHandling(
    'Super High-Heat Quench Handling',
    3,
    requirements: <UniqueSkill>[thrillingQuenchHandling],
  ),
  superScope3D(
    'Super Scope 3D',
    3,
    requirements: <UniqueSkill>[piercingExtendingArm, dividingEdge],
  ),
  opticalCamouflageBoostGain(
    'Optical Camouflage: Boost Gain',
    3,
    requirements: <UniqueSkill>[opticalCamouflage],
  ),
  autoCooling('Auto-Cooling', 3),
  portableUtilityDeviceScale(
    'Portable Utility Device: Scale Improvements',
    3,
    requirements: <UniqueSkill>[portableUtilityDevice2],
  ),
  efficientExhaustUtilizationSystem(
    'Efficient Exhaust Utilization System',
    3,
    requirements: <UniqueSkill>[exhaustUtilizationSystem],
  ),
  adeptMaintenance(
    'Adept Maintenance',
    3,
    requirements: <UniqueSkill>[properMaintenance],
  ),
  kappaObservationsShieldConversion(
    'Observations of a Kappa: Shield Conversion',
    3,
    requirements: <UniqueSkill>[kappaObservations2],
  ),
  megadrive(
    'Megadrive',
    4,
    requirements: <UniqueSkill>[overdrive, abilityManipulateWater2],
  ),
  kappaWaterfallImprovedCooling2(
    "Kappa's Illusionary Waterfall: Improved Cooling+",
    3,
    requirements: <UniqueSkill>[
      abilityManipulateWater2,
      kappaWaterfallImprovedCooling,
    ],
  ),
  superScope3DImprovedControl(
    'Super Scope 3D: Improved Firing Control',
    3,
    requirements: <UniqueSkill>[superScope3D],
  ),
  highOpticalCamouflage(
    'Optics "High-Optical Camouflage"',
    3,
    requirements: <UniqueSkill>[opticalCamouflageBoostGain],
  ),
  exhaustIncineratorRowModification(
    'Exhaust Incinerator: Row Modification',
    3,
    requirements: <UniqueSkill>[exhaustIncinerator],
  ),
  portableUtilityDevicePortability(
    'Portable Utility Device: Portability Improvements',
    3,
    requirements: <UniqueSkill>[portableUtilityDeviceScale],
  ),
  efficientExhaustDefensiveSystem(
    'Efficient Exhaust Defensive System',
    3,
    requirements: <UniqueSkill>[exhaustDefensiveSystem],
  ),
  efficientExhaustPropulsionSystem(
    'Efficient Exhaust Propulsion System',
    3,
    requirements: <UniqueSkill>[exhaustPropulsionSystem],
  ),
  hiAccelDrive(
    'Hi-Accel Drive',
    3,
    requirements: <UniqueSkill>[superHighHeatQuenchHandling, accelDrive],
  ),
  improvedAutoCooling(
    'Improved Auto-Cooling',
    3,
    requirements: <UniqueSkill>[
      exhaustIncineratorRowModification,
      autoCooling,
      portableUtilityDevicePortability,
    ],
  ),
  lastOne(
    'Last One',
    3,
    requirements: <UniqueSkill>[
      efficientExhaustDefensiveSystem,
      efficientExhaustUtilizationSystem,
      efficientExhaustPropulsionSystem,
    ],
  ),
  gigadrive(
    'Gigadrive',
    5,
    requirements: <UniqueSkill>[kappaObservationsShieldConversion, megadrive],
  ),
  superScope3DImprovedControl2(
    'Super Scope 3D: Improved Firing Control+',
    3,
    requirements: <UniqueSkill>[superScope3DImprovedControl],
  ),
  superHighHeatIncinerator(
    'Raging Flames "Super High-Heat Incinerator"',
    3,
    requirements: <UniqueSkill>[
      highOpticalCamouflage,
      exhaustIncineratorRowModification,
    ],
  ),
  // Aya skills
  gustFan('Gust Fan', 3),
  tenguWind("Tengu's Wind", 3),
  teachingsGensokyosFastest("Teachings of Gensokyo's Fastest", 3),
  agility('Agility', 3),
  abilityManipulateWind('Ability to Manipulate Wind', 3),
  windGodGirl('Gust "Wind God Girl"', 3),
  guidepostDivineGrandsonsAdvent(
    '''Tornado "Guidepost for the Divine Grandson's Advent"''',
    3,
    requirements: <UniqueSkill>[tenguWind],
  ),
  tenguWind2(
    "Tengu's Wind: Effect ↑",
    3,
    requirements: <UniqueSkill>[tenguWind],
  ),
  sarutahikosGuidance(
    '''Squall "Sarutahiko's Guidance"''',
    3,
    requirements: <UniqueSkill>[tenguWind],
  ),
  extraStep('Extra Step', 3),
  evasiveAction('Evasive Action', 3),
  abilityManipulateWind2(
    'Ability to Manipulate Wind+',
    3,
    requirements: <UniqueSkill>[abilityManipulateWind],
  ),
  galeFan('Gale Fan', 3, requirements: <UniqueSkill>[gustFan]),
  windGodGirlSpd(
    'Wind God Girl: SPD ↑ Augment',
    3,
    requirements: <UniqueSkill>[windGodGirl],
  ),
  windGodGirlEva(
    'Wind God Girl: EVA ↑ Augment',
    3,
    requirements: <UniqueSkill>[windGodGirl],
  ),
  dashingGrace('Dashing Grace', 3, requirements: <UniqueSkill>[tenguWind]),
  teachingsGensokyosFastest2(
    "Teachings of Gensokyo's Fastest+",
    3,
    requirements: <UniqueSkill>[teachingsGensokyosFastest],
  ),
  tenguOfGales(
    'Tengu of Gales',
    3,
    requirements: <UniqueSkill>[galeFan, windGodGirlSpd],
  ),
  peerlessWindGod(
    'Peerless Wind God',
    3,
    requirements: <UniqueSkill>[windGodGirl],
  ),
  guidepostDivineGrandsonsAdvent2(
    "Guidepost for the Divine Grandson's Advent: Effect ↑",
    3,
    requirements: <UniqueSkill>[guidepostDivineGrandsonsAdvent],
  ),
  sarutahikosTwinklingEyes(
    "Sarutahiko's Guidance: Sarutahiko's Twinkling Eyes",
    3,
    requirements: <UniqueSkill>[dashingGrace, sarutahikosGuidance],
  ),
  extraStep2('Extra Step+', 3, requirements: <UniqueSkill>[extraStep]),
  evasiveAction2(
    'Evasive Action+',
    3,
    requirements: <UniqueSkill>[evasiveAction],
  ),
  abilityManipulateWindBoost(
    'Ability to Manipulate Wind: Boost Conversion',
    3,
    requirements: <UniqueSkill>[abilityManipulateWind2],
  ),
  tempestFan(
    'Tempest Fan',
    3,
    requirements: <UniqueSkill>[abilityManipulateWind2, galeFan],
  ),
  peerlessWindGodSpd(
    'Peerless Wind God: SPD ↑ Augment',
    3,
    requirements: <UniqueSkill>[peerlessWindGod],
  ),
  peerlessWindGodEva(
    'Peerless Wind God: EVA ↑ Augment',
    3,
    requirements: <UniqueSkill>[peerlessWindGod],
  ),
  divineGrandsonsAdvent(
    '''Blockade Sign "Divine Grandson's Advent"''',
    3,
    requirements: <UniqueSkill>[guidepostDivineGrandsonsAdvent2, dashingGrace],
  ),
  gracefulEvasion(
    'Graceful Evasion',
    3,
    requirements: <UniqueSkill>[dashingGrace],
  ),
  nanaatasRedNose(
    "Sarutahiko's Guidance: Nanaata's Red Nose",
    3,
    requirements: <UniqueSkill>[sarutahikosTwinklingEyes],
  ),
  teachingsGensokyosFastest3(
    "Teachings of Gensokyo's Fastest++",
    3,
    requirements: <UniqueSkill>[teachingsGensokyosFastest2],
  ),
  agility2('Agility+', 3, requirements: <UniqueSkill>[agility]),
  windGodAvatar(
    'Wind God Avatar',
    3,
    requirements: <UniqueSkill>[peerlessWindGod],
  ),
  dashingGrace2('Dashing Grace+', 3, requirements: <UniqueSkill>[dashingGrace]),
  gracefulWingwork(
    'Graceful Wingwork',
    3,
    requirements: <UniqueSkill>[gracefulEvasion],
  ),
  extraStep3('Extra Step++', 3, requirements: <UniqueSkill>[extraStep2]),
  evasiveAction3(
    'Evasive Action++',
    3,
    requirements: <UniqueSkill>[evasiveAction2],
  ),
  tenguOfTempests(
    'Tengu of Tempests',
    3,
    requirements: <UniqueSkill>[abilityManipulateWindBoost, tempestFan],
  ),
  flutteringYoukaiFan(
    'Fluttering Youkai Fan',
    3,
    requirements: <UniqueSkill>[abilityManipulateWindBoost, tempestFan],
  ),
  clothedInWindstorms(
    'Clothed in Windstorms',
    3,
    requirements: <UniqueSkill>[windGodAvatar],
  ),
  crossroadsOfHeaven(
    'Crossroad Sign "Crossroads of Heaven"',
    3,
    requirements: <UniqueSkill>[windGodAvatar, divineGrandsonsAdvent],
  ),
  shiningAdventPath(
    "Divine Grandson's Advent: Shining Advent Path",
    3,
    requirements: <UniqueSkill>[divineGrandsonsAdvent],
  ),
  gracefulEvasion2(
    'Graceful Evasion+',
    3,
    requirements: <UniqueSkill>[gracefulEvasion],
  ),
  guidingOnesBack(
    "Sarutahiko's Guidance: Guiding One's Back",
    3,
    requirements: <UniqueSkill>[nanaatasRedNose],
  ),
  teachingsGensokyosFastest4(
    "Teachings of Gensokyo's Fastest+++",
    3,
    requirements: <UniqueSkill>[teachingsGensokyosFastest3],
  ),
  crossroadsOfHeavenEyesOfHeaven(
    'Crossroads of Heaven: Eyes of Heaven',
    3,
    requirements: <UniqueSkill>[flutteringYoukaiFan, crossroadsOfHeaven],
  ),
  crossroadsOfHeavenSoaringEightBoatJump(
    'Crossroads of Heaven: Soaring Eight-Boat Jump',
    3,
    requirements: <UniqueSkill>[crossroadsOfHeaven, shiningAdventPath],
  ),
  takingFantasyByStorm(
    'Taking Fantasy by Storm',
    3,
    requirements: <UniqueSkill>[dashingGrace2],
  ),
  gracefulWingwork2(
    'Graceful Wingwork+',
    3,
    requirements: <UniqueSkill>[gracefulWingwork],
  ),
  // Patchouli skills
  philosopherStone("Philosopher's Stone", 3),
  agniShine('Fire Sign "Agni Shine"', 3),
  gingerGust('Metal Earth Sign "Ginger Gust"', 3),
  metalFatigue('Metal Sign "Metal Fatigue"', 3),
  philosopherStoneInitiative(
    "Philosopher's Stone - Initiative Type",
    3,
    requirements: <UniqueSkill>[philosopherStone],
  ),
  philosopherStoneSustained(
    "Philosopher's Stone - Sustained Type",
    3,
    requirements: <UniqueSkill>[philosopherStone],
  ),
  fundamentalMagicImprovements(
    'Fundamental Magic Improvements',
    3,
    requirements: <UniqueSkill>[philosopherStone],
  ),
  agniShine2('Agni Shine: POW ↑', 3, requirements: <UniqueSkill>[agniShine]),
  princessUndine('Water Sign "Princess Undine"', 3),
  gingerGust2('Ginger Gust: POW ↑', 3, requirements: <UniqueSkill>[gingerGust]),
  satelliteHimawari('Moon Wood Sign "Satellite Himawari"', 3),
  metalFatigue2(
    'Metal Fatigue: POW ↑',
    3,
    requirements: <UniqueSkill>[metalFatigue],
  ),
  philosopherStoneProtective(
    "Philosopher's Stone - Protective Type",
    3,
    requirements: <UniqueSkill>[
      philosopherStoneInitiative,
      philosopherStoneSustained,
    ],
  ),
  philosopherStoneHighLevel(
    "Philosopher's Stone - High-Level Elements",
    3,
    requirements: <UniqueSkill>[philosopherStone],
  ),
  agniShineAtk(
    'Agni Shine: ATK ↑ Augment',
    3,
    requirements: <UniqueSkill>[agniShine2],
  ),
  phlogisticRain(
    'Water Fire Sign "Phlogistic Rain"',
    3,
    requirements: <UniqueSkill>[agniShine2],
  ),
  princessUndine2(
    'Princess Undine: POW ↑',
    3,
    requirements: <UniqueSkill>[princessUndine],
  ),
  gingerGustSpd(
    'Ginger Gust: SPD ↑ Augment',
    3,
    requirements: <UniqueSkill>[gingerGust2],
  ),
  sylphyHorn(
    'Wood Sign "Sylphy Horn"',
    3,
    requirements: <UniqueSkill>[gingerGust],
  ),
  satelliteHimawari2(
    'Satellite Himawari: POW ↑',
    3,
    requirements: <UniqueSkill>[satelliteHimawari],
  ),
  metalFatigueDef(
    'Metal Fatigue: DEF ↑ Augment',
    3,
    requirements: <UniqueSkill>[metalFatigue2],
  ),
  silverDragon(
    'Metal Sign "Silver Dragon"',
    3,
    requirements: <UniqueSkill>[metalFatigue],
  ),
  initiativeTypeImproved(
    'Initiative Type - Improved Quantity',
    3,
    requirements: <UniqueSkill>[philosopherStoneInitiative],
  ),
  sustainedTypeImproved(
    'Sustained Type - Improved Quantity',
    3,
    requirements: <UniqueSkill>[philosopherStoneSustained],
  ),
  phlogisticRain2(
    'Phlogistic Rain: POW ↑',
    3,
    requirements: <UniqueSkill>[agniShine2, phlogisticRain],
  ),
  princessUndineMag(
    'Princess Undine: MAG ↑ Augment',
    3,
    requirements: <UniqueSkill>[princessUndine2],
  ),
  mercuryPoison(
    'Metal Water Sign "Mercury Poison"',
    3,
    requirements: <UniqueSkill>[princessUndine],
  ),
  sylphyHorn2(
    'Sylphy Horn: POW ↑',
    3,
    requirements: <UniqueSkill>[gingerGust2, sylphyHorn],
  ),
  satelliteHimawariMnd(
    'Satellite Himawari: MND ↑ Augment',
    3,
    requirements: <UniqueSkill>[satelliteHimawari2],
  ),
  forestBlaze(
    'Wood Fire Sign "Forest Blaze"',
    3,
    requirements: <UniqueSkill>[satelliteHimawari],
  ),
  silverDragon2(
    'Silver Dragon: POW ↑',
    3,
    requirements: <UniqueSkill>[metalFatigue2, silverDragon],
  ),
  philosopherStoneImprovedProtection(
    'Protective Type - Improved Protection',
    3,
    requirements: <UniqueSkill>[philosopherStoneProtective],
  ),
  royalFlare(
    'Sun Sign "Royal Flare"',
    3,
    requirements: <UniqueSkill>[philosopherStoneHighLevel],
  ),
  silentSelene(
    'Moon Sign "Silent Selene"',
    3,
    requirements: <UniqueSkill>[philosopherStoneHighLevel],
  ),
  mercuryPoison2(
    'Mercury Poison: POW ↑',
    3,
    requirements: <UniqueSkill>[princessUndine2, mercuryPoison],
  ),
  forestBlaze2(
    'Forest Blaze: POW ↑',
    3,
    requirements: <UniqueSkill>[satelliteHimawari2, forestBlaze],
  ),
  protectiveTypeLatest(
    'Protective Type - Latest Revision',
    3,
    requirements: <UniqueSkill>[
      initiativeTypeImproved,
      philosopherStoneImprovedProtection,
    ],
  ),
  protectiveTypeRecovery(
    'Protective Type - Recovery Response',
    3,
    requirements: <UniqueSkill>[
      philosopherStoneImprovedProtection,
      sustainedTypeImproved,
    ],
  ),
  sunSignRemnantPower(
    'Sun Sign - Remnant Power',
    3,
    requirements: <UniqueSkill>[royalFlare],
  ),
  moonSignRemnantPower(
    'Moon Sign - Remnant Power',
    3,
    requirements: <UniqueSkill>[silentSelene],
  ),
  multiElementCasting(
    'Multi-Element Casting Efficiency',
    3,
    requirements: <UniqueSkill>[phlogisticRain2, mercuryPoison2],
  ),
  compoundMagicImprovements(
    'Compound Magic Improvements',
    3,
    requirements: <UniqueSkill>[mercuryPoison2, sylphyHorn2],
  ),
  multiElementPrinciples(
    'Multi-Element Principles',
    3,
    requirements: <UniqueSkill>[sylphyHorn2, forestBlaze2],
  ),
  fiveSeasons(
    'Five Seasons',
    3,
    requirements: <UniqueSkill>[silverDragon2, forestBlaze2],
  ),
  philosopherStoneSacrificial(
    "Philosopher's Stone - Sacrificial Type",
    5,
    requirements: <UniqueSkill>[philosopherStoneImprovedProtection],
  ),
  royalDiamondRing(
    'Sun Moon Sign "Royal Diamond Ring"',
    3,
    requirements: <UniqueSkill>[sunSignRemnantPower, moonSignRemnantPower],
  ),
  fiveSeasonsBuffing(
    'Five Seasons: Buffing Season',
    3,
    requirements: <UniqueSkill>[fiveSeasons],
  ),
  fiveSeasonsDebuffing(
    'Five Seasons: Debuffing Season',
    3,
    requirements: <UniqueSkill>[fiveSeasons],
  ),
  sunMoonPersistentBuffing(
    'Sun & Moon Sign - Persistent Buffing Magic',
    3,
    requirements: <UniqueSkill>[royalDiamondRing],
  ),
  sunMoonEfficientMagic(
    'Sun & Moon Sign - Efficient Magic',
    3,
    requirements: <UniqueSkill>[royalDiamondRing],
  ),
  moonFireWaterWoodMetal(
    'Moon/Fire/Water/Wood/Metal Improvements',
    3,
    requirements: <UniqueSkill>[
      multiElementCasting,
      compoundMagicImprovements,
      mercuryPoison2,
    ],
  ),
  fiveSeasonsWeekday(
    'Five Seasons: Weekday Magic Season',
    3,
    requirements: <UniqueSkill>[fiveSeasons],
  ),
  // Cirno skills
  frostKing('Ice King "Frost King"', 3),
  icicleFall('Ice Sign "Icicle Fall"', 3),
  icicleFallSpdDownAffix(
    'Icicle Fall: SPD ↓ Affix',
    3,
    requirements: <UniqueSkill>[icicleFall],
  ),
  tomboyishGirlIce('Tomboyish Girl of Ice', 3),
  diamondBlizzard(
    'Snow Sign "Diamond Blizzard"',
    3,
    requirements: <UniqueSkill>[icicleFall],
  ),
  abilityManipulateCold('Ability to Manipulate Cold', 3),
  autoFrostKing('Auto Frost King', 3, requirements: <UniqueSkill>[frostKing]),
  icicleFall2(
    'Icicle Fall: POW ↑',
    2,
    requirements: <UniqueSkill>[icicleFall, tomboyishGirlIce],
  ),
  petalScatteringBlizzardGale(
    'Petal-Scattering Blizzard Gale',
    5,
    requirements: <UniqueSkill>[diamondBlizzard, tryTryAgain],
  ),
  icicleFallSpdDownBoost(
    'Icicle Fall: SPD ↓ Boost',
    3,
    requirements: <UniqueSkill>[icicleFallSpdDownAffix],
  ),
  superTomboyishGirlIce(
    'Super Tomboyish Girl of Ice',
    2,
    requirements: <UniqueSkill>[tomboyishGirlIce],
  ),
  diamondBlizzardPar(
    'Diamond Blizzard: PAR Chance ↑',
    3,
    requirements: <UniqueSkill>[diamondBlizzard],
  ),
  tryTryAgain2(
    'Try, Try Again! ...Again!',
    3,
    requirements: <UniqueSkill>[tryTryAgain],
  ),
  perfectFreeze(
    'Freeze Sign "Perfect Freeze"',
    4,
    requirements: <UniqueSkill>[abilityManipulateCold],
  ),
  abilityManipulateCold2(
    'Ability to Manipulate Cold+',
    2,
    requirements: <UniqueSkill>[abilityManipulateCold],
  ),
  freezeAtmosphere(
    'Freeze Sign "Freeze Atmosphere"',
    3,
    requirements: <UniqueSkill>[abilityManipulateCold],
  ),
  frostKingUnendingMonarchy(
    'Frost King: Unending Monarchy',
    3,
    requirements: <UniqueSkill>[autoFrostKing],
  ),
  frostColumns(
    'Frost Sign "Frost Columns"',
    3,
    requirements: <UniqueSkill>[autoFrostKing],
  ),
  absoluteZeroFairy(
    'Absolute Zero Fairy',
    2,
    requirements: <UniqueSkill>[icicleFall2, superTomboyishGirlIce],
  ),
  swordFreezer(
    'Ice Sign "Sword Freezer"',
    4,
    requirements: <UniqueSkill>[superTomboyishGirlIce, diamondBlizzardPar],
  ),
  redHotIcySpirit(
    'Red-Hot Icy Spirit',
    4,
    requirements: <UniqueSkill>[petalScatteringBlizzardGale],
  ),
  abilityManipulateColdBoost(
    'Ability to Manipulate Cold: Boost Conversion',
    2,
    requirements: <UniqueSkill>[abilityManipulateCold2],
  ),
  icicleFallSpdDownBoost2(
    'Icicle Fall: SPD ↓ Boost+',
    3,
    requirements: <UniqueSkill>[icicleFallSpdDownBoost],
  ),
  iceFairyFreezingSkills(
    "Ice Fairy's Freezing Skills",
    4,
    requirements: <UniqueSkill>[absoluteZeroFairy],
  ),
  swordFreezerGuardPierce(
    'Sword Freezer: Guard Pierce',
    2,
    requirements: <UniqueSkill>[swordFreezer],
  ),
  stubbornTilTheEnd(
    "Stubborn 'Til the End",
    6,
    requirements: <UniqueSkill>[
      tryTryAgain2,
      PassiveSkill.inexhaustibleEnergy2,
    ],
  ),
  perfectFreeze2(
    'Perfect Freeze: POW ↑',
    2,
    requirements: <UniqueSkill>[perfectFreeze],
  ),
  frostColumnsUnmeltingIcicles(
    'Frost Columns: Unmelting Icicles',
    3,
    requirements: <UniqueSkill>[
      frostKingUnendingMonarchy,
      frostColumns,
      icicleFallSpdDownBoost2,
    ],
  ),
  iceFairyAcrobaticSkills(
    "Ice Fairy's Acrobatic Skills",
    3,
    requirements: <UniqueSkill>[absoluteZeroFairy],
  ),
  swordFreezerParSpdDownSlay(
    'Sword Freezer: PAR+SPD ↓ Slay',
    3,
    requirements: <UniqueSkill>[swordFreezerGuardPierce],
  ),
  persistentSpirit(
    'Persistent Spirit',
    3,
    requirements: <UniqueSkill>[redHotIcySpirit],
  ),
  perfectFreezeSpdDownChanceUp(
    'Perfect Freeze: SPD ↓ Chance ↑',
    3,
    requirements: <UniqueSkill>[perfectFreeze2],
  ),
  perfectFreezeSpdDownSlay(
    'Perfect Freeze: SPD ↓ Slay',
    2,
    requirements: <UniqueSkill>[perfectFreeze2],
  ),
  proofOfTheStrongest(
    'Proof of the Strongest',
    5,
    requirements: <UniqueSkill>[icicleFallSpdDownBoost2],
  ),
  absoluteZeroQueen(
    'Absolute Zero Queen',
    3,
    requirements: <UniqueSkill>[
      iceFairyAcrobaticSkills,
      iceFairyFreezingSkills,
    ],
  ),
  swordFreezerBlizzardBladedance(
    'Sword Freezer: Blizzard Bladedance',
    5,
    requirements: <UniqueSkill>[swordFreezerParSpdDownSlay],
  ),
  perfectFreezeAbsoluteStillness(
    'Perfect Freeze: Absolute Stillness',
    3,
    requirements: <UniqueSkill>[persistentSpirit, perfectFreezeSpdDownChanceUp],
  ),
  perfectFreezeSpdDownSlay2(
    'Perfect Freeze: SPD ↓ Slay+',
    2,
    requirements: <UniqueSkill>[perfectFreezeSpdDownSlay],
  ),
  // Keine skills
  jewelsDivineProtection("Jewel's Divine Protection", 3),
  oldHistory('''Old History "Untrodden Land's History"''', 3),
  immovable('Immovable', 3),
  historiansPointer("Historian's Pointer", 3),
  swordsDivineProtection(
    "Sword's Divine Protection",
    3,
    requirements: <UniqueSkill>[jewelsDivineProtection],
  ),
  jewelsDivineProtectionDuration(
    "Jewel's Divine Protection: Self-Use Duration ↑",
    3,
    requirements: <UniqueSkill>[jewelsDivineProtection],
  ),
  nextHistory('Next History "New History of Fantasy"', 3),
  organizedFormation(
    'Organized Formation',
    2,
    requirements: <UniqueSkill>[immovable],
  ),
  swordsDivineProtectionDuration(
    "Sword's Divine Protection: Self-Use Duration ↑",
    2,
    requirements: <UniqueSkill>[swordsDivineProtection],
  ),
  countrySignJewel(
    'Country Sign "Three Sacred Treasures - Jewel"',
    4,
    requirements: <UniqueSkill>[jewelsDivineProtection],
  ),
  untroddenLandsHistoryDefMnd(
    "Untrodden Land's History: DEF/MND ↑ Augment",
    2,
    requirements: <UniqueSkill>[oldHistory],
  ),
  wereHakutakuForewarning('Were-Hakutaku Forewarning', 3),
  newHistoryOfFantasyAtkMag(
    'New History of Fantasy: ATK/MAG ↑ Augment',
    2,
    requirements: <UniqueSkill>[nextHistory],
  ),
  immovable2('Immovable+', 2, requirements: <UniqueSkill>[immovable]),
  flawlessLeadership(
    'Flawless Leadership',
    4,
    requirements: <UniqueSkill>[organizedFormation],
  ),
  historiansPointer2(
    "Historian's Pointer+",
    4,
    requirements: <UniqueSkill>[historiansPointer],
  ),
  swordsDivineAutoProtection(
    "Sword's Divine Auto-Protection",
    3,
    requirements: <UniqueSkill>[swordsDivineProtectionDuration],
  ),
  countrySignSword(
    'Country Sign "Three Sacred Treasures - Sword"',
    4,
    requirements: <UniqueSkill>[swordsDivineProtection],
  ),
  jewelsDivineAutoProtection(
    "Jewel's Divine Auto-Protection",
    3,
    requirements: <UniqueSkill>[jewelsDivineProtectionDuration],
  ),
  untroddenLandsHistorySelfRecovery(
    "Untrodden Land's History: Self-Recovery",
    3,
    requirements: <UniqueSkill>[
      untroddenLandsHistoryDefMnd,
      wereHakutakuForewarning,
    ],
  ),
  organizedFormation2(
    'Organized Formation+',
    2,
    requirements: <UniqueSkill>[organizedFormation],
  ),
  alongsideMokou('Alongside Mokou', 3),
  historyAccumulationSword(
    'History Accumulation - Sword',
    4,
    requirements: <UniqueSkill>[countrySignSword],
  ),
  mirrorsDivineProtection(
    "Mirror's Divine Protection",
    3,
    requirements: <UniqueSkill>[countrySignSword, countrySignJewel],
  ),
  historyAccumulationJewel(
    'History Accumulation - Jewel',
    4,
    requirements: <UniqueSkill>[countrySignJewel],
  ),
  untroddenLandsHistory2(
    "Untrodden Land's History: POW ↑",
    2,
    requirements: <UniqueSkill>[untroddenLandsHistorySelfRecovery],
  ),
  wereHakutakuTransformation(
    'Were-Hakutaku Transformation',
    3,
    requirements: <UniqueSkill>[wereHakutakuForewarning],
  ),
  newHistoryOfFantasyFrontlineRecovery(
    'New History of Fantasy: Frontline Recovery',
    3,
    requirements: <UniqueSkill>[
      wereHakutakuForewarning,
      newHistoryOfFantasyAtkMag,
    ],
  ),
  unrestrainableUrge(
    'Unrestrainable Urge',
    3,
    requirements: <UniqueSkill>[wereHakutakuForewarning, immovable2],
  ),
  flawlessLeadership2(
    'Flawless Leadership+',
    5,
    requirements: <UniqueSkill>[organizedFormation2, flawlessLeadership],
  ),
  historiansPointer3(
    "Historian's Pointer++",
    5,
    requirements: <UniqueSkill>[historiansPointer2],
  ),
  swordsDivineAutoProtection2(
    "Sword's Divine Auto-Protection+",
    2,
    requirements: <UniqueSkill>[swordsDivineAutoProtection],
  ),
  countrySignMirror(
    'Country Sign "Three Sacred Treasures - Mirror"',
    4,
    requirements: <UniqueSkill>[
      historyAccumulationSword,
      mirrorsDivineProtection,
      historyAccumulationJewel,
    ],
  ),
  jewelsDivineAutoProtection2(
    "Jewel's Divine Auto-Protection+",
    2,
    requirements: <UniqueSkill>[jewelsDivineAutoProtection],
  ),
  legendOfGensokyo(
    'Nil History "Legend of Gensokyo"',
    4,
    requirements: <UniqueSkill>[
      untroddenLandsHistorySelfRecovery,
      wereHakutakuTransformation,
    ],
  ),
  newHistoryOfFantasy2(
    'New History of Fantasy: Damage Multiplier ↑',
    2,
    requirements: <UniqueSkill>[newHistoryOfFantasyFrontlineRecovery],
  ),
  perfectFormation(
    'Perfect Formation',
    4,
    requirements: <UniqueSkill>[organizedFormation2],
  ),
  alongsideMokou2(
    'Alongside Mokou+',
    2,
    requirements: <UniqueSkill>[alongsideMokou],
  ),
  grandHistorySword(
    'Grand History - Sword',
    3,
    requirements: <UniqueSkill>[historyAccumulationSword],
  ),
  grandHistoryJewel(
    'Grand History - Jewel',
    3,
    requirements: <UniqueSkill>[historyAccumulationJewel],
  ),
  mitoNoMitsukuni(
    'Hollyhock Sign "Mito no Mitsukuni"',
    4,
    requirements: <UniqueSkill>[
      wereHakutakuTransformation,
      newHistoryOfFantasyFrontlineRecovery,
    ],
  ),
  historiansPointer4(
    "Historian's Pointer+++",
    6,
    requirements: <UniqueSkill>[historiansPointer3],
  ),
  swordsSharedDivineAutoProtection(
    "Sword's Shared Divine Auto-Protection",
    5,
    requirements: <UniqueSkill>[swordsDivineAutoProtection2],
  ),
  historyEatingHalfBeast(
    'History-Eating Half-Beast',
    4,
    requirements: <UniqueSkill>[
      grandHistorySword,
      countrySignMirror,
      grandHistoryJewel,
    ],
  ),
  jewelsSharedDivineAutoProtection(
    "Jewel's Shared Divine Auto-Protection",
    5,
    requirements: <UniqueSkill>[jewelsDivineAutoProtection2],
  ),
  amaterasu(
    'Light Sign "Amaterasu"',
    5,
    requirements: <UniqueSkill>[legendOfGensokyo, mitoNoMitsukuni],
  ),
  // Doremy skills
  rulerOfDreams('Ruler of Dreams', 3),
  deepNavyRunawayDream(
    'Dream Sign "Deep Navy Runaway Dream"',
    3,
    requirements: <UniqueSkill>[rulerOfDreams],
  ),
  scarletNightmare(
    'Dream Sign "Scarlet Nightmare"',
    3,
    requirements: <UniqueSkill>[rulerOfDreams],
  ),
  rulerOfTheDreamWorld('Manager of the Dream World', 3),
  dreamCatcher(
    'Dream Sign "Dream Catcher"',
    3,
    requirements: <UniqueSkill>[deepNavyRunawayDream],
  ),
  dreamBalloonFlight(
    'Dream Balloon Flight',
    3,
    requirements: <UniqueSkill>[rulerOfDreams],
  ),
  frighteningDebilitatingDream(
    'Frightening Debilitating Dream',
    3,
    requirements: <UniqueSkill>[rulerOfDreams],
  ),
  astonishingDumbfoundingDream(
    'Astonishing Dumbfounding Dream',
    3,
    requirements: <UniqueSkill>[rulerOfDreams],
  ),
  indigoAnxietyDream(
    'Dream Sign "Indigo Anxiety Dream"',
    3,
    requirements: <UniqueSkill>[scarletNightmare],
  ),
  nightmareCatcher(
    'Dream Sign "Nightmare Catcher"',
    3,
    requirements: <UniqueSkill>[scarletNightmare],
  ),
  wryPotency('WRY Potency ↑', 3, requirements: <UniqueSkill>[dreamCatcher]),
  dreamCatcher2(
    'Dream Catcher: Effect ↑',
    3,
    requirements: <UniqueSkill>[dreamCatcher],
  ),
  pitchBlackCosmicDream(
    'Dream Sign "Pitch-Black Cosmic Dream"',
    3,
    requirements: <UniqueSkill>[deepNavyRunawayDream],
  ),
  deepNavyRunawayDreamDreamSoulGain(
    'Deep Navy Runaway Dream: Dream Soul Gain',
    3,
    requirements: <UniqueSkill>[deepNavyRunawayDream],
  ),
  dreamSoulsUponEvasion(
    'Dream Souls Upon Evasion',
    3,
    requirements: <UniqueSkill>[
      dreamBalloonFlight,
      frighteningDebilitatingDream,
    ],
  ),
  dreamSoulsToDamageTaken(
    'Dream Souls to Damage Taken',
    3,
    requirements: <UniqueSkill>[
      frighteningDebilitatingDream,
      astonishingDumbfoundingDream,
    ],
  ),
  scarletNightmareEffect(
    'Scarlet Nightmare: Special Effect ↑',
    3,
    requirements: <UniqueSkill>[scarletNightmare],
  ),
  indigoAnxietyDreamEffect(
    'Indigo Anxiety Dream: Special Effect ↑',
    3,
    requirements: <UniqueSkill>[indigoAnxietyDream],
  ),
  nightmareCatcherEffect(
    'Nightmare Catcher: Effect ↑',
    3,
    requirements: <UniqueSkill>[nightmareCatcher],
  ),
  wryChance('WRY Chance ↑', 3, requirements: <UniqueSkill>[nightmareCatcher]),
  rulerOfTheDreamWorld2(
    'Manager of the Dream World+',
    3,
    requirements: <UniqueSkill>[rulerOfTheDreamWorld],
  ),
  dreamCatcherDamageDealtAbsorption(
    'Dream Catcher: Damage Dealt ↑ Absorption',
    3,
    requirements: <UniqueSkill>[dreamCatcher],
  ),
  pitchBlackCosmicDreamElements(
    'Pitch-Black Cosmic Dream: Dream Souls to Elements',
    3,
    requirements: <UniqueSkill>[pitchBlackCosmicDream],
  ),
  dreamBalloonFlight2(
    'Dream Balloon Flight+',
    3,
    requirements: <UniqueSkill>[dreamBalloonFlight],
  ),
  frighteningDebilitatingDream2(
    'Frightening Debilitating Dream+',
    3,
    requirements: <UniqueSkill>[frighteningDebilitatingDream],
  ),
  astonishingDumbfoundingDream2(
    'Astonishing Dumbfounding Dream+',
    3,
    requirements: <UniqueSkill>[astonishingDumbfoundingDream],
  ),
  ultramarineLunaticDream(
    'Moon Sign "Ultramarine Lunatic Dream"',
    3,
    requirements: <UniqueSkill>[indigoAnxietyDream],
  ),
  nightmareCatcherBuffs(
    'Nightmare Catcher: Damage Taken ↓ Absorption',
    3,
    requirements: <UniqueSkill>[nightmareCatcher],
  ),
  wryPotencyRange(
    'WRY Potency ↑: Range Expansion',
    3,
    requirements: <UniqueSkill>[wryPotency],
  ),
  dreamCatcher3(
    'Dream Catcher: Effect ↑+',
    3,
    requirements: <UniqueSkill>[dreamCatcher2],
  ),
  pitchBlackCosmicDream2(
    'Pitch-Black Cosmic Dream: Dream Souls to POW',
    3,
    requirements: <UniqueSkill>[pitchBlackCosmicDream],
  ),
  deepNavyRunawayDreamWry(
    'Deep Navy Runaway Dream: Forced WRY Affix',
    3,
    requirements: <UniqueSkill>[deepNavyRunawayDreamDreamSoulGain],
  ),
  buffsUponEvasion(
    'Buffs Upon Evasion',
    3,
    requirements: <UniqueSkill>[dreamSoulsUponEvasion],
  ),
  dreamSoulsToDamageDealt(
    'Dream Souls to Damage Dealt',
    3,
    requirements: <UniqueSkill>[dreamSoulsToDamageTaken],
  ),
  scarletNightmareEffect2(
    'Scarlet Nightmare: Special Effect ↑+',
    3,
    requirements: <UniqueSkill>[scarletNightmareEffect],
  ),
  indigoAnxietyDreamEffect2(
    'Indigo Anxiety Dream: Special Effect ↑+',
    3,
    requirements: <UniqueSkill>[indigoAnxietyDreamEffect],
  ),
  nightmareCatcherEffect2(
    'Nightmare Catcher: Effect ↑+',
    3,
    requirements: <UniqueSkill>[nightmareCatcherEffect],
  ),
  wryChance2('WRY Chance ↑+', 3, requirements: <UniqueSkill>[wryChance]),
  rulerOfTheDreamWorldShield(
    'Manager of the Dream World: Shield Conversion',
    3,
    requirements: <UniqueSkill>[rulerOfTheDreamWorld2],
  ),
  dreamCatcherSharing(
    'Dream Catcher: Damage Dealt ↑ Sharing',
    3,
    requirements: <UniqueSkill>[dreamCatcherDamageDealtAbsorption],
  ),
  dreamExpress(
    'Super-Express "Dream Express"',
    3,
    requirements: <UniqueSkill>[pitchBlackCosmicDreamElements],
  ),
  doremyPopping(
    'Doremy Popping',
    3,
    requirements: <UniqueSkill>[dreamBalloonFlight2],
  ),
  ultramarineLunaticDreamEffect(
    'Ultramarine Lunatic Dream: Special Effect ↑',
    3,
    requirements: <UniqueSkill>[ultramarineLunaticDream],
  ),
  nightmareCatcherSharing(
    'Nightmare Catcher: Damage Taken ↓ Sharing',
    3,
    requirements: <UniqueSkill>[nightmareCatcherBuffs],
  ),
  dreamExpressRainbow(
    'Dream Express: Rainbow Fright',
    3,
    requirements: <UniqueSkill>[dreamExpress],
  ),
  deepNavyRunawayDreamWry2(
    'Deep Navy Runaway Dream: Forced WRY Affix+',
    3,
    requirements: <UniqueSkill>[deepNavyRunawayDreamWry],
  ),
  mpUponEvasion(
    'MP Upon Evasion',
    3,
    requirements: <UniqueSkill>[buffsUponEvasion],
  ),
  ultramarineLunaticDreamEffect2(
    'Ultramarine Lunatic Dream: Special Effect ↑+',
    3,
    requirements: <UniqueSkill>[
      astonishingDumbfoundingDream2,
      scarletNightmareEffect2,
      ultramarineLunaticDreamEffect,
    ],
  ),
  // Yukari skills
  meshOfLightAndDarkness('Barrier "Mesh of Light and Darkness"', 3),
  hyperactiveFlyingObject(
    'Aerial Bait "Hyperactive High Speed Flying Object"',
    3,
  ),
  meshOfLightAndDarkness2(
    'Mesh of Light and Darkness: Effect Potency ↑',
    3,
    requirements: <UniqueSkill>[meshOfLightAndDarkness],
  ),
  meshOfLightAndDarknessTurnBuff(
    'Mesh of Light and Darkness: Designated Turn Buff',
    3,
    requirements: <UniqueSkill>[meshOfLightAndDarkness],
  ),
  hyperactiveFlyingObjectTurnBuff(
    'Hyperactive High Speed Flying Object: Designated Turn Buff',
    3,
    requirements: <UniqueSkill>[hyperactiveFlyingObject],
  ),
  hyperactiveFlyingObjectFlierSlay(
    'Hyperactive High Speed Flying Object: Flier Slay',
    3,
    requirements: <UniqueSkill>[hyperactiveFlyingObject],
  ),
  boundaryOfWaveAndParticle('Boundary of Wave and Particle', 3),
  boundaryOfMeleeAndDanmaku(
    'Boundary of Melee and Danmaku',
    3,
    requirements: <UniqueSkill>[meshOfLightAndDarkness2],
  ),
  meshOfLightAndDarknessParSpdDownSlay(
    'Mesh of Light and Darkness: PAR+SPD ↓ Slay',
    3,
    requirements: <UniqueSkill>[meshOfLightAndDarkness],
  ),
  hyperactiveFlyingObjectRow(
    'Hyperactive High Speed Flying Object: Row Attack',
    3,
    requirements: <UniqueSkill>[hyperactiveFlyingObject],
  ),
  boundaryOfRecoveryAndInjury(
    'Boundary of Recovery and Injury',
    3,
    requirements: <UniqueSkill>[hyperactiveFlyingObjectFlierSlay],
  ),
  boundaryOfFormAndEmptiness('Boundary of Form and Emptiness', 3),
  meshOfLightAndDarknessInfliction(
    'Mesh of Light and Darkness: Infliction Chance ↑',
    3,
    requirements: <UniqueSkill>[
      meshOfLightAndDarkness2,
      meshOfLightAndDarknessParSpdDownSlay,
    ],
  ),
  quadrupleImperishableNightBarrier(
    'Boundary "Quadruple Imperishable Night Barrier"',
    3,
    requirements: <UniqueSkill>[meshOfLightAndDarknessTurnBuff],
  ),
  yakumoRan(
    'Shikigami "Yakumo Ran+"',
    3,
    requirements: <UniqueSkill>[hyperactiveFlyingObjectTurnBuff],
  ),
  hyperactiveFlyingObjectGuardPierce(
    'Hyperactive High Speed Flying Object: Guard Pierce',
    3,
    requirements: <UniqueSkill>[
      hyperactiveFlyingObjectRow,
      hyperactiveFlyingObjectFlierSlay,
    ],
  ),
  boundaryOfWaveAndParticle2(
    'Boundary of Wave and Particle+',
    3,
    requirements: <UniqueSkill>[boundaryOfWaveAndParticle],
  ),
  boundaryOfMeleeAndDanmakuShare(
    'Boundary of Melee and Danmaku: 1/4 Party Share',
    3,
    requirements: <UniqueSkill>[
      boundaryOfWaveAndParticle,
      boundaryOfMeleeAndDanmaku,
    ],
  ),
  boundaryOfMeleeAndDanmaku2(
    'Boundary of Melee and Danmaku: Effect ↑',
    5,
    requirements: <UniqueSkill>[boundaryOfMeleeAndDanmaku],
  ),
  quadrupleImperishableNightBarrier2(
    'Quadruple Imperishable Night Barrier: Effect ↑',
    3,
    requirements: <UniqueSkill>[quadrupleImperishableNightBarrier],
  ),
  yakumoYukarisSpiritingAway(
    '''Evil Spirits "Yakumo Yukari's Spiriting Away"''',
    3,
    requirements: <UniqueSkill>[quadrupleImperishableNightBarrier, yakumoRan],
  ),
  yakumoRanChensStrength(
    "Yakumo Ran+: Chen's Strength",
    3,
    requirements: <UniqueSkill>[yakumoRan],
  ),
  boundaryOfRecoveryAndInjury2(
    'Boundary of Recovery and Injury: Effect ↑',
    3,
    requirements: <UniqueSkill>[boundaryOfRecoveryAndInjury],
  ),
  boundaryOfRecoveryAndInjuryShare(
    'Boundary of Recovery and Injury: 1/4 Party Share',
    2,
    requirements: <UniqueSkill>[
      boundaryOfRecoveryAndInjury,
      boundaryOfFormAndEmptiness,
    ],
  ),
  boundaryOfFormAndEmptiness2(
    'Boundary of Form and Emptiness+',
    3,
    requirements: <UniqueSkill>[boundaryOfFormAndEmptiness],
  ),
  boundaryOfMeleeAndDanmakuShare2(
    'Boundary of Melee and Danmaku: 1/3 Party Share',
    2,
    requirements: <UniqueSkill>[boundaryOfMeleeAndDanmakuShare],
  ),
  danmakuBarrier(
    '''Yukari's Arcanum "Danmaku Barrier"''',
    3,
    requirements: <UniqueSkill>[
      boundaryOfMeleeAndDanmakuShare,
      boundaryOfMeleeAndDanmaku2,
    ],
  ),
  quadrupleImperishableNightBarrierOddTurn(
    'Quadruple Imperishable Night Barrier: Odd Turn Stats ↑',
    3,
    requirements: <UniqueSkill>[quadrupleImperishableNightBarrier2],
  ),
  quadrupleImperishableNightBarrierEvenTurn(
    'Quadruple Imperishable Night Barrier: Even Turn Damage Taken ↓',
    3,
    requirements: <UniqueSkill>[quadrupleImperishableNightBarrier2],
  ),
  yakumoYukarisSpiritingAwayDelay(
    "Yakumo Yukari's Spiriting Away: Delay ↓",
    2,
    requirements: <UniqueSkill>[yakumoYukarisSpiritingAway],
  ),
  yakumoRanRansStrength(
    "Yakumo Ran+: Ran's Strength",
    3,
    requirements: <UniqueSkill>[yakumoRanChensStrength],
  ),
  objectiveBarrier(
    'Barrier "Objective Barrier"',
    3,
    requirements: <UniqueSkill>[
      boundaryOfRecoveryAndInjury2,
      boundaryOfRecoveryAndInjuryShare,
    ],
  ),
  boundaryOfRecoveryAndInjuryShare2(
    'Boundary of Recovery and Injury: 1/3 Party Share',
    2,
    requirements: <UniqueSkill>[boundaryOfRecoveryAndInjuryShare],
  ),
  boundaryOfWaveAndParticle3(
    'Boundary of Wave and Particle++',
    3,
    requirements: <UniqueSkill>[boundaryOfWaveAndParticle2],
  ),
  boundaryOfMeleeAndDanmakuShare3(
    'Boundary of Melee and Danmaku: 1/2 Party Share',
    2,
    requirements: <UniqueSkill>[
      boundaryOfWaveAndParticle2,
      boundaryOfMeleeAndDanmakuShare2,
    ],
  ),
  danmakuBarrier2nTurnModulo(
    'Danmaku Barrier: 2n Turn Modulo',
    4,
    requirements: <UniqueSkill>[danmakuBarrier],
  ),
  quadrupleImperishableNightBarrierOddTurn2(
    'Quadruple Imperishable Night Barrier: Odd Turn Stats ↑+',
    3,
    requirements: <UniqueSkill>[quadrupleImperishableNightBarrierOddTurn],
  ),
  yakumoYukarisSpiritingAwayTurnsToMpCostDown(
    "Yakumo Yukari's Spiriting Away: Turns to MP Cost ↓",
    3,
    requirements: <UniqueSkill>[yakumoYukarisSpiritingAway],
  ),
  yakumoYukarisSpiritingAwayDelay2(
    "Yakumo Yukari's Spiriting Away: Delay ↓+",
    2,
    requirements: <UniqueSkill>[yakumoYukarisSpiritingAwayDelay],
  ),
  yakumoRanYakumoHouseholdsBigBrawl(
    "Yakumo Ran+: Yakumo Household's Big Brawl",
    5,
    requirements: <UniqueSkill>[yakumoRanRansStrength],
  ),
  objectiveBarrier2nTurnModulo(
    'Objective Barrier: 2n Turn Modulo',
    4,
    requirements: <UniqueSkill>[objectiveBarrier],
  ),
  boundaryOfRecoveryAndInjuryShare3(
    'Boundary of Recovery and Injury: 1/2 Party Share',
    2,
    requirements: <UniqueSkill>[
      boundaryOfRecoveryAndInjuryShare2,
      boundaryOfFormAndEmptiness2,
    ],
  ),
  boundaryOfFormAndEmptiness3(
    'Boundary of Form and Emptiness++',
    3,
    requirements: <UniqueSkill>[boundaryOfFormAndEmptiness2],
  ),
  danmakuBarrierMpCostDown(
    'Danmaku Barrier: MP Cost ↓',
    3,
    requirements: <UniqueSkill>[danmakuBarrier],
  ),
  quadrupleImperishableNightBarrierEvenTurn2(
    'Quadruple Imperishable Night Barrier: Even Turn Damage Taken ↓+',
    3,
    requirements: <UniqueSkill>[quadrupleImperishableNightBarrierEvenTurn],
  ),
  yakumoYukarisSpiritingAwaySelfSpiritingAway(
    "Yakumo Yukari's Spiriting Away: Self-Spiriting Away",
    2,
    requirements: <UniqueSkill>[yakumoYukarisSpiritingAwayDelay2],
  ),
  objectiveBarrierMpCostDown(
    'Objective Barrier: MP Cost ↓',
    3,
    requirements: <UniqueSkill>[objectiveBarrier],
  ),
  // Marisa skills
  magicMissile(
    'Magic Missile',
    3,
    requirements: <UniqueSkill>[magicAccumulation],
  ),
  magicAccumulation('Mana Accumulation', 3),
  moody('Moody', 2),
  magicDrainingMissile(
    'Magic-Draining Missile',
    4,
    requirements: <UniqueSkill>[magicMissile],
  ),
  magicMissileManaBurst(
    'Magic Missile: Mana Burst',
    3,
    requirements: <UniqueSkill>[magicMissile],
  ),
  earthlightRay(
    'Light Sign "Earthlight Ray"',
    3,
    requirements: <UniqueSkill>[magicMissile],
  ),
  manaAmplification(
    'Mana Amplification',
    2,
    requirements: <UniqueSkill>[magicAccumulation],
  ),
  manaVessel(
    'Mana Vessel',
    3,
    requirements: <UniqueSkill>[magicAccumulation, moody],
  ),
  magicMissileTrackingLight(
    'Magic Missile: Magic Tracking Light',
    3,
    requirements: <UniqueSkill>[magicMissileManaBurst],
  ),
  manaFountain(
    'Mana Fountain',
    3,
    requirements: <UniqueSkill>[magicAccumulation],
  ),
  magicTraining(
    'Magic Training',
    3,
    requirements: <UniqueSkill>[magicAccumulation],
  ),
  concentration(
    'Concentration',
    3,
    requirements: <UniqueSkill>[moody, PassiveSkill.inexhaustibleEnergy],
  ),
  mAliceCannonMarisa('Malice Cannon (Marisa)', 3),
  earthlightRayFollowUpFlash(
    'Earthlight Ray: Follow-Up Flash',
    3,
    requirements: <UniqueSkill>[earthlightRay],
  ),
  asteroidBelt(
    'Magic Space "Asteroid Belt"',
    3,
    requirements: <UniqueSkill>[earthlightRay],
  ),
  manaRepository('Mana Repository', 3, requirements: <UniqueSkill>[manaVessel]),
  shootTheMoon(
    'Light Blast "Shoot the Moon"',
    4,
    requirements: <UniqueSkill>[earthlightRayFollowUpFlash],
  ),
  asteroidBeltCrushing(
    'Asteroid Belt: Crushing Asteroid',
    3,
    requirements: <UniqueSkill>[asteroidBelt],
  ),
  masterSpark(
    'Love Sign "Master Spark"',
    5,
    requirements: <UniqueSkill>[manaFountain],
  ),
  manaSpring('Mana Spring', 3, requirements: <UniqueSkill>[manaFountain]),
  moody2('Moody+', 3, requirements: <UniqueSkill>[moody]),
  hakkeroBooster(
    'Hakkero Booster',
    3,
    requirements: <UniqueSkill>[PassiveSkill.inexhaustibleEnergy],
  ),
  earthlightRayFollowUpFantasia(
    'Earthlight Ray: Follow-Up Fantasia',
    3,
    requirements: <UniqueSkill>[shootTheMoon],
  ),
  meteonicShower(
    'Star Sign "Meteonic Shower"',
    4,
    requirements: <UniqueSkill>[asteroidBelt],
  ),
  asteroidBeltNightmare(
    'Star Sign "Asteroid Belt Nightmare"',
    4,
    requirements: <UniqueSkill>[asteroidBelt],
  ),
  masterSparkForcedHakkeroCooling(
    'Master Spark: Forced Hakkero Cooling Mechanism',
    2,
    requirements: <UniqueSkill>[masterSpark],
  ),
  justHitHarder2(
    'Just Hit Harder+',
    5,
    requirements: <UniqueSkill>[justHitHarder],
  ),
  manaAmplification2(
    'Mana Amplification+',
    2,
    requirements: <UniqueSkill>[manaAmplification],
  ),
  greatMagiciansDream(
    '''Nightmare "Great Magician's Dream"''',
    3,
    requirements: <UniqueSkill>[manaRepository],
  ),
  concentrationDeeperFocus(
    'Concentration: Deeper Focus',
    3,
    requirements: <UniqueSkill>[
      concentration,
      PassiveSkill.inexhaustibleEnergy2,
    ],
  ),
  dragonMeteor(
    'Star Sign "Dragon Meteor"',
    5,
    requirements: <UniqueSkill>[meteonicShower],
  ),
  manaSpring2(
    'Mana Spring+',
    3,
    requirements: <UniqueSkill>[masterSparkForcedHakkeroCooling, manaSpring],
  ),
  magicTraining2(
    'Magic Training+',
    3,
    requirements: <UniqueSkill>[magicTraining],
  ),
  dreamsOfGreatnessSorceress(
    "Great Magician's Dream: Sorceress of Dreams",
    3,
    requirements: <UniqueSkill>[greatMagiciansDream],
  ),
  unbalancedGreatMagician(
    'Unbalanced Great Magician',
    3,
    requirements: <UniqueSkill>[
      greatMagiciansDream,
      moody2,
      concentrationDeeperFocus,
    ],
  ),
  hakkeroBooster2(
    'Hakkero Booster+',
    5,
    requirements: <UniqueSkill>[mAliceCannonMarisa, hakkeroBooster],
  ),
  mAliceCannonMarisa2(
    'Malice Cannon (Marisa)+',
    3,
    requirements: <UniqueSkill>[mAliceCannonMarisa],
  ),
  meteonicShowerShiningStars(
    'Meteonic Shower: Shining Stars',
    3,
    requirements: <UniqueSkill>[dragonMeteor],
  ),
  finalMasterSpark(
    'Magicannon "Final Master Spark"',
    6,
    requirements: <UniqueSkill>[masterSpark],
  ),
  dreamsOfGreatnessUnendingMana(
    "Great Magician's Dream: Unending Mana of Dreams",
    3,
    requirements: <UniqueSkill>[dreamsOfGreatnessSorceress],
  ),
  dreamsOfGreatnessEternalFantasy(
    "Great Magician's Dream: Eternal Fantasy Sanctuary",
    3,
    requirements: <UniqueSkill>[greatMagiciansDream, unbalancedGreatMagician],
  ),
  // Koishi skills
  unmindfulAcrobat('Unmindful Acrobat', 3),
  embersOfLove('Rekindled "Embers of Love"', 3),
  geneticsOfTheUnconscious('Genetics of the Unconscious', 3),
  acrobaticMind(
    'Acrobatic Mind',
    3,
    requirements: <UniqueSkill>[unmindfulAcrobat],
  ),
  selflessLove(
    'Heart Sign "Selfless Love"',
    3,
    requirements: <UniqueSkill>[unmindfulAcrobat],
  ),
  superReflex('Super Reflex', 3, requirements: <UniqueSkill>[unmindfulAcrobat]),
  allAncestorsStandingBesideYourBed(
    'Mental Image "All Ancestors Standing Beside Your Bed"',
    3,
    requirements: <UniqueSkill>[geneticsOfTheUnconscious],
  ),
  unmindfulFollowUp(
    'Unmindful Follow-Up',
    3,
    requirements: <UniqueSkill>[unmindfulAcrobat],
  ),
  selflessLoveRecovery(
    'Selfless Love: Recovery ↑',
    3,
    requirements: <UniqueSkill>[selflessLove],
  ),
  unconsciousAcrobatStar(
    'Unconscious Acrobat Star',
    3,
    requirements: <UniqueSkill>[selflessLove],
  ),
  superReflexTransmission(
    'Super Reflex Transmission',
    3,
    requirements: <UniqueSkill>[superReflex],
  ),
  embersOfLoveAcrobaticBoost(
    'Embers of Love: Acrobatic Boost',
    3,
    requirements: <UniqueSkill>[superReflex, embersOfLove],
  ),
  embersOfLoveGeneticsBoost(
    'Embers of Love: Genetics Boost',
    3,
    requirements: <UniqueSkill>[embersOfLove, geneticsOfTheUnconscious],
  ),
  unconsciousTransmission(
    'Unconscious Transmission',
    3,
    requirements: <UniqueSkill>[geneticsOfTheUnconscious],
  ),
  unconsciousForm(
    'Unconscious Form',
    3,
    requirements: <UniqueSkill>[geneticsOfTheUnconscious],
  ),
  acrobaticMind2(
    'Acrobatic Mind+',
    3,
    requirements: <UniqueSkill>[acrobaticMind],
  ),
  selflessLoveBuffPreservation(
    'Selfless Love: Buff Preservation',
    3,
    requirements: <UniqueSkill>[selflessLoveRecovery],
  ),
  suppressionSuperego(
    'Suppression "Super-Ego"',
    3,
    requirements: <UniqueSkill>[selflessLove],
  ),
  selfAwareAcrobat(
    'Self-Aware Acrobat',
    3,
    requirements: <UniqueSkill>[unconsciousAcrobatStar],
  ),
  superReflex2('Super Reflex+', 3, requirements: <UniqueSkill>[superReflex]),
  allAncestorsGeneticsGain(
    'All Ancestors Standing Beside Your Bed: Genetics Gain',
    3,
    requirements: <UniqueSkill>[allAncestorsStandingBesideYourBed],
  ),
  unconsciousTransmission2(
    'Unconscious Transmission+',
    3,
    requirements: <UniqueSkill>[unconsciousTransmission, unconsciousForm],
  ),
  unmindfulFollowUpBuffCost(
    'Unmindful Follow-Up: Buff Cost ↓',
    3,
    requirements: <UniqueSkill>[unmindfulFollowUp],
  ),
  superEgoRandomElementAugment(
    'Super-Ego: Random Element Augment',
    3,
    requirements: <UniqueSkill>[suppressionSuperego],
  ),
  instinctReleaseOfTheId(
    'Instinct "Release of the Id"',
    3,
    requirements: <UniqueSkill>[suppressionSuperego],
  ),
  unconsciousAcrobatStar2(
    'Unconscious Acrobat Star+',
    3,
    requirements: <UniqueSkill>[selfAwareAcrobat],
  ),
  embersOfLoveAcrobaticBoost2(
    'Embers of Love: Acrobatic Boost+',
    3,
    requirements: <UniqueSkill>[embersOfLoveAcrobaticBoost],
  ),
  embersOfLoveGeneticsBoost2(
    'Embers of Love: Genetics Boost+',
    3,
    requirements: <UniqueSkill>[embersOfLoveGeneticsBoost],
  ),
  allAncestorsGeneticsSlay(
    'All Ancestors Standing Beside Your Bed: Genetics Slay',
    3,
    requirements: <UniqueSkill>[allAncestorsStandingBesideYourBed],
  ),
  perfectSelflessness(
    'Perfect Selflessness',
    3,
    requirements: <UniqueSkill>[unconsciousForm],
  ),
  geneticsOfTheUnconscious2(
    'Genetics of the Unconscious+',
    3,
    requirements: <UniqueSkill>[unconsciousForm],
  ),
  acrobaticMind3(
    'Acrobatic Mind++',
    3,
    requirements: <UniqueSkill>[acrobaticMind2],
  ),
  superEgoRandomElementAugment2(
    'Super-Ego: Random Element Augment+',
    3,
    requirements: <UniqueSkill>[superEgoRandomElementAugment],
  ),
  superReflex3('Super Reflex++', 3, requirements: <UniqueSkill>[superReflex2]),
  bramblyRoseGarden(
    'Brambly Rose Garden',
    3,
    requirements: <UniqueSkill>[
      embersOfLoveAcrobaticBoost2,
      embersOfLoveGeneticsBoost2,
    ],
  ),
  allAncestorsGeneticsGain2(
    'All Ancestors Standing Beside Your Bed: Genetics Gain+',
    3,
    requirements: <UniqueSkill>[allAncestorsGeneticsGain],
  ),
  unconsciousTransmission3(
    'Unconscious Transmission++',
    3,
    requirements: <UniqueSkill>[unconsciousTransmission2, perfectSelflessness],
  ),
  unconsciousDoubleHelix(
    'Unconscious Double Helix',
    3,
    requirements: <UniqueSkill>[geneticsOfTheUnconscious2],
  ),
  unconsciousPassivity(
    'Unconscious Passivity',
    3,
    requirements: <UniqueSkill>[geneticsOfTheUnconscious2],
  ),
  unmindfulFollowUpBuffCost2(
    'Unmindful Follow-Up: Buff Cost ↓+',
    3,
    requirements: <UniqueSkill>[unmindfulFollowUpBuffCost],
  ),
  releaseOfTheIdBody(
    'Release of the Id: Body',
    3,
    requirements: <UniqueSkill>[instinctReleaseOfTheId],
  ),
  releaseOfTheIdMind(
    'Release of the Id: Mind',
    3,
    requirements: <UniqueSkill>[instinctReleaseOfTheId],
  ),
  releaseOfTheIdShackles(
    'Release of the Id: Shackles',
    3,
    requirements: <UniqueSkill>[instinctReleaseOfTheId],
  ),
  allAncestorsGeneticsDuration(
    'All Ancestors Standing Beside Your Bed: Genetics Duration ↑',
    3,
    requirements: <UniqueSkill>[allAncestorsGeneticsSlay],
  ),
  unconsciousPassivity2(
    'Unconscious Passivity+',
    3,
    requirements: <UniqueSkill>[unconsciousPassivity],
  ),
  acrobaticMind4(
    'Acrobatic Mind+++',
    3,
    requirements: <UniqueSkill>[acrobaticMind3],
  ),
  superEgoReleaseOfTheEgo(
    'Super-Ego: Release of the Ego',
    3,
    requirements: <UniqueSkill>[
      superEgoRandomElementAugment2,
      releaseOfTheIdBody,
    ],
  ),
  unconsciousAcrobatStar3(
    'Unconscious Acrobat Star++',
    3,
    requirements: <UniqueSkill>[unconsciousAcrobatStar2, superReflex3],
  ),
  callYouNowAnswerPhone(
    "*I'm Going to Call You Now, So Answer the Phone!*",
    3,
    requirements: <UniqueSkill>[
      allAncestorsGeneticsGain2,
      allAncestorsGeneticsDuration,
    ],
  ),
  dnasFlaw(
    "DNA'S Flaw",
    3,
    requirements: <UniqueSkill>[unconsciousDoubleHelix],
  ),
  // Sumireko skills
  zenerCardShuriken('Paper Sign "Zener Card Shuriken"', 3),
  occultSignPyramids('Occult Sign - Pyramids', 3),
  occultSignNazcaLines('Occult Sign - Nazca Lines', 3),
  occultPower('Occult Power', 3),
  occultSignStonehenge(
    'Occult Sign - Stonehenge',
    3,
    requirements: <UniqueSkill>[occultSignPyramids],
  ),
  surprisingOccult('Surprising Occult', 3),
  saddeningOccult('Saddening Occult', 3),
  occultSignYomotsuHirasaka(
    'Occult Sign - Yomotsu Hirasaka',
    3,
    requirements: <UniqueSkill>[occultSignNazcaLines],
  ),
  retaliatingOccult('Retaliating Occult', 3),
  safeguardingOccult('Safeguarding Occult', 3),
  zenerCardShurikenOccultBoost(
    'Zener Card Shuriken: Occult Boost',
    3,
    requirements: <UniqueSkill>[occultPower, zenerCardShuriken],
  ),
  occulticCards(
    'Occultic Cards',
    3,
    requirements: <UniqueSkill>[zenerCardShuriken],
  ),
  occultDissemination('Occult Dissemination', 3),
  occultSignTowerOfBabel(
    'Occult Sign - Tower of Babel',
    3,
    requirements: <UniqueSkill>[occultSignStonehenge],
  ),
  occultSignJigokudani(
    'Occult Sign - Jigokudani',
    3,
    requirements: <UniqueSkill>[occultSignYomotsuHirasaka],
  ),
  occultSignNazcaLines2(
    'Occult Sign - Nazca Lines: Effect ↑',
    3,
    requirements: <UniqueSkill>[occultSignNazcaLines],
  ),
  lingeringSigns(
    'Lingering Signs',
    3,
    requirements: <UniqueSkill>[occultPower],
  ),
  occultPower2('Occult Power+', 3, requirements: <UniqueSkill>[occultPower]),
  barrierEnclosedZenerCardShuriken(
    'Paper Sign "Barrier-Enclosed Zener Card Shuriken"',
    3,
    requirements: <UniqueSkill>[occulticCards, zenerCardShurikenOccultBoost],
  ),
  occultSignStonehenge2(
    'Occult Sign - Stonehenge: Effect ↑',
    3,
    requirements: <UniqueSkill>[occultSignStonehenge],
  ),
  terrifyingOccult(
    'Terrifying Occult',
    3,
    requirements: <UniqueSkill>[surprisingOccult],
  ),
  depressingOccult(
    'Depressing Occult',
    3,
    requirements: <UniqueSkill>[saddeningOccult],
  ),
  occultSignYomotsuHirasaka2(
    'Occult Sign - Yomotsu Hirasaka: Effect ↑',
    3,
    requirements: <UniqueSkill>[occultSignYomotsuHirasaka],
  ),
  retaliatingOccult2(
    'Retaliating Occult+',
    3,
    requirements: <UniqueSkill>[retaliatingOccult],
  ),
  safeguardingOccult2(
    'Safeguarding Occult+',
    3,
    requirements: <UniqueSkill>[safeguardingOccult],
  ),
  bulletCancel(
    'Bullet Cancel',
    3,
    requirements: <UniqueSkill>[occultPower2, zenerCardShurikenOccultBoost],
  ),
  occulticCards2(
    'Occultic Cards+',
    3,
    requirements: <UniqueSkill>[occulticCards],
  ),
  occultDissemination4nTurnModulo(
    'Occult Dissemination: 4n Turn Modulo',
    3,
    requirements: <UniqueSkill>[occultDissemination],
  ),
  occultSignPyramids2(
    'Occult Sign - Pyramids: Effect ↑',
    3,
    requirements: <UniqueSkill>[occultSignPyramids],
  ),
  occultSignTowerOfBabel2(
    'Occult Sign - Tower of Babel: Effect ↑',
    3,
    requirements: <UniqueSkill>[occultSignTowerOfBabel],
  ),
  occultSignLunarCapital(
    'Occult Sign - Lunar Capital',
    3,
    requirements: <UniqueSkill>[terrifyingOccult, depressingOccult],
  ),
  occultSignJigokudani2(
    'Occult Sign - Jigokudani: Effect ↑',
    3,
    requirements: <UniqueSkill>[occultSignJigokudani],
  ),
  deepeningOccult(
    'Deepening Occult',
    3,
    requirements: <UniqueSkill>[occultSignNazcaLines2],
  ),
  investigatorOfTheOccult(
    'Investigator of the Occult',
    3,
    requirements: <UniqueSkill>[retaliatingOccult2, safeguardingOccult2],
  ),
  lastingSigns('Lasting Signs', 3, requirements: <UniqueSkill>[lingeringSigns]),
  occultPower3('Occult Power++', 3, requirements: <UniqueSkill>[occultPower2]),
  psychexplosion(
    'Psychokinesis "Psychexplosion"',
    3,
    requirements: <UniqueSkill>[barrierEnclosedZenerCardShuriken, bulletCancel],
  ),
  aweInspiringOccult(
    'Awe-Inspiring Occult',
    3,
    requirements: <UniqueSkill>[occultSignTowerOfBabel2, terrifyingOccult],
  ),
  tragicOccult(
    'Tragic Occult',
    3,
    requirements: <UniqueSkill>[depressingOccult],
  ),
  retaliatingOccult3(
    'Retaliating Occult++',
    3,
    requirements: <UniqueSkill>[retaliatingOccult2],
  ),
  safeguardingOccult3(
    'Safeguarding Occult++',
    3,
    requirements: <UniqueSkill>[safeguardingOccult2],
  ),
  deathCancel('Death Cancel', 3, requirements: <UniqueSkill>[bulletCancel]),
  speedyCardTechniques(
    'Speedy Card Techniques',
    3,
    requirements: <UniqueSkill>[occulticCards2],
  ),
  occultDissemination3nTurnModulo(
    'Occult Dissemination: 3n Turn Modulo',
    3,
    requirements: <UniqueSkill>[
      occultDissemination4nTurnModulo,
      occultSignPyramids2,
      occultSignStonehenge2,
    ],
  ),
  secretEsotericSeven(
    '*Secret Esoteric Seven*',
    3,
    requirements: <UniqueSkill>[aweInspiringOccult],
  ),
  occultSignLunarCapital2(
    'Occult Sign - Lunar Capital: Effect ↑',
    3,
    requirements: <UniqueSkill>[occultSignLunarCapital],
  ),
  abyssOfTheOccult(
    'Abyss of the Occult',
    3,
    requirements: <UniqueSkill>[
      tragicOccult,
      occultSignJigokudani2,
      deepeningOccult,
    ],
  ),
  pursuerOfTheOccult(
    'Pursuer of the Occult',
    3,
    requirements: <UniqueSkill>[investigatorOfTheOccult],
  ),
  eternalSigns('Eternal Signs', 3, requirements: <UniqueSkill>[lastingSigns]),
  highDeathCancel(
    'High Death Cancel',
    3,
    requirements: <UniqueSkill>[occulticCards2, deathCancel],
  ),
  // Ran skills
  summonShikigami('Summon Shikigami', 3),
  princessTenko('Shiki Brilliance "Princess Tenko"', 3),
  shikigamiPower(
    'Shikigami Power',
    3,
    requirements: <UniqueSkill>[summonShikigami],
  ),
  protectiveShikigami(
    'Protective Shikigami',
    3,
    requirements: <UniqueSkill>[summonShikigami],
  ),
  banquetGeneralGods('Shikigami "Banquet of the Twelve General Gods"', 3),
  gomaBoards('Ascetic Sign "Eighty Million Goma Boards"', 3),
  shikigamiPowerCombatConversion(
    'Shikigami Power: Combat Conversion',
    3,
    requirements: <UniqueSkill>[shikigamiPower],
  ),
  greatShikigamiBarrier(
    'Great Shikigami Barrier',
    3,
    requirements: <UniqueSkill>[summonShikigami],
  ),
  princessTenkoDamageMultiplier(
    'Princess Tenko: Damage Multiplier ↑',
    3,
    requirements: <UniqueSkill>[princessTenko],
  ),
  offensiveShikigamiField(
    'Offensive Shikigami Field',
    3,
    requirements: <UniqueSkill>[banquetGeneralGods],
  ),
  defensiveShikigamiField(
    'Defensive Shikigami Field',
    3,
    requirements: <UniqueSkill>[gomaBoards],
  ),
  kitsuneTanukiYoukaiLaser('Shiki Brilliance "Kitsune-Tanuki Youkai Laser"', 3),
  summonShikigamiBonusSummon(
    'Summon Shikigami: Bonus Summon',
    3,
    requirements: <UniqueSkill>[shikigamiPower],
  ),
  enduringShikigami(
    'Enduring Shikigami',
    3,
    requirements: <UniqueSkill>[protectiveShikigami],
  ),
  restorativeShikigami(
    'Restorative Shikigami',
    3,
    requirements: <UniqueSkill>[protectiveShikigami, greatShikigamiBarrier],
  ),
  shikigamiRetrieval(
    'Shikigami Retrieval',
    3,
    requirements: <UniqueSkill>[
      greatShikigamiBarrier,
      princessTenkoDamageMultiplier,
    ],
  ),
  princessTenkoInvitingIllusion(
    'Princess Tenko: Inviting Illusion',
    3,
    requirements: <UniqueSkill>[princessTenkoDamageMultiplier],
  ),
  banquetGeneralGodsShikigamiBoost(
    'Banquet of the Twelve General Gods: Shikigami Boost',
    2,
    requirements: <UniqueSkill>[offensiveShikigamiField, banquetGeneralGods],
  ),
  gomaBoardsShikigamiBoost(
    'Eighty Million Goma Boards: Shikigami Boost',
    2,
    requirements: <UniqueSkill>[gomaBoards, defensiveShikigamiField],
  ),
  kitsuneTanukiYoukaiLaserDelay(
    'Kitsune-Tanuki Youkai Laser: Delay ↓',
    3,
    requirements: <UniqueSkill>[kitsuneTanukiYoukaiLaser],
  ),
  soaringEnNoOzunu(
    'Superhuman "Soaring En no Ozunu"',
    3,
    requirements: <UniqueSkill>[kitsuneTanukiYoukaiLaser],
  ),
  abilityToUseShikigami(
    'Ability to Use Shikigami',
    3,
    requirements: <UniqueSkill>[yakumoHousehold],
  ),
  shikigamiPowerDharmicExpansion(
    'Shikigami Power: Dharmic Expansion',
    3,
    requirements: <UniqueSkill>[shikigamiPowerCombatConversion],
  ),
  everChangingShikigamiField(
    'Ever-Changing Shikigami Field',
    3,
    requirements: <UniqueSkill>[greatShikigamiBarrier],
  ),
  princessTenkoSpiritingAwayMagic(
    'Princess Tenko: Spiriting Away Magic',
    3,
    requirements: <UniqueSkill>[princessTenkoDamageMultiplier],
  ),
  offensiveShikigamiFieldOffense(
    'Offensive Shikigami Field: Offense ↑',
    2,
    requirements: <UniqueSkill>[
      princessTenkoInvitingIllusion,
      offensiveShikigamiField,
    ],
  ),
  defensiveShikigamiFieldDefense(
    'Defensive Shikigami Field: Defense ↑',
    2,
    requirements: <UniqueSkill>[
      defensiveShikigamiField,
      kitsuneTanukiYoukaiLaserDelay,
    ],
  ),
  kitsuneTanukiYoukaiLaserPow(
    'Kitsune-Tanuki Youkai Laser: POW ↑',
    3,
    requirements: <UniqueSkill>[kitsuneTanukiYoukaiLaser],
  ),
  soaringEnNoOzunuGuardPierce(
    'Soaring En no Ozunu: Guard Pierce',
    3,
    requirements: <UniqueSkill>[soaringEnNoOzunu],
  ),
  summonShikigamiPair(
    'Summon Shikigami Pair',
    3,
    requirements: <UniqueSkill>[summonShikigamiBonusSummon],
  ),
  superEnduringShikigami(
    'Super-Enduring Shikigami',
    3,
    requirements: <UniqueSkill>[enduringShikigami],
  ),
  princessTenkoSpiritingAwayDamage(
    'Princess Tenko: Spiriting Away Damage ↓ Augment',
    2,
    requirements: <UniqueSkill>[princessTenkoSpiritingAwayMagic],
  ),
  princessTenkoTrueInvitingIllusion(
    'Princess Tenko: True Inviting Illusion',
    4,
    requirements: <UniqueSkill>[princessTenkoInvitingIllusion],
  ),
  wideFormationBanquet(
    'Shikigami "Wide Formation - Banquet of the Twelve General Gods"',
    3,
    requirements: <UniqueSkill>[
      offensiveShikigamiFieldOffense,
      banquetGeneralGodsShikigamiBoost,
    ],
  ),
  wideFormationGomaBoards(
    'Ascetic Sign "Wide Formation - Eighty Million Goma Boards"',
    3,
    requirements: <UniqueSkill>[
      gomaBoardsShikigamiBoost,
      defensiveShikigamiFieldDefense,
    ],
  ),
  kitsuneTanukiYoukaiLaserHvy(
    'Kitsune-Tanuki Youkai Laser: HVY Affix',
    3,
    requirements: <UniqueSkill>[kitsuneTanukiYoukaiLaserDelay],
  ),
  soaringEnNoOzunuPow(
    'Soaring En no Ozunu: POW ↑',
    3,
    requirements: <UniqueSkill>[soaringEnNoOzunu],
  ),
  chensPower(
    "Chen's Power",
    3,
    requirements: <UniqueSkill>[abilityToUseShikigami],
  ),
  shikigamiPowerDharmicAwakening(
    'Shikigami Power: Dharmic Awakening',
    3,
    requirements: <UniqueSkill>[shikigamiPowerDharmicExpansion],
  ),
  everChangingShikigamiField2(
    'Ever-Changing Shikigami Field+',
    3,
    requirements: <UniqueSkill>[everChangingShikigamiField],
  ),
  princessTenkoTrueSpiritingAwayMagic(
    'Princess Tenko: True Spiriting Away Magic',
    3,
    requirements: <UniqueSkill>[princessTenkoSpiritingAwayMagic],
  ),
  offensiveShikigamiFieldOffense2(
    'Offensive Shikigami Field: Offense ↑+',
    2,
    requirements: <UniqueSkill>[offensiveShikigamiFieldOffense],
  ),
  defensiveShikigamiFieldDefense2(
    'Defensive Shikigami Field: Defense ↑+',
    2,
    requirements: <UniqueSkill>[defensiveShikigamiFieldDefense],
  ),
  descentOfIzunaGongen(
    'Illusion God "Descent of Izuna Gongen"',
    3,
    requirements: <UniqueSkill>[
      kitsuneTanukiYoukaiLaserPow,
      soaringEnNoOzunuPow,
    ],
  ),
  nineTailedFox(
    'Nine-Tailed Fox',
    3,
    requirements: <UniqueSkill>[shikigamiPowerDharmicAwakening],
  ),
  empowerShikigami(
    'Empower Shikigami',
    3,
    requirements: <UniqueSkill>[
      superEnduringShikigami,
      everChangingShikigamiField,
    ],
  ),
  princessTenkoSpiritingAwayDamageExpansion(
    'Princess Tenko: Spiriting Away Damage ↓ Expansion',
    2,
    requirements: <UniqueSkill>[princessTenkoSpiritingAwayDamage],
  ),
  wideFormationBanquetRearEffect(
    'Wide Formation - Banquet of the Twelve General Gods: Rear Effect ↑',
    3,
    requirements: <UniqueSkill>[
      offensiveShikigamiFieldOffense2,
      wideFormationBanquet,
    ],
  ),
  wideFormationGomaBoardsRearEffect(
    'Wide Formation - Eighty Million Goma Boards: Rear Effect ↑',
    3,
    requirements: <UniqueSkill>[
      wideFormationGomaBoards,
      defensiveShikigamiFieldDefense2,
    ],
  ),
  descentOfIzunaGongenPreservation(
    'Descent of Izuna Gongen: Shikigami Power Preservation',
    3,
    requirements: <UniqueSkill>[descentOfIzunaGongen],
  ),
  shikigamiChen('Shikigami "Chen"', 3, requirements: <UniqueSkill>[chensPower]),
  // Chen skills
  shikigamiCatPunch('Shikigami Cat Punch', 3),
  shikiYoukaiPower('Shiki-Youkai Power', 3),
  shikigamiCatWalk('Shikigami Cat Walk', 3),
  soaringIdaten(
    'Flight Sign "Soaring Idaten"',
    3,
    requirements: <UniqueSkill>[shikiYoukaiPower],
  ),
  fenghuangEgg(
    'Hermit Sign "Fenghuang Egg"',
    3,
    requirements: <UniqueSkill>[shikiYoukaiPower],
  ),
  runAwayToLiveAnotherDay(
    'Run Away to Live Another Day',
    3,
    requirements: <UniqueSkill>[shikigamiCatWalk],
  ),
  doumanSeiman(
    'Yin-Yang "Douman-Seiman"',
    3,
    requirements: <UniqueSkill>[soaringIdaten],
  ),
  shikiYoukaiPowerExpansion(
    'Shiki-Youkai Power Expansion',
    3,
    requirements: <UniqueSkill>[shikiYoukaiPower],
  ),
  kimontonkou(
    'Direction Sign "Kimontonkou"',
    3,
    requirements: <UniqueSkill>[fenghuangEgg],
  ),
  readyToStrikeAgain(
    'Ready to Strike Again',
    3,
    requirements: <UniqueSkill>[runAwayToLiveAnotherDay],
  ),
  knowledgeOfStrangeCreatures('Knowledge of Strange Creatures', 3),
  lastMoments('Last Moments', 3, requirements: <UniqueSkill>[surpriseAttack]),
  shikiYoukaiSpoils(
    'Shiki-Youkai Spoils',
    3,
    requirements: <UniqueSkill>[doumanSeiman],
  ),
  soaringIdatenIdatenSlam(
    'Soaring Idaten: Idaten Slam',
    3,
    requirements: <UniqueSkill>[soaringIdaten],
  ),
  shikigamiSwiftness(
    'Shikigami Swiftness',
    2,
    requirements: <UniqueSkill>[soaringIdaten, shikiYoukaiPowerExpansion],
  ),
  shikigamiStrength(
    'Shikigami Strength',
    3,
    requirements: <UniqueSkill>[shikiYoukaiPowerExpansion, fenghuangEgg],
  ),
  fenghuangsSpreadWings(
    '''Hermit Sign "Fenghuang's Spread Wings"''',
    3,
    requirements: <UniqueSkill>[fenghuangEgg],
  ),
  seimanDaimon(
    'Yin-Yang "Seiman-Daimon"',
    3,
    requirements: <UniqueSkill>[doumanSeiman],
  ),
  soaringIdatenShkAffix(
    'Soaring Idaten: SHK Affix',
    3,
    requirements: <UniqueSkill>[soaringIdatenIdatenSlam, shikigamiSwiftness],
  ),
  greatShikiYoukaiPower(
    'Great Shiki-Youkai Power',
    4,
    requirements: <UniqueSkill>[
      shikigamiSwiftness,
      shikigamiStrength,
      shikiYoukaiPowerExpansion,
    ],
  ),
  narrowFocus(
    'Narrow Focus',
    3,
    requirements: <UniqueSkill>[shikigamiStrength, fenghuangsSpreadWings],
  ),
  kimontonkouDivinationIndignation(
    'Kimontonkou: Divination Indignation',
    3,
    requirements: <UniqueSkill>[kimontonkou],
  ),
  readyToStrikeAgain2(
    'Ready to Strike Again+',
    3,
    requirements: <UniqueSkill>[readyToStrikeAgain],
  ),
  knowledgeOfStrangeCreatures2(
    'Knowledge of Strange Creatures+',
    3,
    requirements: <UniqueSkill>[knowledgeOfStrangeCreatures],
  ),
  lastMoments2('Last Moments+', 2, requirements: <UniqueSkill>[lastMoments]),
  shikiYoukaiSpoils2(
    'Shiki-Youkai Spoils+',
    3,
    requirements: <UniqueSkill>[shikiYoukaiSpoils],
  ),
  soaringBishamonten(
    'Kishin "Soaring Bishamonten"',
    3,
    requirements: <UniqueSkill>[soaringIdatenIdatenSlam],
  ),
  shikigamiSwiftness2(
    'Shikigami Swiftness+',
    2,
    requirements: <UniqueSkill>[soaringIdatenShkAffix, shikigamiSwiftness],
  ),
  shikigamiStrength2(
    'Shikigami Strength+',
    3,
    requirements: <UniqueSkill>[shikigamiStrength, narrowFocus],
  ),
  fenghuangsSpreadWingsShkChanceUp(
    "Fenghuang's Spread Wings: SHK Chance ↑",
    3,
    requirements: <UniqueSkill>[fenghuangsSpreadWings],
  ),
  knowledgeOfStrangeCreaturesShieldConversion(
    'Knowledge of Strange Creatures: Shield Conversion',
    3,
    requirements: <UniqueSkill>[knowledgeOfStrangeCreatures2],
  ),
  greatOnmyouPower(
    'Great Onmyou Power',
    3,
    requirements: <UniqueSkill>[seimanDaimon],
  ),
  soaringBishamontenShkChanceUp(
    'Soaring Bishamonten: SHK Chance ↑',
    3,
    requirements: <UniqueSkill>[soaringBishamonten],
  ),
  astoundingShikiYoukaiPower(
    'Astounding Shiki-Youkai Power',
    4,
    requirements: <UniqueSkill>[greatShikiYoukaiPower],
  ),
  fenghuangsSpreadWingsFenghuangAssault(
    "Fenghuang's Spread Wings: Fenghuang Assault",
    3,
    requirements: <UniqueSkill>[fenghuangsSpreadWingsShkChanceUp],
  ),
  kimontonkouDivinationIndignation2(
    'Kimontonkou: Divination Indignation+',
    3,
    requirements: <UniqueSkill>[kimontonkouDivinationIndignation],
  ),
  justJumpThemHarder2(
    'Just Jump Them Harder+',
    2,
    requirements: <UniqueSkill>[
      knowledgeOfStrangeCreaturesShieldConversion,
      justJumpThemHarder,
    ],
  ),
  lastMoments3(
    'Last Moments++',
    2,
    requirements: <UniqueSkill>[
      instantAttack2,
      lastMoments2,
      intimidationKnowHow,
    ],
  ),
  shikigamiSwiftness3(
    'Shikigami Swiftness++',
    2,
    requirements: <UniqueSkill>[
      soaringBishamontenShkChanceUp,
      shikigamiSwiftness2,
    ],
  ),
  shikigamiStrength3(
    'Shikigami Strength++',
    3,
    requirements: <UniqueSkill>[
      shikigamiStrength2,
      fenghuangsSpreadWingsFenghuangAssault,
    ],
  ),
  // Sanae skills
  daytimeGuestStars('Miracle "Daytime Guest Stars"', 3),
  windOfGod('Miracle "Wind of God"', 3),
  favorOfMoriya('Favor of Moriya', 3),
  nightWithBrightGuestStars(
    'Miracle "Night with Bright Guest Stars"',
    3,
    requirements: <UniqueSkill>[daytimeGuestStars],
  ),
  daytimeGuestStarsFlierSlay(
    'Daytime Guest Stars: Flier Slay',
    2,
    requirements: <UniqueSkill>[daytimeGuestStars],
  ),
  windOfGodAllUpAugment(
    'Wind of God: All ↑ Augment',
    2,
    requirements: <UniqueSkill>[windOfGod],
  ),
  yasakasDivineWind(
    '''Great Miracle "Yasaka's Divine Wind"''',
    3,
    requirements: <UniqueSkill>[windOfGod],
  ),
  asLadyKanakoDictates(
    'As Lady Kanako Dictates',
    3,
    requirements: <UniqueSkill>[nightWithBrightGuestStars],
  ),
  daytimeGuestStarsHvyAffix(
    'Daytime Guest Stars: HVY Affix',
    2,
    requirements: <UniqueSkill>[daytimeGuestStarsFlierSlay],
  ),
  windOfGodOverallBoost(
    'Wind of God: Overall Boost',
    3,
    requirements: <UniqueSkill>[windOfGodAllUpAugment],
  ),
  asLadySuwakoDictates(
    'As Lady Suwako Dictates',
    3,
    requirements: <UniqueSkill>[yasakasDivineWind],
  ),
  livingGodsPower("Living God's Power", 3),
  nineSyllableStabs(
    'Esoterica "Nine Syllable Stabs"',
    3,
    requirements: <UniqueSkill>[asLadyKanakoDictates],
  ),
  nightWithBrightGuestStarsLadyKanakosShine(
    "Night with Bright Guest Stars: Lady Kanako's Shine",
    2,
    requirements: <UniqueSkill>[nightWithBrightGuestStars],
  ),
  finalWish(
    'Final Wish',
    3,
    requirements: <UniqueSkill>[
      daytimeGuestStarsHvyAffix,
      windOfGodOverallBoost,
    ],
  ),
  yasakasDivineWindRecoveryUp(
    "Yasaka's Divine Wind: Recovery ↑",
    2,
    requirements: <UniqueSkill>[yasakasDivineWind],
  ),
  miracleFruit(
    'Miracle "Miracle Fruit"',
    3,
    requirements: <UniqueSkill>[asLadySuwakoDictates],
  ),
  oHowGrandIsLadyKanako(
    'O, How Grand Is Lady Kanako',
    4,
    requirements: <UniqueSkill>[asLadyKanakoDictates],
  ),
  ladyKanakosFavor(
    "Lady Kanako's Favor",
    3,
    requirements: <UniqueSkill>[asLadyKanakoDictates],
  ),
  nineSyllableStabsNineSyllableCurse(
    'Nine Syllable Stabs: Nine Syllable Curse',
    2,
    requirements: <UniqueSkill>[nineSyllableStabs],
  ),
  nineSyllableStabsAccDownSlay(
    'Nine Syllable Stabs: ACC ↓ Slay',
    2,
    requirements: <UniqueSkill>[nineSyllableStabs],
  ),
  nightWithBrightGuestStarsAweInspiringLights(
    'Night with Bright Guest Stars: Awe-Inspiring Lights',
    2,
    requirements: <UniqueSkill>[nightWithBrightGuestStarsLadyKanakosShine],
  ),
  yasakasDivineWindAilmentReduction(
    "Yasaka's Divine Wind: Ailment Reduction",
    3,
    requirements: <UniqueSkill>[yasakasDivineWindRecoveryUp],
  ),
  miracleFruitEffectUp(
    'Miracle Fruit: Effect ↑',
    3,
    requirements: <UniqueSkill>[miracleFruit],
  ),
  oHowAppreciatedIsLadySuwako(
    'O, How Appreciated is Lady Suwako',
    4,
    requirements: <UniqueSkill>[asLadySuwakoDictates],
  ),
  ladySuwakosFavor(
    "Lady Suwako's Favor",
    3,
    requirements: <UniqueSkill>[asLadySuwakoDictates],
  ),
  livingGodsPower2(
    "Living God's Power+",
    3,
    requirements: <UniqueSkill>[livingGodsPower],
  ),
  favorOfMoriyaChanceUp(
    'Favor of Moriya: Chance ↑',
    3,
    requirements: <UniqueSkill>[favorOfMoriya, bondsMoriyaShrine2],
  ),
  summonTakeminakata(
    'Preparation "Summon Takeminakata"',
    3,
    requirements: <UniqueSkill>[ladyKanakosFavor],
  ),
  devotionToLadyKanako(
    'Devotion to Lady Kanako',
    3,
    requirements: <UniqueSkill>[ladyKanakosFavor],
  ),
  nineSyllableStabsRinPyouTouSha(
    'Nine Syllable Stabs: Rin Pyou Tou Sha',
    3,
    requirements: <UniqueSkill>[nineSyllableStabs],
  ),
  nightWithBrightGuestStarsAccDownSlay(
    'Night with Bright Guest Stars: ACC ↓ Slay',
    2,
    requirements: <UniqueSkill>[nightWithBrightGuestStarsLadyKanakosShine],
  ),
  finalWish2('Final Wish+', 2, requirements: <UniqueSkill>[finalWish]),
  yasakasDivineWindDebuffReduction(
    "Yasaka's Divine Wind: Debuff Reduction",
    3,
    requirements: <UniqueSkill>[yasakasDivineWindRecoveryUp],
  ),
  miracleFruitMpRecovery(
    'Miracle Fruit: MP Recovery',
    3,
    requirements: <UniqueSkill>[miracleFruit],
  ),
  devotionToLadySuwako(
    'Devotion to Lady Suwako',
    3,
    requirements: <UniqueSkill>[ladySuwakosFavor],
  ),
  wilyToad(
    'Frog Sign "Wily Toad"',
    3,
    requirements: <UniqueSkill>[ladySuwakosFavor],
  ),
  summonTakeminakataDamageTakenUpAffix(
    'Summon Takeminakata: Damage Taken ↑ Affix',
    3,
    requirements: <UniqueSkill>[summonTakeminakata],
  ),
  ladyKanakosInfluence(
    "Lady Kanako's Influence",
    4,
    requirements: <UniqueSkill>[ladyKanakosFavor],
  ),
  nineSyllableStabsOnmyoudouStabs(
    'Nine Syllable Stabs: Onmyoudou Stabs',
    3,
    requirements: <UniqueSkill>[nineSyllableStabsRinPyouTouSha],
  ),
  forgottenRitual(
    'Esoterica "Forgotten Ritual"',
    3,
    requirements: <UniqueSkill>[miracleFruitMpRecovery],
  ),
  ladySuwakosInfluence(
    "Lady Suwako's Influence",
    4,
    requirements: <UniqueSkill>[ladySuwakosFavor],
  ),
  wilyToadDebuffSlay(
    'Wily Toad: Debuff Slay',
    3,
    requirements: <UniqueSkill>[wilyToad],
  ),
  favorOfMoriyaEffectShare(
    'Favor of Moriya: Effect Share',
    3,
    requirements: <UniqueSkill>[
      livingGodsPower2,
      favorOfMoriyaChanceUp,
      bondsMoriyaShrine3,
    ],
  ),
  summonTakeminakataPersistentAccDownAffix(
    'Summon Takeminakata: Persistent ACC ↓ Affix',
    3,
    requirements: <UniqueSkill>[
      summonTakeminakataDamageTakenUpAffix,
      ladyKanakosInfluence,
    ],
  ),
  ladyKanakosFurtherFavor(
    "Lady Kanako's Further Favor",
    3,
    requirements: <UniqueSkill>[devotionToLadyKanako],
  ),
  sanaesTrueWish(
    "Sanae's True Wish",
    3,
    requirements: <UniqueSkill>[
      nightWithBrightGuestStarsAccDownSlay,
      finalWish2,
      yasakasDivineWindDebuffReduction,
    ],
  ),
  forgottenRitualAutoActivation(
    'Forgotten Ritual: Auto-Activation',
    3,
    requirements: <UniqueSkill>[
      yasakasDivineWindDebuffReduction,
      forgottenRitual,
    ],
  ),
  ladySuwakosFurtherFavor(
    "Lady Suwako's Further Favor",
    3,
    requirements: <UniqueSkill>[devotionToLadySuwako],
  ),
  wilyToadDamageDealtDownAffix(
    'Wily Toad: Damage Dealt ↓ Affix',
    3,
    requirements: <UniqueSkill>[wilyToad],
  ),
  // Kanako skills
  expandedOnbashira('Divine Festival "Expanded Onbashira"', 3),
  strongSturdy('Strong & Sturdy', 3),
  mountainGod('Mountain God', 3),
  kuzuiClearWater('Mystery "Kuzui Clear Water"', 3),
  sourceOfRains('''Heaven's Dragon "Source of Rains"''', 3),
  onbashiraFuror(
    'Onbashira Furor',
    3,
    requirements: <UniqueSkill>[expandedOnbashira],
  ),
  abilityToCreateQian(
    'Ability to Create Qian',
    3,
    requirements: <UniqueSkill>[expandedOnbashira],
  ),
  expandedOnbashiraHvyChanceUp(
    'Expanded Onbashira: HVY Chance ↑',
    3,
    requirements: <UniqueSkill>[expandedOnbashira],
  ),
  kuzuiClearWaterHvyBoost(
    'Kuzui Clear Water: HVY Boost',
    3,
    requirements: <UniqueSkill>[kuzuiClearWater],
  ),
  kuzuiClearWaterHvyReduction(
    'Kuzui Clear Water: HVY Reduction',
    3,
    requirements: <UniqueSkill>[kuzuiClearWater],
  ),
  teachingsOfTheStrongSturdy(
    'Teachings of the Strong & Sturdy',
    3,
    requirements: <UniqueSkill>[strongSturdy],
  ),
  calmComposed('Calm & Composed', 3, requirements: <UniqueSkill>[strongSturdy]),
  mountainGod2('Mountain God+', 2, requirements: <UniqueSkill>[mountainGod]),
  solitaryFortress(
    'Solitary Fortress',
    3,
    requirements: <UniqueSkill>[bondsMoriyaShrine],
  ),
  risingOnbashira(
    'Onbashira "Rising Onbashira"',
    3,
    requirements: <UniqueSkill>[abilityToCreateQian],
  ),
  kuzuiClearWaterOnbashiraBarrierUp(
    'Kuzui Clear Water: Onbashira Barrier ↑',
    3,
    requirements: <UniqueSkill>[kuzuiClearWater],
  ),
  hvyNegation('HVY Negation', 4, requirements: <UniqueSkill>[mountainGod2]),
  onbashiraComposure(
    'Onbashira Composure',
    3,
    requirements: <UniqueSkill>[onbashiraFuror],
  ),
  omiwatariThatGodWalked(
    'God Sign "Omiwatari That God Walked"',
    3,
    requirements: <UniqueSkill>[kuzuiClearWater],
  ),
  mountainGodRearPersistence(
    'Mountain God: Rear Persistence',
    2,
    requirements: <UniqueSkill>[hvyNegation],
  ),
  supermassiveAttack(
    'Supermassive Attack',
    3,
    requirements: <UniqueSkill>[mountainGod2],
  ),
  solitaryFortress2(
    'Solitary Fortress+',
    3,
    requirements: <UniqueSkill>[solitaryFortress],
  ),
  godsRicePorridge(
    '''Rice Porridge in Tube "God's Rice Porridge"''',
    3,
    requirements: <UniqueSkill>[abilityToCreateQian],
  ),
  meteoricOnbashira(
    'Onbashira "Meteoric Onbashira"',
    4,
    requirements: <UniqueSkill>[abilityToCreateQian],
  ),
  hvyHealing(
    'HVY Healing',
    3,
    requirements: <UniqueSkill>[omiwatariThatGodWalked],
  ),
  omiwatariThatGodWalkedHvySlay(
    'Omiwatari that God Walked: HVY Slay',
    3,
    requirements: <UniqueSkill>[omiwatariThatGodWalked],
  ),
  teachingsOfTheCalmComposed(
    'Teachings of the Calm & Composed',
    3,
    requirements: <UniqueSkill>[teachingsOfTheStrongSturdy, calmComposed],
  ),
  beautifulSpringLikeSuiga(
    'God Sign "Beautiful Spring Like Suiga"',
    4,
    requirements: <UniqueSkill>[calmComposed, sourceOfRains],
  ),
  likeAMovingMountain(
    'Like a Moving Mountain',
    5,
    requirements: <UniqueSkill>[hvyNegation],
  ),
  risingOnbashiraRisingEnemy(
    'Rising Onbashira: Rising Enemy',
    3,
    requirements: <UniqueSkill>[risingOnbashira],
  ),
  meteoricOnbashiraPiercingPower(
    'Meteoric Onbashira: Piercing Power',
    3,
    requirements: <UniqueSkill>[meteoricOnbashira],
  ),
  windGodsDivineVirtues(
    "Wind God's Divine Virtues",
    4,
    requirements: <UniqueSkill>[hvyHealing, omiwatariThatGodWalked],
  ),
  autoHvy(
    'Auto-HVY',
    3,
    requirements: <UniqueSkill>[teachingsOfTheStrongSturdy],
  ),
  beautifulSpringLikeSuigaBarrierBlast(
    'Beautiful Spring Like Suiga: Barrier Blast',
    3,
    requirements: <UniqueSkill>[beautifulSpringLikeSuiga],
  ),
  beautifulSpringLikeSuigaBarrierRequirementDown(
    'Beautiful Spring Like Suiga: Barrier Requirement ↓',
    3,
    requirements: <UniqueSkill>[beautifulSpringLikeSuiga],
  ),
  ultramassiveAttack(
    'Ultramassive Attack',
    3,
    requirements: <UniqueSkill>[supermassiveAttack, solitaryFortress2],
  ),
  solitaryFortressBoostConversion(
    'Solitary Fortress: Boost Conversion',
    3,
    requirements: <UniqueSkill>[solitaryFortress2],
  ),
  risingOnbashiraFlierEvaDownSlay(
    'Rising Onbashira: Flier/EVA ↓ Slay',
    3,
    requirements: <UniqueSkill>[risingOnbashira],
  ),
  godsRicePorridgeUnrememberedCrop(
    "God's Rice Porridge: Unremembered Crop",
    3,
    requirements: <UniqueSkill>[godsRicePorridge],
  ),
  meteoricOnbashiraMeteorShower(
    'Meteoric Onbashira: Meteor Shower',
    5,
    requirements: <UniqueSkill>[meteoricOnbashira],
  ),
  hvyHealing2('HVY Healing+', 2, requirements: <UniqueSkill>[hvyHealing]),
  windGodsDivineVirtuesTurnConversion(
    "Wind God's Divine Virtues: Turn Conversion",
    4,
    requirements: <UniqueSkill>[windGodsDivineVirtues],
  ),
  autoHvy2('Auto-HVY+', 3, requirements: <UniqueSkill>[autoHvy]),
  // Suwako skills
  earthenLake('Earthen Lake', 3),
  ancientGeyser('Ancient Geyser', 3),
  ladySuwakoShowsNoMercy('Lady Suwako Shows No Mercy', 3),
  earthenLakeFrontlineRecovery(
    'Earthen Lake: Frontline Recovery',
    3,
    requirements: <UniqueSkill>[earthenLake],
  ),
  ancientGeyserFrontlineRecovery(
    'Ancient Geyser: Frontline Recovery',
    3,
    requirements: <UniqueSkill>[ancientGeyser],
  ),
  ladySuwakoAintStupid("Lady Suwako Ain't Stupid", 3),
  nativeGodsSummit("Native God's Summit", 3),
  moriyasIronRing(
    '''Divine Tool "Moriya's Iron Ring"''',
    3,
    requirements: <UniqueSkill>[earthenLake],
  ),
  ladySuwakoSureCanMove(
    'Lady Suwako Sure Can Move',
    3,
    requirements: <UniqueSkill>[earthenLake, ancientGeyser],
  ),
  nativeGodsScourge(
    "Native God's Scourge",
    3,
    requirements: <UniqueSkill>[ancientGeyser],
  ),
  abilityToCreateKun('Ability to Create Kun', 3),
  earthenLakeDefDownChanceUp(
    'Earthen Lake: DEF ↓ Chance ↑',
    3,
    requirements: <UniqueSkill>[earthenLakeFrontlineRecovery],
  ),
  moriyasIronRingAncientIronRing(
    "Moriya's Iron Ring: Ancient Iron Ring",
    3,
    requirements: <UniqueSkill>[moriyasIronRing],
  ),
  ancientJade('Ancient Jade', 3, requirements: <UniqueSkill>[moriyasIronRing]),
  redFrogsOfHoueiFour(
    'Red Frogs of Houei 4',
    3,
    requirements: <UniqueSkill>[nativeGodsScourge],
  ),
  nativeGodsScourgeReverenceTowardsTheNativeGod(
    "Native God's Scourge: Reverence Towards the Native God",
    3,
    requirements: <UniqueSkill>[nativeGodsScourge],
  ),
  ancientGeyserMndDownChanceUp(
    'Ancient Geyser: MND ↓ Chance ↑',
    3,
    requirements: <UniqueSkill>[ancientGeyserFrontlineRecovery],
  ),
  nativeGodsSummit2(
    "Native God's Summit+",
    3,
    requirements: <UniqueSkill>[nativeGodsSummit],
  ),
  ladySuwakoShowsNoMercy2(
    'Lady Suwako Shows No Mercy+',
    3,
    requirements: <UniqueSkill>[ladySuwakoShowsNoMercy],
  ),
  sakuratataeBlizzard(
    'Divine Sakura "Sakuratatae Blizzard"',
    3,
    requirements: <UniqueSkill>[earthenLakeDefDownChanceUp],
  ),
  moriyasIronRingBuffsUponInfliction(
    "Moriya's Iron Ring: Buffs Upon Infliction",
    3,
    requirements: <UniqueSkill>[moriyasIronRingAncientIronRing],
  ),
  elementMixupBuff(
    'Element Mixup Buff',
    3,
    requirements: <UniqueSkill>[moriyasIronRingAncientIronRing],
  ),
  subterraneanCroaking(
    'Subterranean Croaking',
    3,
    requirements: <UniqueSkill>[ladySuwakoSureCanMove],
  ),
  offenseMixupBoost(
    'Offense Mixup Boost',
    3,
    requirements: <UniqueSkill>[redFrogsOfHoueiFour],
  ),
  nativeGodsScourgeBuffsUponDthInfliction(
    "Native God's Scourge: Buffs Upon DTH Infliction",
    3,
    requirements: <UniqueSkill>[nativeGodsScourgeReverenceTowardsTheNativeGod],
  ),
  froggyBravesTheWindAndRain(
    'Native God "Froggy Braves the Wind and Rain"',
    3,
    requirements: <UniqueSkill>[ancientGeyserMndDownChanceUp],
  ),
  ladySuwakoAintStupid2(
    "Lady Suwako Ain't Stupid+",
    3,
    requirements: <UniqueSkill>[ladySuwakoAintStupid],
  ),
  abilityToCreateKun2(
    'Ability to Create Kun+',
    2,
    requirements: <UniqueSkill>[abilityToCreateKun],
  ),
  sakuratataeBlizzardDamageDealtDownAffix(
    'Sakuratatae Blizzard: Damage Dealt ↓ Affix',
    3,
    requirements: <UniqueSkill>[sakuratataeBlizzard],
  ),
  jadeOfTheHorridRiver(
    'Spring Sign "Jade of the Horrid River"',
    3,
    requirements: <UniqueSkill>[elementMixupBuff],
  ),
  ancientJadeDelayDown(
    'Ancient Jade: Delay ↓',
    3,
    requirements: <UniqueSkill>[ancientJade],
  ),
  redFrogsOfHoueiFour2(
    'Red Frogs of Houei 4+',
    3,
    requirements: <UniqueSkill>[redFrogsOfHoueiFour],
  ),
  mishagujiSama(
    'Scourge Sign "Mishaguji-sama"',
    3,
    requirements: <UniqueSkill>[offenseMixupBoost],
  ),
  froggyBravesTheWindAndRainDamageTakenUpAffix(
    'Froggy Braves the Wind and Rain: Damage Taken ↑ Affix',
    3,
    requirements: <UniqueSkill>[froggyBravesTheWindAndRain],
  ),
  nativeGodsSummitShieldConversion(
    "Native God's Summit: Shield Conversion",
    3,
    requirements: <UniqueSkill>[nativeGodsSummit2],
  ),
  ladySuwakoShowsNoMercy3(
    'Lady Suwako Shows No Mercy++',
    3,
    requirements: <UniqueSkill>[ladySuwakoShowsNoMercy2],
  ),
  sakuratataeBlizzardFrontlineRecovery(
    'Sakuratatae Blizzard: Frontline Recovery',
    3,
    requirements: <UniqueSkill>[sakuratataeBlizzard],
  ),
  jadeOfTheHorridRiverDefDownSlay(
    'Jade of the Horrid River: DEF ↓ Slay',
    3,
    requirements: <UniqueSkill>[jadeOfTheHorridRiver],
  ),
  elementMixupBuff2(
    'Element Mixup Buff+',
    3,
    requirements: <UniqueSkill>[elementMixupBuff],
  ),
  subterraneanCroaking2(
    'Subterranean Croaking+',
    3,
    requirements: <UniqueSkill>[subterraneanCroaking],
  ),
  offenseMixupBoost2(
    'Offense Mixup Boost+',
    3,
    requirements: <UniqueSkill>[offenseMixupBoost],
  ),
  mishagujiSamaMndDownSlay(
    'Mishaguji-sama: MND ↓ Slay',
    3,
    requirements: <UniqueSkill>[mishagujiSama],
  ),
  froggyBravesTheWindAndRainFrontlineRecovery(
    'Froggy Braves the Wind and Rain: Frontline Recovery',
    3,
    requirements: <UniqueSkill>[froggyBravesTheWindAndRain],
  ),
  ladySuwakoAintStupid3(
    "Lady Suwako Ain't Stupid++",
    3,
    requirements: <UniqueSkill>[ladySuwakoAintStupid2],
  ),
  abilityToCreateKunBoostConversion(
    'Ability to Create Kun: Boost Conversion',
    2,
    requirements: <UniqueSkill>[abilityToCreateKun2],
  ),
  jadeOfTheHorridRiverJadeBreak(
    'Jade of the Horrid River: Jade Break',
    3,
    requirements: <UniqueSkill>[jadeOfTheHorridRiver],
  ),
  ancientJadeDelayDown2(
    'Ancient Jade: Delay ↓+',
    3,
    requirements: <UniqueSkill>[ancientJadeDelayDown, subterraneanCroaking2],
  ),
  redFrogsOfHoueiFour3(
    'Red Frogs of Houei 4++',
    3,
    requirements: <UniqueSkill>[subterraneanCroaking2, redFrogsOfHoueiFour2],
  ),
  mishagujiSamaGodWhoTamedGods(
    'Mishaguji-sama: God Who Tamed Gods',
    3,
    requirements: <UniqueSkill>[mishagujiSama],
  ),
  // Remilia skills
  heartbreak(
    'Certain Kill "Heartbreak"',
    3,
    requirements: <UniqueSkill>[scalesOfFate],
  ),
  scalesOfFate('Scales of Fate', 3),
  scarletShoot(
    'Scarlet Sign "Scarlet Shoot"',
    3,
    requirements: <UniqueSkill>[scalesOfFate],
  ),
  heartbreakBeatOfFate(
    'Heartbreak: Beat of Fate',
    3,
    requirements: <UniqueSkill>[heartbreak],
  ),
  scarletScales('Scarlet Scales', 3, requirements: <UniqueSkill>[scalesOfFate]),
  jetBlackScales(
    'Jet Black Scales',
    3,
    requirements: <UniqueSkill>[scalesOfFate],
  ),
  scarletShootAilmentsToDamage(
    'Scarlet Shoot: Ailments to Damage',
    2,
    requirements: <UniqueSkill>[scarletShoot],
  ),
  remiliaStretch(
    'Devil "Remilia Stretch"',
    3,
    requirements: <UniqueSkill>[heartbreakBeatOfFate],
  ),
  heartbreakHeartshock(
    'Heartbreak: Heartshock',
    3,
    requirements: <UniqueSkill>[heartbreak],
  ),
  spearTheGungnir(
    'Divine Spear "Spear the Gungnir"',
    3,
    requirements: <UniqueSkill>[heartbreak],
  ),
  scarletWings('Scarlet Wings', 5, requirements: <UniqueSkill>[scarletScales]),
  jetBlackWings(
    'Jet Black Wings',
    5,
    requirements: <UniqueSkill>[jetBlackScales],
  ),
  demonLordCradle(
    'Demon Lord Cradle',
    3,
    requirements: <UniqueSkill>[scarletShoot],
  ),
  scarletShootJetBlackStrike(
    'Scarlet Shoot: Jet Black Strike',
    2,
    requirements: <UniqueSkill>[scarletShoot],
  ),
  curseOfVladTepes(
    'Curse "Curse of Vlad Tepes"',
    3,
    requirements: <UniqueSkill>[scarletShootAilmentsToDamage],
  ),
  vampirishNight(
    'Scarlet Bat "Vampirish Night"',
    3,
    requirements: <UniqueSkill>[remiliaStretch],
  ),
  scarletWorld(
    'Scarlet World',
    3,
    requirements: <UniqueSkill>[heartbreakHeartshock],
  ),
  spearTheGungnirShakingSpear(
    'Spear the Gungnir: Shaking Spear',
    2,
    requirements: <UniqueSkill>[spearTheGungnir],
  ),
  scarletScales2(
    'Scarlet Scales+',
    2,
    requirements: <UniqueSkill>[scarletScales],
  ),
  jetBlackScales2(
    'Jet Black Scales+',
    2,
    requirements: <UniqueSkill>[jetBlackScales],
  ),
  demonLordCradleMpDrainAugment(
    'Demon Lord Cradle: MP Drain Augment',
    2,
    requirements: <UniqueSkill>[demonLordCradle],
  ),
  jetBlackWorld(
    'Jet Black World',
    3,
    requirements: <UniqueSkill>[scarletShootJetBlackStrike],
  ),
  stigmanizer('Stigmanizer', 3, requirements: <UniqueSkill>[curseOfVladTepes]),
  remiliaStretchFateCostDown(
    'Remilia Stretch: Fate Cost ↓',
    3,
    requirements: <UniqueSkill>[remiliaStretch],
  ),
  badLadyScramble(
    'Night Sign "Bad Lady Scramble"',
    3,
    requirements: <UniqueSkill>[heartbreakHeartshock],
  ),
  spearTheGungnirAccurateAimer(
    'Spear the Gungnir: Accurate Aimer',
    3,
    requirements: <UniqueSkill>[spearTheGungnir],
  ),
  miserableFate(
    'Destiny "Miserable Fate"',
    4,
    requirements: <UniqueSkill>[scarletScales2, jetBlackScales2],
  ),
  vampireIllusion(
    'Godlike Art "Vampire Illusion"',
    4,
    requirements: <UniqueSkill>[scarletShootJetBlackStrike],
  ),
  curseOfVladTepesEpicOfVladTheImpaler(
    'Curse of Vlad Tepes: Epic of Vlad the Impaler',
    2,
    requirements: <UniqueSkill>[curseOfVladTepes],
  ),
  scarletGensokyo(
    'Scarlet Gensokyo',
    3,
    requirements: <UniqueSkill>[vampirishNight],
  ),
  vampirishNightNightOfEternity(
    'Vampirish Night: Night of Eternity',
    3,
    requirements: <UniqueSkill>[vampirishNight],
  ),
  scarletWorld2(
    'Scarlet World+',
    2,
    requirements: <UniqueSkill>[scarletWorld, badLadyScramble],
  ),
  badLadyScrambleGuardPierce(
    'Bad Lady Scramble: Guard Pierce',
    3,
    requirements: <UniqueSkill>[badLadyScramble],
  ),
  spearTheGungnirGougingPiercer(
    'Spear the Gungnir: Gouging Piercer',
    2,
    requirements: <UniqueSkill>[
      spearTheGungnirAccurateAimer,
      spearTheGungnirShakingSpear,
    ],
  ),
  scarletScales3(
    'Scarlet Scales++',
    2,
    requirements: <UniqueSkill>[scarletScales2],
  ),
  jetBlackScales3(
    'Jet Black Scales++',
    2,
    requirements: <UniqueSkill>[jetBlackScales2],
  ),
  demonKingCradle(
    'Night Sign "Demon King Cradle"',
    3,
    requirements: <UniqueSkill>[demonLordCradleMpDrainAugment, adversity2],
  ),
  vampireIllusionVampireLegend(
    'Vampire Illusion: Vampire Legend',
    2,
    requirements: <UniqueSkill>[vampireIllusion],
  ),
  jetBlackWorld2(
    'Jet Black World+',
    2,
    requirements: <UniqueSkill>[jetBlackWorld],
  ),
  stigmanizerFateGainUp(
    'Stigmanizer: Fate Gain ↑',
    3,
    requirements: <UniqueSkill>[stigmanizer],
  ),
  fateAlteration(
    'Fate Alteration',
    6,
    requirements: <UniqueSkill>[stigmanizer],
  ),
  badLadyScrambleMarbleBlood(
    'Bad Lady Scramble: Marble Blood',
    3,
    requirements: <UniqueSkill>[badLadyScramble],
  ),
  scarletWings2(
    'Scarlet Wings+',
    4,
    requirements: <UniqueSkill>[spearTheGungnirGougingPiercer, scarletWings],
  ),
  miserableFateInevitableTragedy(
    'Miserable Fate: Inevitable Tragedy',
    4,
    requirements: <UniqueSkill>[miserableFate],
  ),
  jetBlackWings2(
    'Jet Black Wings+',
    4,
    requirements: <UniqueSkill>[jetBlackWings, demonKingCradle],
  ),
  vampireIllusionVampireCalamity(
    'Vampire Illusion: Vampire Calamity',
    3,
    requirements: <UniqueSkill>[vampireIllusion],
  ),
  scarletFantasyland(
    'Scarlet Fantasyland',
    2,
    requirements: <UniqueSkill>[
      scarletGensokyo,
      vampirishNightNightOfEternity,
      scarletWorld2,
    ],
  ),
  spearTheGungnirSpearOfReturningMyth(
    'Spear the Gungnir: Spear of Returning Myth',
    5,
    requirements: <UniqueSkill>[spearTheGungnirGougingPiercer],
  ),
  demonKingCradleMpDrainAugment(
    'Demon King Cradle: MP Drain Augment',
    2,
    requirements: <UniqueSkill>[demonKingCradle],
  ),
  fateAlterationAbsoluteAlteration(
    'Fate Alteration: Absolute Alteration',
    3,
    requirements: <UniqueSkill>[
      jetBlackWorld2,
      stigmanizerFateGainUp,
      fateAlteration,
    ],
  ),
  // Sakuya skills
  inscribeRedSoul('Wound Sign "Inscribe Red Soul"', 3),
  lunaDial('Luna Dial', 1),
  misdirection('Sleight of Hand "Misdirection"', 3),
  clockCorpse('Illusionary Existence "Clock Corpse"', 3),
  twilightAssassin(
    'Twilight Assassin',
    3,
    requirements: <UniqueSkill>[lunaDial],
  ),
  noontimeIllusionist(
    'Noontime Illusionist',
    3,
    requirements: <UniqueSkill>[lunaDial],
  ),
  mysteriousJack('Time Sign "Mysterious Jack"', 3),
  misdirectionPowerDirection(
    'Misdirection: Power Direction',
    2,
    requirements: <UniqueSkill>[misdirection],
  ),
  knackOfTheRipper('Knack of the Ripper', 3),
  followUp('Follow-Up', 3, requirements: <UniqueSkill>[inscribeRedSoul]),
  soulSculpture(
    'Scarred Soul "Soul Sculpture"',
    4,
    requirements: <UniqueSkill>[inscribeRedSoul],
  ),
  lunaticNight('Lunatic Night', 3, requirements: <UniqueSkill>[lunaDial]),
  killingDoll(
    'Illusion Sign "Killing Doll"',
    4,
    requirements: <UniqueSkill>[misdirection],
  ),
  misdirectionMesmerizingMisdirection(
    'Misdirection: Mesmerizing Misdirection',
    2,
    requirements: <UniqueSkill>[misdirectionPowerDirection],
  ),
  jackTheLudoBile(
    'Jack the Ludo Bile',
    3,
    requirements: <UniqueSkill>[soulSculpture, clockCorpse],
  ),
  anotherMurder(
    'Another Murder',
    3,
    requirements: <UniqueSkill>[clockCorpse, twilightAssassin],
  ),
  closeUpMagic(
    'Close-Up Magic',
    2,
    requirements: <UniqueSkill>[noontimeIllusionist, mysteriousJack],
  ),
  misdirectionDoubleMisdirection(
    'Misdirection: Double Misdirection',
    2,
    requirements: <UniqueSkill>[misdirectionPowerDirection],
  ),
  followUp2('Follow-Up+', 2, requirements: <UniqueSkill>[followUp]),
  soulSculptureWoundedSoul(
    'Soul Sculpture: Wounded Soul',
    2,
    requirements: <UniqueSkill>[soulSculpture],
  ),
  lunaClock(
    'Illusionary Image "Luna Clock"',
    4,
    requirements: <UniqueSkill>[jackTheLudoBile, anotherMurder],
  ),
  phantomicNightMistKiller(
    'Buriallusion "Phantomic Night Mist Killer"',
    5,
    requirements: <UniqueSkill>[anotherMurder, lunaticNight],
  ),
  lunaticNightmare(
    'Lunatic Nightmare',
    2,
    requirements: <UniqueSkill>[lunaticNight],
  ),
  privateSquare(
    'Time Sign "Private Square"',
    5,
    requirements: <UniqueSkill>[lunaticNight, closeUpMagic],
  ),
  ambitiousJack(
    'Ambitious Jack',
    4,
    requirements: <UniqueSkill>[closeUpMagic, extraAttack],
  ),
  killingDollSerialKillingDoll(
    'Killing Doll: Serial Killing Doll',
    2,
    requirements: <UniqueSkill>[killingDoll],
  ),
  misdirectionMesmerizingMisdirection2(
    'Misdirection: Mesmerizing Misdirection+',
    2,
    requirements: <UniqueSkill>[misdirectionMesmerizingMisdirection],
  ),
  surpriseAttack2(
    'Surprise Attack+',
    2,
    requirements: <UniqueSkill>[surpriseAttack],
  ),
  jackTheLudoBile2(
    'Jack the Ludo Bile+',
    2,
    requirements: <UniqueSkill>[jackTheLudoBile],
  ),
  anotherMurder2(
    'Another Murder+',
    5,
    requirements: <UniqueSkill>[anotherMurder],
  ),
  timeParadox('Time Paradox', 3, requirements: <UniqueSkill>[lunaticNightmare]),
  forbiddenThirteenthHour(
    'Forbidden Thirteenth Hour',
    3,
    requirements: <UniqueSkill>[lunaticNightmare],
  ),
  closeUpMagic2(
    'Close-Up Magic+',
    2,
    requirements: <UniqueSkill>[closeUpMagic],
  ),
  knackOfTheRipper2(
    'Knack of the Ripper+',
    2,
    requirements: <UniqueSkill>[
      knackOfTheRipper,
      misdirectionDoubleMisdirection,
    ],
  ),
  soulSculptureStarvingSoul(
    'Soul Sculpture: Starving Soul',
    2,
    requirements: <UniqueSkill>[soulSculptureWoundedSoul],
  ),
  lunaClockFullMoonClock(
    'Luna Clock: Full-Moon Clock',
    3,
    requirements: <UniqueSkill>[lunaClock],
  ),
  phantomicNightMistKillerShadowLurkingInIllusions(
    'Phantomic Night Mist Killer: Shadow Lurking in Illusions',
    3,
    requirements: <UniqueSkill>[phantomicNightMistKiller],
  ),
  chronoDial('Chrono Dial', 2, requirements: <UniqueSkill>[lunaticNightmare]),
  privateSquareSakuyasWorld(
    "Private Square: Sakuya's World",
    2,
    requirements: <UniqueSkill>[privateSquare],
  ),
  ambitiousJackTpRefund(
    'Ambitious Jack: TP Refund',
    2,
    requirements: <UniqueSkill>[ambitiousJack],
  ),
  checkmaid(
    'Checkmaid',
    3,
    requirements: <UniqueSkill>[
      killingDollSerialKillingDoll,
      misdirectionMesmerizingMisdirection2,
    ],
  ),
  knackOfTheRipperShieldConversion(
    'Knack of the Ripper: Shield Conversion',
    2,
    requirements: <UniqueSkill>[knackOfTheRipper2],
  ),
  jackTheLudoBile3(
    'Jack the Ludo Bile++',
    3,
    requirements: <UniqueSkill>[
      soulSculptureStarvingSoul,
      jackTheLudoBile2,
      lunaClockFullMoonClock,
    ],
  ),
  timeParadox2('Time Paradox+', 5, requirements: <UniqueSkill>[timeParadox]),
  izayoiUndying(
    'Izayoi Undying',
    5,
    requirements: <UniqueSkill>[forbiddenThirteenthHour],
  ),
  extraAttack3(
    'Extra Attack++',
    5,
    requirements: <UniqueSkill>[ambitiousJackTpRefund, extraAttack2, checkmaid],
  ),
  // Junko skills
  purificationOfLife('Purification of Life', 3),
  purifyingWaves('Purifying Waves', 3),
  pureLightOfThePalm('Pure Light of the Palm', 3),
  antiPurifyingWaves('Anti-Purifying Waves', 3),
  purificationOfDeath('Purification of Death', 3),
  primordialDivineSpiritWorld(
    'Primordial Divine Spirit World',
    3,
    requirements: <UniqueSkill>[purificationOfLife],
  ),
  pureLightOfThePalmAntiPurificationSlay(
    'Pure Light of the Palm: Anti-Purification Slay',
    3,
    requirements: <UniqueSkill>[pureLightOfThePalm],
  ),
  purelyBulletHell('Pure Sign "Purely Bullet Hell"', 3),
  presentDayDivineSpiritWorld(
    'Present-Day Divine Spirit World',
    3,
    requirements: <UniqueSkill>[purificationOfDeath],
  ),
  purificationOfLifeTurnRequirementDown(
    'Purification of Life: Turn Requirement ↓',
    3,
    requirements: <UniqueSkill>[purificationOfLife],
  ),
  liliesOfMurderousIntent(
    'Lilies of Murderous Intent',
    3,
    requirements: <UniqueSkill>[purifyingWaves],
  ),
  pureLightOfThePalmAntiPurificationPotencyUp(
    'Pure Light of the Palm: Anti-Purification Potency ↑',
    3,
    requirements: <UniqueSkill>[pureLightOfThePalm],
  ),
  purelyBulletHellAntiPurificationPotencyUp(
    'Purely Bullet Hell: Anti-Purification Potency ↑',
    3,
    requirements: <UniqueSkill>[purelyBulletHell, antiPurifyingWaves],
  ),
  tremblingShiveringStar(
    'Trembling, Shivering Star',
    3,
    requirements: <UniqueSkill>[presentDayDivineSpiritWorld],
  ),
  purificationOfDeathRequirementsDown(
    'Purification of Death: Requirements ↓',
    3,
    requirements: <UniqueSkill>[purificationOfDeath],
  ),
  purificationOfLifeEffectUp(
    'Purification of Life: Effect ↑',
    3,
    requirements: <UniqueSkill>[purificationOfLife],
  ),
  liliesOfMurderousIntentAntiPurificationAffix(
    'Lilies of Murderous Intent: Anti-Purification Affix',
    3,
    requirements: <UniqueSkill>[liliesOfMurderousIntent],
  ),
  pureLightOfThePalmAntiPurificationSlay2(
    'Pure Light of the Palm: Anti-Purification Slay+',
    3,
    requirements: <UniqueSkill>[pureLightOfThePalmAntiPurificationSlay],
  ),
  purelyBulletHellComboBoost(
    'Purely Bullet Hell: Combo Boost',
    3,
    requirements: <UniqueSkill>[purelyBulletHell],
  ),
  tremblingShiveringStarAntiPurificationAffix(
    'Trembling, Shivering Star: Anti-Purification Affix',
    3,
    requirements: <UniqueSkill>[tremblingShiveringStar],
  ),
  purificationOfDeathEffectUp(
    'Purification of Death: Effect ↑',
    3,
    requirements: <UniqueSkill>[purificationOfDeath],
  ),
  primordialDivineSpiritWorld2(
    'Primordial Divine Spirit World+',
    3,
    requirements: <UniqueSkill>[primordialDivineSpiritWorld],
  ),
  purificationOfEarthenImpurity(
    'Purification of Earthen Impurity',
    3,
    requirements: <UniqueSkill>[
      primordialDivineSpiritWorld,
      liliesOfMurderousIntent,
    ],
  ),
  liliesOfMurderousIntentNtrResistDownAffix(
    'Lilies of Murderous Intent: NTR Resist ↓ Affix',
    3,
    requirements: <UniqueSkill>[liliesOfMurderousIntent],
  ),
  pureLightOfThePalmPurificationAugment(
    'Pure Light of the Palm: Purification Augment',
    3,
    requirements: <UniqueSkill>[pureLightOfThePalmAntiPurificationPotencyUp],
  ),
  pristineLunacy(
    'Pristine Lunacy',
    3,
    requirements: <UniqueSkill>[
      purelyBulletHellAntiPurificationPotencyUp,
      tremblingShiveringStarAntiPurificationAffix,
    ],
  ),
  presentDayDivineSpiritWorld2(
    'Present-Day Divine Spirit World+',
    3,
    requirements: <UniqueSkill>[presentDayDivineSpiritWorld],
  ),
  purificationOfLifeEffectUp2(
    'Purification of Life: Effect ↑+',
    3,
    requirements: <UniqueSkill>[purificationOfLifeEffectUp],
  ),
  liliesOfMurderousIntentAntiPurificationAffix2(
    'Lilies of Murderous Intent: Anti-Purification Affix+',
    3,
    requirements: <UniqueSkill>[liliesOfMurderousIntentAntiPurificationAffix],
  ),
  overflowingBlemishes(
    'Overflowing Blemishes',
    3,
    requirements: <UniqueSkill>[
      liliesOfMurderousIntentAntiPurificationAffix,
      pureLightOfThePalmAntiPurificationSlay2,
    ],
  ),
  purelyBulletHellComboBoost2(
    'Purely Bullet Hell: Combo Boost+',
    5,
    requirements: <UniqueSkill>[purelyBulletHellComboBoost],
  ),
  tremblingShiveringNightmare(
    'Trembling, Shivering Nightmare',
    3,
    requirements: <UniqueSkill>[tremblingShiveringStarAntiPurificationAffix],
  ),
  tremblingShiveringStarCldResistDownAffix(
    'Trembling, Shivering Star: CLD Resist ↓ Affix',
    3,
    requirements: <UniqueSkill>[tremblingShiveringStar],
  ),
  purificationOfDeathEffectUp2(
    'Purification of Death: Effect ↑+',
    3,
    requirements: <UniqueSkill>[purificationOfDeathEffectUp],
  ),
  purificationOfLifeTurnRequirementDown2(
    'Purification of Life: Turn Requirement ↓+',
    3,
    requirements: <UniqueSkill>[purificationOfLifeTurnRequirementDown],
  ),
  primordialDivineSpiritWorld3(
    'Primordial Divine Spirit World++',
    3,
    requirements: <UniqueSkill>[primordialDivineSpiritWorld2],
  ),
  purificationOfEarthenImpurityEffectUp(
    'Purification of Earthen Impurity: Effect ↑',
    3,
    requirements: <UniqueSkill>[purificationOfEarthenImpurity],
  ),
  liliesOfMurderousIntentDebuffBoost(
    'Lilies of Murderous Intent: Debuff Boost',
    3,
    requirements: <UniqueSkill>[
      liliesOfMurderousIntentNtrResistDownAffix,
      liliesOfMurderousIntentAntiPurificationAffix2,
    ],
  ),
  exceedinglyMajesticPureLight(
    'Exceedingly Majestic Pure Light',
    3,
    requirements: <UniqueSkill>[pureLightOfThePalmPurificationAugment],
  ),
  tremblingShiveringNightmareAntiPurificationCostDown(
    'Trembling, Shivering Nightmare: Anti-Purification Cost ↓',
    3,
    requirements: <UniqueSkill>[tremblingShiveringNightmare],
  ),
  tremblingShiveringStarAntiPurificationAffix2(
    'Trembling, Shivering Star: Anti-Purification Affix+',
    3,
    requirements: <UniqueSkill>[tremblingShiveringStarAntiPurificationAffix],
  ),
  presentDayDivineSpiritWorld3(
    'Present-Day Divine Spirit World++',
    3,
    requirements: <UniqueSkill>[presentDayDivineSpiritWorld2],
  ),
  purificationOfDeathRequirementsDown2(
    'Purification of Death: Requirements ↓+',
    3,
    requirements: <UniqueSkill>[purificationOfDeathRequirementsDown],
  ),
  grandPrimordialDivineSpiritWorld(
    'Grand Primordial Divine Spirit World',
    3,
    requirements: <UniqueSkill>[
      purificationOfLifeTurnRequirementDown2,
      primordialDivineSpiritWorld3,
      purificationOfLifeEffectUp2,
    ],
  ),
  exceedinglyMajesticPureLightPurificationRequirementDown(
    'Exceedingly Majestic Pure Light: Purification Requirement ↓',
    3,
    requirements: <UniqueSkill>[exceedinglyMajesticPureLight],
  ),
  exceedinglyMajesticPureLightAntiPurificationRequirementDown(
    'Exceedingly Majestic Pure Light: Anti-Purification Requirement ↓',
    3,
    requirements: <UniqueSkill>[exceedinglyMajesticPureLight],
  ),
  tremblingShiveringNightmarePureNightmare(
    'Trembling, Shivering Nightmare: Pure Nightmare',
    3,
    requirements: <UniqueSkill>[tremblingShiveringNightmare],
  ),
  grandPresentDayDivineSpiritWorld(
    'Grand Present-Day Divine Spirit World',
    3,
    requirements: <UniqueSkill>[
      presentDayDivineSpiritWorld3,
      purificationOfDeathRequirementsDown2,
      purificationOfDeathEffectUp2,
    ],
  ),
  // Hecatia skills
  goddessOfTheThreeRealms('Goddess of the Three Realms', 3),
  truePowerOfTheMoon(
    'True Power of the Moon',
    3,
    requirements: <UniqueSkill>[goddessOfTheThreeRealms],
  ),
  apolloReflectionMirror(
    'Moon "Apollo Reflection Mirror"',
    3,
    requirements: <UniqueSkill>[goddessOfTheThreeRealms],
  ),
  oumagatoki(
    'Otherworld "Oumagatoki"',
    3,
    requirements: <UniqueSkill>[goddessOfTheThreeRealms],
  ),
  truePowerOfTheOtherworlds(
    'True Power of the Otherworlds',
    3,
    requirements: <UniqueSkill>[goddessOfTheThreeRealms],
  ),
  goddessOfTheMoon('Goddess of the Moon', 3),
  apolloReflectionMirrorDefUpAugment(
    'Apollo Reflection Mirror: DEF ↑ Augment',
    3,
    requirements: <UniqueSkill>[apolloReflectionMirror],
  ),
  impurityWithinOnesBody(
    '''Earth "Impurity Within One's Body"''',
    3,
    requirements: <UniqueSkill>[goddessOfTheThreeRealms],
  ),
  threeRealmsShiftEarth('Three Realms Shift - Earth', 3),
  truePowerOfTheEarth(
    'True Power of the Earth',
    3,
    requirements: <UniqueSkill>[goddessOfTheThreeRealms],
  ),
  oumagatokiUnbuffedShotPowUp(
    'Oumagatoki: Unbuffed Shot POW ↑',
    3,
    requirements: <UniqueSkill>[oumagatoki],
  ),
  goddessOfTheOtherworlds('Goddess of the Otherworlds', 3),
  truePowerOfTheMoon2(
    'True Power of the Moon+',
    3,
    requirements: <UniqueSkill>[truePowerOfTheMoon],
  ),
  cosmicRadiation(
    'Moon "Cosmic Radiation"',
    3,
    requirements: <UniqueSkill>[apolloReflectionMirror],
  ),
  apolloReflectionMirrorDefUpSlay(
    'Apollo Reflection Mirror: DEF ↑ Slay',
    3,
    requirements: <UniqueSkill>[apolloReflectionMirror],
  ),
  impurityWithinOnesBodyPurificationToDamage(
    "Impurity Within One's Body: Purification to Damage",
    3,
    requirements: <UniqueSkill>[impurityWithinOnesBody],
  ),
  goddessOfTheEarth('Goddess of the Earth', 3),
  oumagatokiIllOmenedPower(
    'Oumagatoki: Ill-Omened Power',
    3,
    requirements: <UniqueSkill>[oumagatoki],
  ),
  hellsNonIdealDanmaku(
    '''Otherworld "Hell's Non-Ideal Danmaku"''',
    3,
    requirements: <UniqueSkill>[oumagatoki],
  ),
  truePowerOfTheOtherworlds2(
    'True Power of the Otherworlds+',
    3,
    requirements: <UniqueSkill>[truePowerOfTheOtherworlds],
  ),
  cosmicRadiationPowUpIfDefUp(
    'Cosmic Radiation: POW ↑ if DEF ↑',
    3,
    requirements: <UniqueSkill>[cosmicRadiation],
  ),
  impurityWithinOnesBodyPurificationGain(
    "Impurity Within One's Body: Purification Gain",
    3,
    requirements: <UniqueSkill>[impurityWithinOnesBodyPurificationToDamage],
  ),
  rainFallingInHell(
    'Earth "Rain Falling In Hell"',
    3,
    requirements: <UniqueSkill>[impurityWithinOnesBody],
  ),
  threeRealmsShiftEarth2(
    'Three Realms Shift - Earth+',
    3,
    requirements: <UniqueSkill>[threeRealmsShiftEarth],
  ),
  truePowerOfTheEarth2(
    'True Power of the Earth+',
    3,
    requirements: <UniqueSkill>[truePowerOfTheEarth],
  ),
  oumagatokiFocusedAttack(
    'Oumagatoki: Focused Attack',
    3,
    requirements: <UniqueSkill>[
      oumagatokiUnbuffedShotPowUp,
      oumagatokiIllOmenedPower,
    ],
  ),
  hellsNonIdealDanmakuEradicatingAttack(
    "Hell's Non-Ideal Danmaku: Eradicating Attack",
    3,
    requirements: <UniqueSkill>[hellsNonIdealDanmaku],
  ),
  hellsNonIdealDanmakuPowerOfHell(
    "Hell's Non-Ideal Danmaku: Power of Hell",
    3,
    requirements: <UniqueSkill>[hellsNonIdealDanmaku],
  ),
  truePowerOfTheMoon3(
    'True Power of the Moon++',
    3,
    requirements: <UniqueSkill>[truePowerOfTheMoon2],
  ),
  lunaticImpact(
    'Moon "Lunatic Impact"',
    3,
    requirements: <UniqueSkill>[cosmicRadiation],
  ),
  threeRealmsShiftMoon(
    'Three Realms Shift - Moon',
    3,
    requirements: <UniqueSkill>[
      cosmicRadiation,
      apolloReflectionMirrorDefUpSlay,
    ],
  ),
  rainFallingInHellPurificationElementAugment(
    'Rain Falling in Hell: Purification Element Augment',
    3,
    requirements: <UniqueSkill>[rainFallingInHell],
  ),
  theEarthsGrandRulerOfHell(
    "The Earth's Grand Ruler of Hell",
    3,
    requirements: <UniqueSkill>[goddessOfTheEarth],
  ),
  oumagatokiDream(
    'Otherworld "Oumagatoki -Dream-"',
    3,
    requirements: <UniqueSkill>[oumagatokiIllOmenedPower],
  ),
  hellsNonIdealDanmakuTrrSlay(
    "Hell's Non-Ideal Danmaku: TRR Slay",
    3,
    requirements: <UniqueSkill>[hellsNonIdealDanmaku],
  ),
  truePowerOfTheOtherworlds3(
    'True Power of the Otherworlds++',
    3,
    requirements: <UniqueSkill>[truePowerOfTheOtherworlds2],
  ),
  theMoonsGrandRulerOfHell(
    "The Moon's Grand Ruler of Hell",
    3,
    requirements: <UniqueSkill>[goddessOfTheMoon],
  ),
  lunaticImpactHellsMoonFall(
    "Lunatic Impact: Hell's Moon Fall",
    3,
    requirements: <UniqueSkill>[lunaticImpact],
  ),
  lunaticImpactBuffLossChanceDown(
    'Lunatic Impact: Buff Loss Chance ↓',
    3,
    requirements: <UniqueSkill>[lunaticImpact],
  ),
  threeRealmsShiftMoonTurnRestrictionRemoval(
    'Three Realms Shift - Moon: Turn Restriction Removal',
    3,
    requirements: <UniqueSkill>[threeRealmsShiftMoon],
  ),
  rainFallingInHellPurificationToDamage(
    'Rain Falling in Hell: Purification to Damage',
    3,
    requirements: <UniqueSkill>[rainFallingInHell],
  ),
  threeRealmsShiftEarth3(
    'Three Realms Shift - Earth++',
    3,
    requirements: <UniqueSkill>[threeRealmsShiftEarth2],
  ),
  truePowerOfTheEarth3(
    'True Power of the Earth++',
    3,
    requirements: <UniqueSkill>[truePowerOfTheEarth2],
  ),
  threeRealmsShiftOtherworlds(
    'Three Realms Shift - Otherworlds',
    3,
    requirements: <UniqueSkill>[oumagatokiFocusedAttack],
  ),
  oumagatokiDreamAilmentReductionSlay(
    'Oumagatoki -Dream-: Ailment Reduction+Slay',
    3,
    requirements: <UniqueSkill>[oumagatokiDream],
  ),
  theOtherworldsGrandRulerOfHell(
    "The Otherworlds' Grand Ruler of Hell",
    3,
    requirements: <UniqueSkill>[goddessOfTheOtherworlds],
  ),
  lunaticImpactTheMoonIsFalling(
    'Lunatic Impact: The Moon is Falling!',
    3,
    requirements: <UniqueSkill>[
      lunaticImpactHellsMoonFall,
      lunaticImpactBuffLossChanceDown,
    ],
  ),
  threeRealmsShiftMoonMoonsMysteries(
    "Three Realms Shift - Moon: Moon's Mysteries",
    3,
    requirements: <UniqueSkill>[
      lunaticImpactBuffLossChanceDown,
      threeRealmsShiftMoon,
    ],
  ),
  rainFallingInHell3nTurnBoost(
    'Rain Falling in Hell: 3n Turn Boost',
    3,
    requirements: <UniqueSkill>[rainFallingInHellPurificationToDamage],
  ),
  threeRealmsShiftEarth4(
    'Three Realms Shift - Earth+++',
    3,
    requirements: <UniqueSkill>[threeRealmsShiftEarth3],
  ),
  threeRealmsShiftEarthRealmBuffsUponRevival(
    'Three Realms Shift - Earth: Realm Buffs Upon Revival',
    3,
    requirements: <UniqueSkill>[threeRealmsShiftEarth3],
  ),
  threeRealmsShiftOtherworldsTurnRestrictionRemoval(
    'Three Realms Shift - Otherworlds: Turn Restriction Removal',
    3,
    requirements: <UniqueSkill>[threeRealmsShiftOtherworlds],
  ),
  threeRealmsShiftOtherworldsOtherworldsThreat(
    "Three Realms Shift - Otherworlds: Otherworlds' Threat",
    3,
    requirements: <UniqueSkill>[oumagatokiDream, threeRealmsShiftOtherworlds],
  ),
  oumagatokiDreamStatDownAffix(
    'Oumagatoki -Dream-: Stat ↓ Affix',
    3,
    requirements: <UniqueSkill>[oumagatokiDreamAilmentReductionSlay],
  ),
  // Youmu skills
  presentRealmSlash('Human Sign "Present Realm Slash"', 3),
  summonHalfPhantom('Summon Half-Phantom', 3),
  railwaySlash('Railway Slash', 3),
  focusDelayReductionHalfPhantomSummon(
    'Focus Delay Reduction & Half-Phantom Summon',
    3,
    requirements: <UniqueSkill>[summonHalfPhantom],
  ),
  summonHalfPhantomHalfPhantomGuardBuff(
    'Summon Half-Phantom: Half-Phantom Guard Buff',
    3,
    requirements: <UniqueSkill>[summonHalfPhantom],
  ),
  slashOfTheBuddhahoodOfFlora('Slash of the Buddhahood of Flora', 3),
  presentRealmSlashReturningSlash(
    'Present Realm Slash - Returning Slash',
    3,
    requirements: <UniqueSkill>[presentRealmSlash],
  ),
  railwaySlashFingerChopper(
    'Railway Slash: Finger Chopper',
    3,
    requirements: <UniqueSkill>[railwaySlash],
  ),
  godspeedKarmicWindSlash(
    'Hell God Sword "Godspeed Karmic Wind Slash"',
    4,
    requirements: <UniqueSkill>[railwaySlash],
  ),
  hakuroukensKoshirae("Hakurouken's Koshirae", 3),
  summonHalfPhantomPainSplit(
    'Summon Half-Phantom: Pain Split',
    3,
    requirements: <UniqueSkill>[summonHalfPhantom],
  ),
  slashOfTheEternalFuture(
    'Human Oni "Slash of the Eternal Future"',
    4,
    requirements: <UniqueSkill>[presentRealmSlashReturningSlash],
  ),
  presentRealmSlashReturningSlashFangCrush(
    'Present Realm Slash - Returning Slash: Fang Crush',
    3,
    requirements: <UniqueSkill>[
      presentRealmSlashReturningSlash,
      railwaySlashFingerChopper,
    ],
  ),
  godspeedKarmicWindSlashSpdEvaDownAffix(
    'Godspeed Karmic Wind Slash: SPD/EVA ↓ Affix',
    3,
    requirements: <UniqueSkill>[
      godspeedKarmicWindSlash,
      focusDelayReductionHalfPhantomSummon,
    ],
  ),
  mindsEyeWhichCutsBulletsFromAtopAWatchtower(
    "Mind's Eye Which Cuts Bullets From Atop a Watchtower",
    4,
    requirements: <UniqueSkill>[
      focusDelayReductionHalfPhantomSummon,
      hakuroukensKoshirae,
    ],
  ),
  halfPhantomHeadStart(
    'Half-Phantom Head-Start',
    3,
    requirements: <UniqueSkill>[summonHalfPhantom],
  ),
  irresoluteSoul(
    'Irresolute Soul',
    3,
    requirements: <UniqueSkill>[summonHalfPhantom],
  ),
  slashOfTheBuddhahoodOfFlora2(
    'Slash of the Buddhahood of Flora+',
    2,
    requirements: <UniqueSkill>[slashOfTheBuddhahoodOfFlora, managerOfGhosts],
  ),
  presentRealmSlashReturningSlash2(
    'Present Realm Slash - Returning Slash+',
    2,
    requirements: <UniqueSkill>[presentRealmSlashReturningSlash],
  ),
  petalScatteringFlash(
    'Sakura Sword "Petal-Scattering Flash"',
    3,
    requirements: <UniqueSkill>[godspeedKarmicWindSlash],
  ),
  focusRecovery(
    'Focus Recovery',
    2,
    requirements: <UniqueSkill>[godspeedKarmicWindSlashSpdEvaDownAffix],
  ),
  hakuroukensKoshirae2(
    "Hakurouken's Koshirae+",
    2,
    requirements: <UniqueSkill>[hakuroukensKoshirae],
  ),
  halfPhantomStock(
    'Half-Phantom Stock',
    3,
    requirements: <UniqueSkill>[irresoluteSoul],
  ),
  summonHalfPhantomHalfPhantomRecovery(
    'Summon Half-Phantom: Half-Phantom Recovery',
    2,
    requirements: <UniqueSkill>[summonHalfPhantomHalfPhantomGuardBuff],
  ),
  summonHalfPhantomHalfPhantomAtkBuff(
    'Summon Half-Phantom: Half-Phantom ATK Buff',
    2,
    requirements: <UniqueSkill>[summonHalfPhantomHalfPhantomGuardBuff],
  ),
  summonHalfPhantomOffensiveHalfPhantom(
    'Summon Half-Phantom: Offensive Half-Phantom',
    5,
    requirements: <UniqueSkill>[summonHalfPhantomPainSplit],
  ),
  slashOfTheEternalFutureArmChopper(
    'Slash of the Eternal Future: Arm Chopper',
    5,
    requirements: <UniqueSkill>[slashOfTheEternalFuture],
  ),
  presentRealmSlashReturningSlashFangCrush2(
    'Present Realm Slash - Returning Slash: Fang Crush+',
    2,
    requirements: <UniqueSkill>[presentRealmSlashReturningSlashFangCrush],
  ),
  focusDelayReduction2(
    'Focus Delay Reduction+',
    2,
    requirements: <UniqueSkill>[focusRecovery],
  ),
  godspeedKarmicWindSlashSpdEvaDownSlay(
    'Godspeed Karmic Wind Slash: SPD/EVA ↓ Slay',
    3,
    requirements: <UniqueSkill>[godspeedKarmicWindSlashSpdEvaDownAffix],
  ),
  mindsEyeWhichCutsBulletsFromAtopAWatchtower2(
    "Mind's Eye Which Cuts Bullets From Atop a Watchtower+",
    2,
    requirements: <UniqueSkill>[mindsEyeWhichCutsBulletsFromAtopAWatchtower],
  ),
  halfPhantomHeadStart2(
    'Half-Phantom Head-Start+',
    4,
    requirements: <UniqueSkill>[halfPhantomHeadStart],
  ),
  halfPhantomStock2(
    'Half-Phantom Stock+',
    3,
    requirements: <UniqueSkill>[halfPhantomStock],
  ),
  summonHalfPhantomHalfPhantomGuardBuff2(
    'Summon Half-Phantom: Half-Phantom Guard Buff+',
    2,
    requirements: <UniqueSkill>[summonHalfPhantomHalfPhantomGuardBuff],
  ),
  summonHalfPhantomPainSplit2(
    'Summon Half-Phantom: Pain Split+',
    2,
    requirements: <UniqueSkill>[summonHalfPhantomPainSplit],
  ),
  slashOfTheBuddhahoodOfFloraShieldConversion(
    'Slash of the Buddhahood of Flora: Shield Conversion',
    2,
    requirements: <UniqueSkill>[slashOfTheBuddhahoodOfFlora2],
  ),
  presentRealmSlashPursuingBlade(
    'Present Realm Slash: Pursuing Blade',
    3,
    requirements: <UniqueSkill>[presentRealmSlashReturningSlash2],
  ),
  presentRealmSlashLifeOrDeath(
    'Present Realm Slash: Life or Death',
    2,
    requirements: <UniqueSkill>[presentRealmSlashReturningSlash2],
  ),
  petalScatteringFlashHalfPhantomConsumptionChanceDown(
    'Petal-Scattering Flash: Half-Phantom Consumption Chance ↓',
    3,
    requirements: <UniqueSkill>[petalScatteringFlash],
  ),
  focusDamageDealtUpAugment(
    'Focus Damage Dealt ↑ Augment',
    2,
    requirements: <UniqueSkill>[focusRecovery],
  ),
  hakuroukensKoshirae3(
    "Hakurouken's Koshirae++",
    3,
    requirements: <UniqueSkill>[hakuroukensKoshirae2],
  ),
  irresoluteSoul2(
    'Irresolute Soul+',
    3,
    requirements: <UniqueSkill>[halfPhantomStock],
  ),
  summonHalfPhantomHalfPhantomRecovery2(
    'Summon Half-Phantom: Half-Phantom Recovery+',
    2,
    requirements: <UniqueSkill>[
      halfPhantomStock2,
      summonHalfPhantomHalfPhantomRecovery,
    ],
  ),
  summonHalfPhantomHalfPhantomAtkBuff2(
    'Summon Half-Phantom: Half-Phantom ATK Buff+',
    2,
    requirements: <UniqueSkill>[summonHalfPhantomHalfPhantomAtkBuff],
  ),
  summonHalfPhantomOffensiveHalfPhantom2(
    'Summon Half-Phantom: Offensive Half-Phantom+',
    4,
    requirements: <UniqueSkill>[summonHalfPhantomOffensiveHalfPhantom],
  ),
  presentRealmSlashFreePursuit(
    'Present Realm Slash: Free Pursuit',
    4,
    requirements: <UniqueSkill>[
      presentRealmSlashPursuingBlade,
      presentRealmSlashLifeOrDeath,
    ],
  ),
  hesitationSeveringSlashOfTheEternalFuture(
    'Hesitation Severing - Slash of the Eternal Future',
    4,
    requirements: <UniqueSkill>[
      slashOfTheEternalFuture,
      presentRealmSlashLifeOrDeath,
    ],
  ),
  mindsEyeWhichCutsBulletsFromAtopAWatchtower3(
    "Mind's Eye Which Cuts Bullets From Atop a Watchtower++",
    3,
    requirements: <UniqueSkill>[mindsEyeWhichCutsBulletsFromAtopAWatchtower2],
  ),
  halfPhantomStock3(
    'Half-Phantom Stock++',
    3,
    requirements: <UniqueSkill>[
      summonHalfPhantomHalfPhantomRecovery2,
      summonHalfPhantomHalfPhantomAtkBuff2,
    ],
  ),
  // Rumia skills
  moonlightRay('Moon Sign "Moonlight Ray"', 3),
  abilityToManipulateDarkness('Ability to Manipulate Darkness', 3),
  moonlightRayMagDownSlay(
    'Moonlight Ray: MAG ↓ Slay',
    2,
    requirements: <UniqueSkill>[moonlightRay],
  ),
  moonlightRayAccDownSlay(
    'Moonlight Ray: ACC ↓ Slay',
    2,
    requirements: <UniqueSkill>[moonlightRay],
  ),
  darkSideOfTheMoon('Darkness Sign "Dark Side of the Moon"', 3),
  nightBird(
    'Night Sign "Night Bird"',
    3,
    requirements: <UniqueSkill>[moonlightRayMagDownSlay],
  ),
  moonlightRayAccModifierUp(
    'Moonlight Ray: ACC Modifier ↑',
    2,
    requirements: <UniqueSkill>[
      moonlightRayMagDownSlay,
      moonlightRayAccDownSlay,
    ],
  ),
  gatheringTwilight(
    'Gathering Twilight',
    3,
    requirements: <UniqueSkill>[darkSideOfTheMoon],
  ),
  darkSideOfTheMoonAccDownAffix(
    'Dark Side of the Moon: ACC ↓ Affix',
    4,
    requirements: <UniqueSkill>[darkSideOfTheMoon],
  ),
  abilityToManipulateDarkness2(
    'Ability to Manipulate Darkness+',
    3,
    requirements: <UniqueSkill>[abilityToManipulateDarkness],
  ),
  youkaiTaste('Youkai Taste', 3),
  nightBirdGuardPierce(
    'Night Bird: Guard Pierce',
    3,
    requirements: <UniqueSkill>[nightBird],
  ),
  demarcation(
    'Darkness Sign "Demarcation"',
    3,
    requirements: <UniqueSkill>[moonlightRayAccDownSlay, gatheringTwilight],
  ),
  darkSideOfTheMoonTotalGuardPierce(
    'Dark Side of the Moon: Total Guard Pierce',
    3,
    requirements: <UniqueSkill>[darkSideOfTheMoonAccDownAffix],
  ),
  decimalSystemPose(
    'Decimal System Pose',
    3,
    requirements: <UniqueSkill>[darkSideOfTheMoonAccDownAffix],
  ),
  midnightBird(
    'Night Sign "Midnight Bird"',
    3,
    requirements: <UniqueSkill>[nightBird],
  ),
  nightBirdMagDownChanceUp(
    'Night Bird: MAG ↓ Chance ↑',
    3,
    requirements: <UniqueSkill>[nightBird],
  ),
  moonlightRayAccDownVampirize(
    'Moonlight Ray: ACC ↓ Vampirize',
    3,
    requirements: <UniqueSkill>[moonlightRayAccModifierUp],
  ),
  gatheringTwilight2(
    'Gathering Twilight+',
    2,
    requirements: <UniqueSkill>[gatheringTwilight],
  ),
  darkSideOfTheMoonAccDownBoost(
    'Dark Side of the Moon: ACC ↓ Boost',
    4,
    requirements: <UniqueSkill>[darkSideOfTheMoonAccDownAffix],
  ),
  abilityToManipulateDarkness3(
    'Ability to Manipulate Darkness++',
    3,
    requirements: <UniqueSkill>[abilityToManipulateDarkness2],
  ),
  youkaiTaste2('Youkai Taste+', 2, requirements: <UniqueSkill>[youkaiTaste]),
  midnightBird3nTurnBuff(
    'Midnight Bird: 3n Turn Buff',
    2,
    requirements: <UniqueSkill>[midnightBird],
  ),
  midnightBirdMagDownChanceUp(
    'Midnight Bird: MAG ↓ Chance ↑',
    3,
    requirements: <UniqueSkill>[midnightBird],
  ),
  dualMoonlightRay(
    'Twin Moons "Dual Moonlight Ray"',
    3,
    requirements: <UniqueSkill>[moonlightRayAccDownVampirize],
  ),
  demarcationDamageDealtUpAugment(
    'Demarcation: Damage Dealt ↑ Augment',
    3,
    requirements: <UniqueSkill>[demarcation],
  ),
  demarcationRecoveryAugment(
    'Demarcation: Recovery Augment',
    6,
    requirements: <UniqueSkill>[demarcation],
  ),
  darkSideOfTheMoonEvaUpAugment(
    'Dark Side of the Moon: EVA ↑ Augment',
    3,
    requirements: <UniqueSkill>[
      darkSideOfTheMoonTotalGuardPierce,
      darkSideOfTheMoonAccDownBoost,
    ],
  ),
  decimalSystemPose2(
    'Decimal System Pose+',
    3,
    requirements: <UniqueSkill>[decimalSystemPose],
  ),
  youkaiTasteShieldConversion(
    'Youkai Taste: Shield Conversion',
    2,
    requirements: <UniqueSkill>[youkaiTaste2],
  ),
  midnightBirdPersistentMagDownAffix(
    'Midnight Bird: Persistent MAG ↓ Affix',
    5,
    requirements: <UniqueSkill>[midnightBirdMagDownChanceUp],
  ),
  dualMoonlightRayMagAccDownSlay(
    'Dual Moonlight Ray: MAG/ACC ↓ Slay',
    2,
    requirements: <UniqueSkill>[dualMoonlightRay],
  ),
  dualMoonlightRayDebuffRequirementsDown(
    'Dual Moonlight Ray: Debuff Requirements ↓',
    3,
    requirements: <UniqueSkill>[dualMoonlightRay],
  ),
  demarcationDamageTakenDownAugment(
    'Demarcation: Damage Taken ↓ Augment',
    3,
    requirements: <UniqueSkill>[demarcationDamageDealtUpAugment],
  ),
  decideOfGenocide(
    'Twilight "Decide of Genocide"',
    3,
    requirements: <UniqueSkill>[
      gatheringTwilight2,
      darkSideOfTheMoonEvaUpAugment,
    ],
  ),
  darkSideOfTheMoonTurnCounterBoost(
    'Dark Side of the Moon: Turn Counter Boost',
    3,
    requirements: <UniqueSkill>[darkSideOfTheMoonAccDownBoost],
  ),
  midnightBirdPrerequisiteEasing(
    'Midnight Bird: Prerequisite Easing',
    3,
    requirements: <UniqueSkill>[midnightBirdPersistentMagDownAffix],
  ),
  dualMoonlightRayDebuffAmplification(
    'Dual Moonlight Ray: Debuff Amplification',
    4,
    requirements: <UniqueSkill>[
      dualMoonlightRayMagAccDownSlay,
      dualMoonlightRayDebuffRequirementsDown,
    ],
  ),
  demarcationRecoveryAugment2(
    'Demarcation: Recovery Augment+',
    5,
    requirements: <UniqueSkill>[
      demarcationDamageTakenDownAugment,
      demarcationRecoveryAugment,
    ],
  ),
  decideOfGenocideVampirizeAugment(
    'Decide of Genocide: Vampirize Augment',
    5,
    requirements: <UniqueSkill>[decideOfGenocide],
  ),
  wickedSaintsCross(
    "Wicked Saint's Cross",
    5,
    requirements: <UniqueSkill>[decimalSystemPose2],
  ),
  // Kogasa skills
  karakasaSurprisingFlash('Halo "Karakasa Surprising Flash"', 3),
  enduringHeart('Enduring Heart', 3),
  aRainyNightsGhostStory('''Rain Sign "A Rainy Night's Ghost Story"''', 3),
  carefree('Carefree', 3, requirements: <UniqueSkill>[karakasaSurprisingFlash]),
  astoundingKarakasaObake('Astounding Karakasa Obake', 3),
  resentfulKarakasaObake('Resentful Karakasa Obake', 5),
  aRainyNightsGhostStoryTrrChanceUp(
    "A Rainy Night's Ghost Story: TRR Chance ↑",
    3,
    requirements: <UniqueSkill>[aRainyNightsGhostStory],
  ),
  superWaterRepellingBoneDryMonster(
    'Super Water-Repelling Bone-Dry Monster',
    3,
  ),
  karakasaSurprisingFlashTrrSlay(
    'Karakasa Surprising Flash: TRR Slay',
    2,
    requirements: <UniqueSkill>[karakasaSurprisingFlash],
  ),
  lightlyFallingLargeRaindrops(
    'Umbrella Sign "Lightly Falling Large Raindrops"',
    3,
    requirements: <UniqueSkill>[enduringHeart],
  ),
  undiscouragedKarakasaObake(
    'Undiscouraged Karakasa Obake',
    2,
    requirements: <UniqueSkill>[resentfulKarakasaObake],
  ),
  frighteningKarakasaObake(
    'Frightening Karakasa Obake',
    2,
    requirements: <UniqueSkill>[resentfulKarakasaObake],
  ),
  karakasaSurprisingFlashTrrAidsShkChance(
    'Karakasa Surprising Flash: TRR Aids SHK Chance',
    2,
    requirements: <UniqueSkill>[karakasaSurprisingFlashTrrSlay],
  ),
  generousKarakasaObake(
    'Generous Karakasa Obake',
    3,
    requirements: <UniqueSkill>[astoundingKarakasaObake],
  ),
  lightlyFallingLargeRaindropsTearsOfSadness(
    'Lightly Falling Large Raindrops: Tears of Sadness',
    3,
    requirements: <UniqueSkill>[lightlyFallingLargeRaindrops],
  ),
  oneLeggedComebacker('One-Legged Comebacker', 4),
  aRainyNightsGhostStorySilMndDownSlay(
    "A Rainy Night's Ghost Story: SIL/MND ↓ Slay",
    2,
    requirements: <UniqueSkill>[aRainyNightsGhostStoryTrrChanceUp],
  ),
  generousBoneDryMonster(
    'Generous Bone-Dry Monster',
    3,
    requirements: <UniqueSkill>[superWaterRepellingBoneDryMonster],
  ),
  troubledForgottenItem(
    'Troubled Forgotten Item',
    3,
    requirements: <UniqueSkill>[carefree],
  ),
  karakasaSurprisingFlashTrrChanceUp(
    'Karakasa Surprising Flash: TRR Chance ↑',
    2,
    requirements: <UniqueSkill>[karakasaSurprisingFlashTrrSlay],
  ),
  astoundingKarakasaObake2(
    'Astounding Karakasa Obake+',
    3,
    requirements: <UniqueSkill>[astoundingKarakasaObake],
  ),
  enduringHeart2(
    'Enduring Heart+',
    2,
    requirements: <UniqueSkill>[enduringHeart],
  ),
  undiscouragedTrrChanceUp(
    'Undiscouraged TRR Chance ↑',
    2,
    requirements: <UniqueSkill>[
      lightlyFallingLargeRaindrops,
      undiscouragedKarakasaObake,
    ],
  ),
  undiscouragedDamageTakenDown(
    'Undiscouraged Damage Taken ↓',
    4,
    requirements: <UniqueSkill>[undiscouragedKarakasaObake],
  ),
  frighteningDamageDealtUp(
    'Frightening Damage Dealt ↑',
    4,
    requirements: <UniqueSkill>[frighteningKarakasaObake],
  ),
  aForgottenUmbrellasNightTrain(
    '''Monster Sign "A Forgotten Umbrella's Night Train"''',
    4,
    requirements: <UniqueSkill>[
      frighteningKarakasaObake,
      aRainyNightsGhostStoryTrrChanceUp,
    ],
  ),
  superWaterRepellingBoneDryMonster2(
    'Super Water-Repelling Bone-Dry Monster+',
    3,
    requirements: <UniqueSkill>[superWaterRepellingBoneDryMonster],
  ),
  carefree2('Carefree+', 4, requirements: <UniqueSkill>[carefree]),
  generousKarakasaObake2(
    'Generous Karakasa Obake+',
    3,
    requirements: <UniqueSkill>[
      astoundingKarakasaObake2,
      enduringHeart2,
      generousKarakasaObake,
    ],
  ),
  overTheRainbow(
    'Rainbow Sign "Over the Rainbow"',
    4,
    requirements: <UniqueSkill>[
      undiscouragedTrrChanceUp,
      undiscouragedDamageTakenDown,
    ],
  ),
  oneLeggedComebacker2(
    'One-Legged Comebacker+',
    2,
    requirements: <UniqueSkill>[
      undiscouragedDamageTakenDown,
      frighteningDamageDealtUp,
      oneLeggedComebacker,
    ],
  ),
  frighteningSerialKarakasaObake(
    'Frightening Serial Karakasa Obake',
    2,
    requirements: <UniqueSkill>[
      frighteningDamageDealtUp,
      aForgottenUmbrellasNightTrain,
    ],
  ),
  aRainyNightsGhostStoryTrrChanceUp2(
    "A Rainy Night's Ghost Story: TRR Chance ↑+",
    4,
    requirements: <UniqueSkill>[aRainyNightsGhostStorySilMndDownSlay],
  ),
  generousBoneDryMonster2(
    'Generous Bone-Dry Monster+',
    3,
    requirements: <UniqueSkill>[
      justHitHarder,
      generousBoneDryMonster,
      superWaterRepellingBoneDryMonster2,
    ],
  ),
  troubledForgottenItem2(
    'Troubled Forgotten Item+',
    3,
    requirements: <UniqueSkill>[troubledForgottenItem],
  ),
  astoundingKarakasaObake3(
    'Astounding Karakasa Obake++',
    3,
    requirements: <UniqueSkill>[astoundingKarakasaObake2],
  ),
  guerrillaTyphoon(
    'Surprising Rain "Guerrilla Typhoon"',
    4,
    requirements: <UniqueSkill>[enduringHeart2, undiscouragedTrrChanceUp],
  ),
  aForgottenUmbrellasNightTrainMultiCarGhostTrain(
    "A Forgotten Umbrella's Night Train: Multi-Car Ghost Train",
    4,
    requirements: <UniqueSkill>[aForgottenUmbrellasNightTrain],
  ),
  justHitHarderDrkPierce(
    'Just Hit Harder: DRK Pierce',
    3,
    requirements: <UniqueSkill>[justHitHarder],
  ),
  superWaterRepellingBoneDryMonster3(
    'Super Water-Repelling Bone-Dry Monster++',
    3,
    requirements: <UniqueSkill>[superWaterRepellingBoneDryMonster2],
  ),
  generousKarakasaObake3(
    'Generous Karakasa Obake++',
    3,
    requirements: <UniqueSkill>[
      astoundingKarakasaObake3,
      generousKarakasaObake2,
    ],
  ),
  guerrillaTyphoonLargeScaleGuerrillaTyphoon(
    'Guerrilla Typhoon: Large-Scale Guerrilla Typhoon',
    3,
    requirements: <UniqueSkill>[guerrillaTyphoon],
  ),
  overTheRainbowRainbowOfTears(
    'Over the Rainbow: Rainbow of Tears',
    4,
    requirements: <UniqueSkill>[overTheRainbow],
  ),
  fearfulOneLeggedBattingStance(
    'Fearful One-Legged Batting Stance',
    2,
    requirements: <UniqueSkill>[oneLeggedComebacker2],
  ),
  aForgottenUmbrellasNightTrainGhostSleeperExpress(
    "A Forgotten Umbrella's Night Train: Ghost Sleeper Express",
    4,
    requirements: <UniqueSkill>[
      frighteningSerialKarakasaObake,
      aForgottenUmbrellasNightTrainMultiCarGhostTrain,
    ],
  ),
  generousBoneDryMonster3(
    'Generous Bone-Dry Monster++',
    3,
    requirements: <UniqueSkill>[
      generousBoneDryMonster2,
      superWaterRepellingBoneDryMonster3,
    ],
  ),
  // Reisen skills
  wideAreaMindModulation('Wide-Area Mind Modulation', 4),
  mindBomb('Mind Bomb', 3),
  lunaWave('Wave Sign "Luna Wave"', 3),
  redEyesOfLunacy(
    'Red Eyes of Lunacy',
    2,
    requirements: <UniqueSkill>[wideAreaMindModulation],
  ),
  mindBombAilmentSlay(
    'Mind Bomb: Ailment Slay',
    2,
    requirements: <UniqueSkill>[mindBomb],
  ),
  magicWavelengthDisplacement('Magic Wavelength Displacement', 3),
  lunaWaveMndDownSlay(
    'Luna Wave: MND ↓ Slay',
    2,
    requirements: <UniqueSkill>[lunaWave],
  ),
  demotivation('Weak Heart "Demotivation"', 3),
  wideAreaMindModulationEffectUp(
    'Wide-Area Mind Modulation: Effect ↑',
    4,
    requirements: <UniqueSkill>[wideAreaMindModulation],
  ),
  depthsOfLunacy(
    'Depths of Lunacy',
    3,
    requirements: <UniqueSkill>[redEyesOfLunacy],
  ),
  mindBombShkGrantsDamageTakenDown(
    'Mind Bomb: SHK Grants Damage Taken ↓',
    2,
    requirements: <UniqueSkill>[mindBomb],
  ),
  lunaWaveMndDownChanceUp(
    'Luna Wave: MND ↓ Chance ↑',
    3,
    requirements: <UniqueSkill>[lunaWave],
  ),
  demotivationForcedWryAffix(
    'Demotivation: Forced WRY Affix',
    3,
    requirements: <UniqueSkill>[demotivation],
  ),
  peerlessPatriotsElixir(
    '''Life Elixir "Peerless Patriot's Elixir"''',
    3,
    requirements: <UniqueSkill>[redEyesOfLunacy],
  ),
  honedLunacy('Honed Lunacy', 3, requirements: <UniqueSkill>[redEyesOfLunacy]),
  mindStarmine(
    'Illusion Bomb "Mind Starmine"',
    4,
    requirements: <UniqueSkill>[mindBombShkGrantsDamageTakenDown],
  ),
  magicWavelengthDisplacement2(
    'Magic Wavelength Displacement+',
    2,
    requirements: <UniqueSkill>[magicWavelengthDisplacement],
  ),
  lunaticRedEyes(
    'Lunatic Red Eyes',
    4,
    requirements: <UniqueSkill>[lunaWaveMndDownChanceUp],
  ),
  demotivationMotivationKiller(
    'Demotivation: Motivation Killer',
    3,
    requirements: <UniqueSkill>[demotivation],
  ),
  discarder(
    'Empty Heart "Discarder"',
    4,
    requirements: <UniqueSkill>[
      demotivationForcedWryAffix,
      wideAreaMindModulationEffectUp,
      depthsOfLunacy,
    ],
  ),
  lunaticRedMoon(
    'Lunatic Red Moon',
    2,
    requirements: <UniqueSkill>[depthsOfLunacy],
  ),
  peerlessPatriotsElixirDelayDown(
    "Peerless Patriot's Elixir: Delay ↓",
    3,
    requirements: <UniqueSkill>[peerlessPatriotsElixir],
  ),
  mindStarmineRedEyesShkBoost(
    'Mind Starmine: Red Eyes SHK Boost',
    3,
    requirements: <UniqueSkill>[mindStarmine],
  ),
  lunaticRedEyesRedEyesTrrAffix(
    'Lunatic Red Eyes: Red Eyes TRR Affix',
    3,
    requirements: <UniqueSkill>[lunaticRedEyes],
  ),
  lunaticRedEyesRedEyesSilAffix(
    'Lunatic Red Eyes: Red Eyes SIL Affix',
    3,
    requirements: <UniqueSkill>[lunaticRedEyes],
  ),
  discarderWrySlay(
    'Discarder: WRY Slay',
    2,
    requirements: <UniqueSkill>[discarder],
  ),
  infraredMoon(
    'Farsight "Infrared Moon"',
    4,
    requirements: <UniqueSkill>[lunaticRedMoon],
  ),
  peerlessPatriotsElixirPeerlessPatriot(
    "Peerless Patriot's Elixir: Peerless Patriot...?",
    1,
    requirements: <UniqueSkill>[peerlessPatriotsElixir],
  ),
  honedLunacy2(
    'Honed Lunacy+',
    3,
    requirements: <UniqueSkill>[honedLunacy, peopleOfTheMoon],
  ),
  mindStarmineMndDownSlay(
    'Mind Starmine: MND ↓ Slay',
    2,
    requirements: <UniqueSkill>[mindStarmine],
  ),
  mindStarmineShkDelayDown(
    'Mind Starmine: SHK Delay ↓',
    2,
    requirements: <UniqueSkill>[mindStarmineRedEyesShkBoost],
  ),
  magicWavelengthDisplacementBoostConversion(
    'Magic Wavelength Displacement: Boost Conversion',
    2,
    requirements: <UniqueSkill>[magicWavelengthDisplacement2],
  ),
  lunaticRedEyesPersistentMndDownAffix(
    'Lunatic Red Eyes: Persistent MND ↓ Affix',
    5,
    requirements: <UniqueSkill>[lunaticRedEyes],
  ),
  discarderRedEyesInflictionBoost(
    'Discarder: Red Eyes Infliction Boost',
    2,
    requirements: <UniqueSkill>[discarderWrySlay],
  ),
  infraredMoonTpRefund(
    'Infrared Moon: TP Refund',
    3,
    requirements: <UniqueSkill>[infraredMoon],
  ),
  lunaticBlast(
    'Red Eyes "Lunatic Blast"',
    5,
    requirements: <UniqueSkill>[
      lunaticRedMoon,
      peerlessPatriotsElixirPeerlessPatriot,
    ],
  ),
  peerlessPatriotsElixirDelayDown2(
    "Peerless Patriot's Elixir: Delay ↓+",
    2,
    requirements: <UniqueSkill>[peerlessPatriotsElixirDelayDown],
  ),
  mindStarmineShkSlay(
    'Mind Starmine: SHK Slay',
    2,
    requirements: <UniqueSkill>[mindStarmineRedEyesShkBoost],
  ),
  lunaticRedEyesTrrSilSlay(
    'Lunatic Red Eyes: TRR/SIL Slay',
    2,
    requirements: <UniqueSkill>[lunaticRedEyesRedEyesSilAffix],
  ),
  invisibleFullMoon(
    'Spread Sign "Invisible Full Moon"',
    5,
    requirements: <UniqueSkill>[infraredMoonTpRefund],
  ),
  lunaticRedMoon2(
    'Lunatic Red Moon+',
    3,
    requirements: <UniqueSkill>[lunaticBlast],
  ),
  peerlessPatriotsElixirPeerlessPatriotExplosion(
    "Peerless Patriot's Elixir: Peerless Patriot Explosion",
    4,
    requirements: <UniqueSkill>[peerlessPatriotsElixirPeerlessPatriot],
  ),
  // Rin skills
  vengefulSpiritFerocity(
    'Vengeful Spirit Ferocity',
    2,
    requirements: <UniqueSkill>[summonVengefulSpirit],
  ),
  summonVengefulSpirit('Summon Vengeful Spirit', 3),
  preemptiveNecromancy(
    'Preemptive Necromancy',
    4,
    requirements: <UniqueSkill>[summonVengefulSpirit],
  ),
  necrophobiasMelancholy(
    "Necrophobia's Melancholy",
    3,
    requirements: <UniqueSkill>[summonVengefulSpirit],
  ),
  vengefulCatSpiritsErraticStep(
    '''Cat Sign "Vengeful Cat Spirit's Erratic Step"''',
    3,
    requirements: <UniqueSkill>[summonVengefulSpirit],
  ),
  battlefieldNecromancy(
    'Battlefield Necromancy',
    3,
    requirements: <UniqueSkill>[preemptiveNecromancy],
  ),
  vengefulSpiritExacerbation(
    'Vengeful Spirit Exacerbation',
    3,
    requirements: <UniqueSkill>[vengefulSpiritFerocity],
  ),
  vengefulSpiritsTenfoldBinding(
    "Vengeful Spirits' Tenfold Binding",
    3,
    requirements: <UniqueSkill>[necrophobiasMelancholy],
  ),
  absorbVengefulSpirit(
    'Absorb Vengeful Spirit',
    5,
    requirements: <UniqueSkill>[necrophobiasMelancholy],
  ),
  vengefulCannibalSpirit(
    'Corpse Spirit "Vengeful Cannibal Spirit"',
    3,
    requirements: <UniqueSkill>[summonVengefulSpirit],
  ),
  vengefulCatSpiritsErraticStepDelayDown(
    "Vengeful Cat Spirit's Erratic Step: Delay ↓",
    2,
    requirements: <UniqueSkill>[vengefulCatSpiritsErraticStep],
  ),
  vengefulSpiritControl(
    'Vengeful Spirit Control',
    2,
    requirements: <UniqueSkill>[vengefulSpiritFerocity],
  ),
  growingGrudge(
    'Growing Grudge',
    4,
    requirements: <UniqueSkill>[vengefulSpiritExacerbation],
  ),
  vengefulSpiritEnduranceUp(
    'Vengeful Spirit Endurance ↑',
    3,
    requirements: <UniqueSkill>[vengefulSpiritFerocity],
  ),
  vengefulCannibalSpiritDefDownAffix(
    'Vengeful Cannibal Spirit: DEF ↓ Affix',
    2,
    requirements: <UniqueSkill>[vengefulCannibalSpirit],
  ),
  vengefulCatSpiritsChaoticStep(
    '''Cat Sign "Vengeful Cat Spirit's Chaotic Step"''',
    3,
    requirements: <UniqueSkill>[vengefulCatSpiritsErraticStep],
  ),
  preemptiveNecromancyChanceUp(
    'Preemptive Necromancy: Chance ↑',
    1,
    requirements: <UniqueSkill>[preemptiveNecromancy],
  ),
  vengefulSpiritsUponWry(
    'Vengeful Spirits Upon WRY',
    2,
    requirements: <UniqueSkill>[battlefieldNecromancy],
  ),
  grudgePower(
    'Grudge Power',
    4,
    requirements: <UniqueSkill>[battlefieldNecromancy],
  ),
  vengefulSpiritFerocity2(
    'Vengeful Spirit Ferocity+',
    2,
    requirements: <UniqueSkill>[vengefulSpiritFerocity],
  ),
  blazingWheel(
    'Youkai "Blazing Wheel"',
    3,
    requirements: <UniqueSkill>[vengefulSpiritsTenfoldBinding],
  ),
  necrophobiasMelancholyInflictionChanceUp(
    "Necrophobia's Melancholy: Infliction Chance ↑",
    3,
    requirements: <UniqueSkill>[necrophobiasMelancholy],
  ),
  absorbVengefulSpiritSelfAllUpAugment(
    'Absorb Vengeful Spirit: Self All ↑ Augment',
    3,
    requirements: <UniqueSkill>[absorbVengefulSpirit],
  ),
  vengefulCannibalSpiritFearsomeSpirit(
    'Vengeful Cannibal Spirit: Fearsome Spirit',
    2,
    requirements: <UniqueSkill>[vengefulCannibalSpirit],
  ),
  vengefulSpiritStock(
    'Vengeful Spirit Stock',
    4,
    requirements: <UniqueSkill>[vengefulCatSpiritsChaoticStep],
  ),
  preemptiveDoubleNecromancy(
    'Preemptive Double Necromancy',
    4,
    requirements: <UniqueSkill>[preemptiveNecromancyChanceUp],
  ),
  battlefieldNecromancy2(
    'Battlefield Necromancy+',
    2,
    requirements: <UniqueSkill>[grudgePower],
  ),
  vengefulSpiritControl2(
    'Vengeful Spirit Control+',
    3,
    requirements: <UniqueSkill>[vengefulSpiritControl],
  ),
  grudgeAmplification(
    'Grudge Amplification',
    2,
    requirements: <UniqueSkill>[growingGrudge],
  ),
  vengefulSpiritRecovery(
    'Vengeful Spirit Recovery',
    2,
    requirements: <UniqueSkill>[vengefulSpiritEnduranceUp],
  ),
  vengefulSpiritsTenfoldBindingInflictionChanceUp(
    "Vengeful Spirits' Tenfold Binding: Infliction Chance ↑",
    3,
    requirements: <UniqueSkill>[vengefulSpiritsTenfoldBinding],
  ),
  rekindlingOfDeadAshes(
    'Rekindling of Dead Ashes',
    5,
    requirements: <UniqueSkill>[
      necrophobiasMelancholyInflictionChanceUp,
      absorbVengefulSpiritSelfAllUpAugment,
    ],
  ),
  absorbVengefulSpiritRecoveryUp(
    'Absorb Vengeful Spirit: Recovery ↑',
    2,
    requirements: <UniqueSkill>[absorbVengefulSpiritSelfAllUpAugment],
  ),
  summonVengefulSpiritEfficientSummoning(
    'Summon Vengeful Spirit: Efficient Summoning',
    2,
    requirements: <UniqueSkill>[
      vengefulCannibalSpiritFearsomeSpirit,
      vengefulCatSpiritsChaoticStep,
    ],
  ),
  vengefulSpiritStock2(
    'Vengeful Spirit Stock+',
    2,
    requirements: <UniqueSkill>[vengefulSpiritStock],
  ),
  longRangeNecromancy(
    'Long-Range Necromancy',
    2,
    requirements: <UniqueSkill>[preemptiveDoubleNecromancy],
  ),
  grudgePower2(
    'Grudge Power+',
    3,
    requirements: <UniqueSkill>[vengefulSpiritsUponWry, grudgePower],
  ),
  necrocarnival(
    'Necrocarnival',
    5,
    requirements: <UniqueSkill>[battlefieldNecromancy2],
  ),
  vengefulSpiritBomb(
    'Vengeful Spirit Bomb',
    3,
    requirements: <UniqueSkill>[grudgeAmplification],
  ),
  vengefulSpiritDamageReduction(
    'Vengeful Spirit Damage Reduction',
    3,
    requirements: <UniqueSkill>[vengefulSpiritFerocity2],
  ),
  dazzlingHellfireWheel(
    'Youkai "Dazzling Hellfire Wheel"',
    4,
    requirements: <UniqueSkill>[blazingWheel],
  ),
  absorbVengefulSpiritSelfAllUpAugment2(
    'Absorb Vengeful Spirit: Self All ↑ Augment+',
    2,
    requirements: <UniqueSkill>[absorbVengefulSpiritSelfAllUpAugment],
  ),
  vengefulCannibalSpiritFearsomeSpirit2(
    'Vengeful Cannibal Spirit: Fearsome Spirit+',
    2,
    requirements: <UniqueSkill>[vengefulCannibalSpiritFearsomeSpirit],
  ),
  vengefulSpiritStock3(
    'Vengeful Spirit Stock++',
    3,
    requirements: <UniqueSkill>[vengefulSpiritStock2],
  ),
  necromaster(
    'Necromaster',
    4,
    requirements: <UniqueSkill>[battlefieldNecromancy2],
  ),
  necrocarnivalTurnConversion(
    'Necrocarnival: Turn Conversion',
    3,
    requirements: <UniqueSkill>[necrocarnival],
  ),
  vengefulSpiritDamageReduction2(
    'Vengeful Spirit Damage Reduction+',
    2,
    requirements: <UniqueSkill>[vengefulSpiritDamageReduction],
  ),
  dazzlingHellfireWheelKurumazakiExecution(
    'Dazzling Hellfire Wheel: Kurumazaki Execution',
    2,
    requirements: <UniqueSkill>[dazzlingHellfireWheel],
  ),
  dazzlingHellfireWheelElementAugment(
    'Dazzling Hellfire Wheel: Element Augment',
    3,
    requirements: <UniqueSkill>[dazzlingHellfireWheel],
  ),
  rekindlingOfDeadAshes2(
    'Rekindling of Dead Ashes+',
    5,
    requirements: <UniqueSkill>[
      vengefulSpiritsTenfoldBindingInflictionChanceUp,
      rekindlingOfDeadAshes,
      absorbVengefulSpiritSelfAllUpAugment2,
    ],
  ),
  grudgeTank(
    'Grudge Tank',
    4,
    requirements: <UniqueSkill>[vengefulSpiritStock2],
  ),
  necrocarnivalNecroparadise(
    'Necrocarnival: Necroparadise!',
    4,
    requirements: <UniqueSkill>[necrocarnival],
  ),
  // Kasen skills
  summonGreatTigerHouso(
    'Summon Great Tiger Houso',
    2,
    requirements: <UniqueSkill>[masterOfEagleAndTiger],
  ),
  masterOfEagleAndTiger('Master of Eagle and Tiger', 5),
  summonSeaEagleKanda(
    'Summon Sea Eagle Kanda',
    2,
    requirements: <UniqueSkill>[masterOfEagleAndTiger],
  ),
  abilityToGuideAnimals('Ability to Guide Animals', 3),
  seaEaglesTalons(
    "Sea Eagle's Talons",
    3,
    requirements: <UniqueSkill>[summonSeaEagleKanda],
  ),
  hiddenTigersFangs(
    "Hidden Tiger's Fangs",
    3,
    requirements: <UniqueSkill>[summonGreatTigerHouso],
  ),
  bondWithHouso(
    'Bond with Houso',
    3,
    requirements: <UniqueSkill>[summonGreatTigerHouso],
  ),
  inescapableMonkeysPaw(
    "Inescapable Monkey's Paw",
    3,
    requirements: <UniqueSkill>[abilityToGuideAnimals],
  ),
  hermitsBreath("Hermit's Breath", 4, requirements: <UniqueSkill>[adversity]),
  bondWithKanda(
    'Bond with Kanda',
    3,
    requirements: <UniqueSkill>[summonSeaEagleKanda],
  ),
  seaEaglesTalons2(
    "Sea Eagle's Talons: POW ↑",
    2,
    requirements: <UniqueSkill>[seaEaglesTalons],
  ),
  hiddenTigersFangsFierceAttack(
    "Hidden Tiger's Fangs: Fierce Attack",
    2,
    requirements: <UniqueSkill>[hiddenTigersFangs],
  ),
  housosLove("Houso's Love", 2, requirements: <UniqueSkill>[bondWithHouso]),
  housosBreath(
    "Houso's Breath",
    3,
    requirements: <UniqueSkill>[bondWithHouso, abilityToGuideAnimals],
  ),
  abilityToGuideAnimals2(
    'Ability to Guide Animals+',
    2,
    requirements: <UniqueSkill>[abilityToGuideAnimals],
  ),
  hermitWhoLeadsTheGreatTiger(
    'Hermit Who Leads the Great Tiger',
    3,
    requirements: <UniqueSkill>[inescapableMonkeysPaw, masterOfEagleAndTiger],
  ),
  hermitWhoLeadsTheSeaEagle(
    'Hermit Who Leads the Sea Eagle',
    3,
    requirements: <UniqueSkill>[masterOfEagleAndTiger, hermitsBreath],
  ),
  kandasPower(
    "Kanda's Power",
    3,
    requirements: <UniqueSkill>[adversity, bondWithKanda],
  ),
  kandasLove("Kanda's Love", 2, requirements: <UniqueSkill>[bondWithKanda]),
  greatTigersStrength(
    "Great Tiger's Strength",
    3,
    requirements: <UniqueSkill>[housosLove],
  ),
  inescapableMonkeysPawHousoStandbyBoost(
    "Inescapable Monkey's Paw: Houso Standby Boost",
    2,
    requirements: <UniqueSkill>[inescapableMonkeysPaw],
  ),
  eagleAndTigersDivineProtection(
    "Eagle and Tiger's Divine Protection",
    3,
    requirements: <UniqueSkill>[masterOfEagleAndTiger],
  ),
  hermitsBreathKandaStandbyBoost(
    "Hermit's Breath: Kanda Standby Boost",
    3,
    requirements: <UniqueSkill>[hermitsBreath],
  ),
  seaEaglesSafeguarding(
    "Sea Eagle's Safeguarding",
    6,
    requirements: <UniqueSkill>[kandasLove],
  ),
  seaEaglesAssault(
    "Sea Eagle's Assault",
    4,
    requirements: <UniqueSkill>[seaEaglesTalons],
  ),
  grandTigersRoar(
    "Grand Tiger's Roar",
    4,
    requirements: <UniqueSkill>[hiddenTigersFangs],
  ),
  housosLove2("Houso's Love+", 3, requirements: <UniqueSkill>[housosLove]),
  housosBreath2(
    "Houso's Breath+",
    2,
    requirements: <UniqueSkill>[housosBreath],
  ),
  abilityToGuideAnimalsShieldConversion(
    'Ability to Guide Animals: Shield Conversion',
    2,
    requirements: <UniqueSkill>[abilityToGuideAnimals2],
  ),
  hermitWhoLeadsTheGreatTiger2(
    'Hermit Who Leads the Great Tiger+',
    3,
    requirements: <UniqueSkill>[hermitWhoLeadsTheGreatTiger],
  ),
  hermitWhoLeadsTheSeaEagle2(
    'Hermit Who Leads the Sea Eagle+',
    3,
    requirements: <UniqueSkill>[hermitWhoLeadsTheSeaEagle],
  ),
  adversity3('Adversity++', 2, requirements: <UniqueSkill>[adversity2]),
  kandasPower2("Kanda's Power+", 3, requirements: <UniqueSkill>[kandasPower]),
  kandasLove2("Kanda's Love+", 3, requirements: <UniqueSkill>[kandasLove]),
  greatTigersStrength2(
    "Great Tiger's Strength+",
    3,
    requirements: <UniqueSkill>[greatTigersStrength],
  ),
  bondWithHouso2(
    'Bond with Houso+',
    2,
    requirements: <UniqueSkill>[bondWithHouso],
  ),
  prostheticArmProteus(
    'Wrap Sign "Prosthetic Arm Proteus"',
    4,
    requirements: <UniqueSkill>[inescapableMonkeysPawHousoStandbyBoost],
  ),
  eagleAndTigersDivineProtection2(
    "Eagle and Tiger's Divine Protection+",
    2,
    requirements: <UniqueSkill>[eagleAndTigersDivineProtection],
  ),
  hawkBeacon(
    'Hawk Sign "Hawk Beacon"',
    4,
    requirements: <UniqueSkill>[hermitsBreathKandaStandbyBoost],
  ),
  bondWithKanda2(
    'Bond with Kanda+',
    2,
    requirements: <UniqueSkill>[bondWithKanda],
  ),
  seaEaglesSafeguarding2(
    "Sea Eagle's Safeguarding+",
    6,
    requirements: <UniqueSkill>[seaEaglesSafeguarding],
  ),
  seaEaglesAssaultDualWingStorm(
    "Sea Eagle's Assault: Dual-Wing Storm",
    2,
    requirements: <UniqueSkill>[seaEaglesAssault],
  ),
  grandTigersRoarFerociousBellow(
    "Grand Tiger's Roar: Ferocious Bellow",
    2,
    requirements: <UniqueSkill>[grandTigersRoar],
  ),
  clashOfEagleAndTiger(
    'Clash of Eagle and Tiger',
    5,
    requirements: <UniqueSkill>[bondWithHouso2, prostheticArmProteus],
  ),
  secondComingOfEagleAndTiger(
    'Second Coming of Eagle and Tiger',
    5,
    requirements: <UniqueSkill>[hawkBeacon, bondWithKanda2],
  ),
  // Yuugi skills
  oniFootBellows('Oni Foot Bellows', 3),
  noMercyToTheFearful('No Mercy to the Fearful', 3),
  lastBastion('Last Bastion', 3, requirements: <UniqueSkill>[oniFootBellows]),
  adamantDestruction(
    'Adamant Destruction',
    4,
    requirements: <UniqueSkill>[oniFootBellows],
  ),
  passedDownKidnappingOni('Passed-Down Kidnapping Oni', 3),
  bigShotOfFormerHell('Big Shot of Former Hell', 3),
  beatdown2('Beatdown+', 2, requirements: <UniqueSkill>[beatdown]),
  unexplainablePhenomena(
    'Oni Sign "Unexplainable Phenomena"',
    4,
    requirements: <UniqueSkill>[oniFootBellows],
  ),
  presenceOfAValiantFighter(
    'Presence of a Valiant Fighter',
    3,
    requirements: <UniqueSkill>[passedDownKidnappingOni],
  ),
  hellsWheelOfPain(
    '''Mysterious Ring "Hell's Wheel of Pain"''',
    4,
    requirements: <UniqueSkill>[presenceOfAValiantFighter],
  ),
  shacklesACriminalCantTakeOff(
    '''Shackles Sign "Shackles a Criminal Can't Take Off"''',
    4,
    requirements: <UniqueSkill>[passedDownKidnappingOni],
  ),
  thrillOfADuelToTheDeath(
    'Thrill of a Duel to the Death',
    3,
    requirements: <UniqueSkill>[bigFourOfTheMountain],
  ),
  bigShotOfFormerHell2(
    'Big Shot of Former Hell+',
    2,
    requirements: <UniqueSkill>[bigShotOfFormerHell],
  ),
  lastBastion2('Last Bastion+', 2, requirements: <UniqueSkill>[lastBastion]),
  dreadfulRagingWaves(
    'Oni Sign "Dreadful Raging Waves"',
    4,
    requirements: <UniqueSkill>[lastBastion],
  ),
  knockoutInThreeSteps(
    'Big Four Arcanum "Knockout in Three Steps"',
    5,
    requirements: <UniqueSkill>[beatdown2],
  ),
  unexplainablePhenomenaDestructivePower(
    'Unexplainable Phenomena: Destructive Power',
    2,
    requirements: <UniqueSkill>[unexplainablePhenomena, adamantDestruction],
  ),
  hellsWheelOfPainOniWhoOvercomesPain(
    "Hell's Wheel of Pain: Oni Who Overcomes Pain",
    3,
    requirements: <UniqueSkill>[hellsWheelOfPain],
  ),
  presenceOfAValiantFighter2(
    'Presence of a Valiant Fighter+',
    2,
    requirements: <UniqueSkill>[hellsWheelOfPain, presenceOfAValiantFighter],
  ),
  shacklesACriminalCantTakeOffPermanentShackles(
    "Shackles a Criminal Can't Take Off: Permanent Shackles",
    3,
    requirements: <UniqueSkill>[shacklesACriminalCantTakeOff],
  ),
  noMercyToTheFearful2(
    'No Mercy to the Fearful+',
    2,
    requirements: <UniqueSkill>[
      shacklesACriminalCantTakeOff,
      thrillOfADuelToTheDeath,
      noMercyToTheFearful,
    ],
  ),
  lastBastion3('Last Bastion++', 3, requirements: <UniqueSkill>[lastBastion2]),
  dreadfulRagingWavesSurgingTurmoil(
    'Dreadful Raging Waves: Surging Turmoil',
    4,
    requirements: <UniqueSkill>[lastBastion2, dreadfulRagingWaves],
  ),
  adamantDestruction2(
    'Adamant Destruction+',
    3,
    requirements: <UniqueSkill>[adamantDestruction],
  ),
  markOfValor(
    'Mark of Valor',
    2,
    requirements: <UniqueSkill>[presenceOfAValiantFighter2],
  ),
  annihilatingRoar(
    '''Oni's Voice "Annihilating Roar"''',
    5,
    requirements: <UniqueSkill>[
      presenceOfAValiantFighter2,
      shacklesACriminalCantTakeOffPermanentShackles,
    ],
  ),
  thrillOfADuelToTheDeath2(
    'Thrill of a Duel to the Death+',
    3,
    requirements: <UniqueSkill>[noMercyToTheFearful2],
  ),
  windBlowingDownMtOoe(
    'Feat of Strength "Wind Blowing Down Mt. Ooe"',
    5,
    requirements: <UniqueSkill>[noMercyToTheFearful2],
  ),
  bigShotOfFormerHellBoostConversion(
    'Big Shot of Former Hell: Boost Conversion',
    2,
    requirements: <UniqueSkill>[bigShotOfFormerHell2],
  ),
  adamantHelix(
    'Light Oni "Adamant Helix"',
    5,
    requirements: <UniqueSkill>[dreadfulRagingWaves],
  ),
  knockoutInThreeStepsAccUp(
    'Knockout in Three Steps: ACC ↑',
    2,
    requirements: <UniqueSkill>[knockoutInThreeSteps],
  ),
  unexplainablePhenomenaDestructivePower2(
    'Unexplainable Phenomena: Destructive Power+',
    5,
    requirements: <UniqueSkill>[unexplainablePhenomenaDestructivePower],
  ),
  hellsWheelOfPainOniWhoGrantsPain(
    "Hell's Wheel of Pain: Oni Who Grants Pain",
    2,
    requirements: <UniqueSkill>[hellsWheelOfPainOniWhoOvercomesPain],
  ),
  presenceOfAValiantFighterRearPersistence(
    'Presence of a Valiant Fighter: Rear Persistence',
    2,
    requirements: <UniqueSkill>[presenceOfAValiantFighter2],
  ),
  annihilatingRoarShockingRoar(
    'Annihilating Roar: Shocking Roar',
    2,
    requirements: <UniqueSkill>[annihilatingRoar],
  ),
  noMercyToTheFearfulWidenedEffect(
    'No Mercy to the Fearful: Widened Effect',
    2,
    requirements: <UniqueSkill>[windBlowingDownMtOoe],
  ),
  windBlowingDownMtOoeSpdAccEvaUpAugment(
    'Wind Blowing Down Mt. Ooe: SPD/ACC/EVA ↑ Augment',
    3,
    requirements: <UniqueSkill>[windBlowingDownMtOoe],
  ),
  dreadfulRagingWavesSurgingTurmoil2(
    'Dreadful Raging Waves: Surging Turmoil+',
    4,
    requirements: <UniqueSkill>[dreadfulRagingWavesSurgingTurmoil],
  ),
  adamantHelixDefDownSlay(
    'Adamant Helix: DEF ↓ Slay',
    2,
    requirements: <UniqueSkill>[adamantHelix],
  ),
  adamantHelixEndlessSpiral(
    'Adamant Helix: Endless Spiral',
    2,
    requirements: <UniqueSkill>[adamantHelix],
  ),
  knockoutInThreeStepsAnotherFist(
    'Knockout in Three Steps: Another Fist',
    2,
    requirements: <UniqueSkill>[knockoutInThreeStepsAccUp],
  ),
  annihilatingRoarDebilitatingRoar(
    'Annihilating Roar: Debilitating Roar',
    3,
    requirements: <UniqueSkill>[annihilatingRoar],
  ),
  windBlowingDownMtOoeSpdAccEvaDownSlay(
    'Wind Blowing Down Mt. Ooe: SPD/ACC/EVA ↓ Slay',
    2,
    requirements: <UniqueSkill>[windBlowingDownMtOoe],
  ),
  // Suika skills
  ibukiGourd('Ibuki Gourd', 4),
  mtTogakushiToss('Gather Sign "Mt. Togakushi Toss"', 3),
  chiefOfTheOni('Chief of the Oni', 3),
  utterlyUnshackled('Utterly Unshackled', 4),
  earthSpiritDense(
    'Earth Spirit -Dense-',
    4,
    requirements: <UniqueSkill>[ibukiGourd],
  ),
  spectreDense(
    'Spectre -Dense-',
    3,
    requirements: <UniqueSkill>[chiefOfTheOni],
  ),
  spectreSparse(
    'Spectre -Sparse-',
    3,
    requirements: <UniqueSkill>[chiefOfTheOni],
  ),
  artOfOniBinding('Drunk God "Art of Oni Binding"', 3),
  earthSpiritSparse(
    'Earth Spirit -Sparse-',
    4,
    requirements: <UniqueSkill>[utterlyUnshackled],
  ),
  manipulationOfDensityAndSparseness(
    'Manipulation of Density and Sparseness',
    4,
  ),
  gatherLikeCloudsVanishLikeMist(
    'Mist Sign "Gather Like Clouds, Vanish Like Mist"',
    3,
    requirements: <UniqueSkill>[mtTogakushiToss],
  ),
  chiefOfTheOni2(
    'Chief of the Oni+',
    2,
    requirements: <UniqueSkill>[chiefOfTheOni],
  ),
  encounterWithAPowerfulFoe(
    'Encounter With a Powerful Foe',
    4,
    requirements: <UniqueSkill>[utterlyUnshackled],
  ),
  utterlyUnshackled2(
    'Utterly Unshackled+',
    3,
    requirements: <UniqueSkill>[
      utterlyUnshackled,
      manipulationOfDensityAndSparseness,
    ],
  ),
  earthSpiritDense2(
    'Earth Spirit -Dense-+',
    3,
    requirements: <UniqueSkill>[earthSpiritDense, mtTogakushiToss],
  ),
  gatherLikeCloudsVanishLikeMistLostInTheFog(
    'Gather Like Clouds, Vanish Like Mist: Lost in the Fog',
    2,
    requirements: <UniqueSkill>[gatherLikeCloudsVanishLikeMist],
  ),
  spectreDense2(
    'Spectre -Dense-+',
    2,
    requirements: <UniqueSkill>[spectreDense],
  ),
  spectreSparse2(
    'Spectre -Sparse-+',
    2,
    requirements: <UniqueSkill>[spectreSparse],
  ),
  missingPower(
    'Oni Sign "Missing Power"',
    3,
    requirements: <UniqueSkill>[artOfOniBinding],
  ),
  earthSpiritSparse2(
    'Earth Spirit -Sparse-+',
    3,
    requirements: <UniqueSkill>[artOfOniBinding, earthSpiritSparse],
  ),
  manipulationOfDensityAndSparseness2(
    'Manipulation of Density and Sparseness+',
    3,
    requirements: <UniqueSkill>[
      manipulationOfDensityAndSparseness,
      bigFourOfTheMountain,
    ],
  ),
  ibukiGourd2(
    'Ibuki Gourd+',
    3,
    requirements: <UniqueSkill>[earthSpiritDense2],
  ),
  mtTogakushiTossMtTogakushiLegend(
    'Mt. Togakushi Toss: Mt. Togakushi Legend',
    2,
    requirements: <UniqueSkill>[mtTogakushiToss],
  ),
  ameNoTajikaraoToss(
    'Gathering Oni "Ame-no-Tajikarao Toss"',
    4,
    requirements: <UniqueSkill>[gatherLikeCloudsVanishLikeMist, spectreDense2],
  ),
  chiefOfTheOniShieldConversion(
    'Chief of the Oni: Shield Conversion',
    2,
    requirements: <UniqueSkill>[chiefOfTheOni2],
  ),
  counterTsuinaBlackHole(
    'Sign III "Counter-Tsuina Black Hole"',
    4,
    requirements: <UniqueSkill>[spectreSparse2, missingPower],
  ),
  artOfOniBindingDrunkGodsOniBinding(
    "Art of Oni Binding: Drunk God's Oni Binding",
    3,
    requirements: <UniqueSkill>[artOfOniBinding],
  ),
  encounterWithAPowerfulFoe2(
    'Encounter With a Powerful Foe+',
    3,
    requirements: <UniqueSkill>[encounterWithAPowerfulFoe, utterlyUnshackled2],
  ),
  earthSpiritDense3(
    'Earth Spirit -Dense-++',
    3,
    requirements: <UniqueSkill>[
      earthSpiritDense2,
      mtTogakushiTossMtTogakushiLegend,
    ],
  ),
  missingPowerUninhibitedPower(
    'Missing Power: Uninhibited Power',
    3,
    requirements: <UniqueSkill>[missingPower],
  ),
  earthSpiritSparse3(
    'Earth Spirit -Sparse-++',
    3,
    requirements: <UniqueSkill>[
      artOfOniBindingDrunkGodsOniBinding,
      earthSpiritSparse2,
    ],
  ),
  manipulationOfDensityAndSparseness3(
    'Manipulation of Density and Sparseness++',
    3,
    requirements: <UniqueSkill>[manipulationOfDensityAndSparseness2],
  ),
  ibukiGourd3('Ibuki Gourd++', 3, requirements: <UniqueSkill>[ibukiGourd2]),
  ameNoTajikaraoTossOniSignBoost(
    'Ame-no-Tajikarao Toss: Oni Sign Boost',
    2,
    requirements: <UniqueSkill>[ameNoTajikaraoToss],
  ),
  destructionInThreeSteps(
    'Big Four Arcanum "Destruction in Three Steps"',
    5,
    requirements: <UniqueSkill>[
      ameNoTajikaraoToss,
      chiefOfTheOniShieldConversion,
      counterTsuinaBlackHole,
    ],
  ),
  counterTsuinaBlackHoleOniIntoxicationBoost(
    'Counter-Tsuina Black Hole: Oni Intoxication Boost',
    2,
    requirements: <UniqueSkill>[counterTsuinaBlackHole],
  ),
  encounterWithAPowerfulFoe3(
    'Encounter With a Powerful Foe++',
    3,
    requirements: <UniqueSkill>[earthSpiritSparse2, encounterWithAPowerfulFoe2],
  ),
  utterlyUnshackled3(
    'Utterly Unshackled++',
    3,
    requirements: <UniqueSkill>[utterlyUnshackled2],
  ),
  earthSpiritDenseRearPersistence(
    'Earth Spirit -Dense-: Rear Persistence',
    3,
    requirements: <UniqueSkill>[
      earthSpiritDense3,
      gatherLikeCloudsVanishLikeMistLostInTheFog,
    ],
  ),
  destructionInThreeStepsThreeStepsDestructiveSign(
    "Destruction in Three Steps: Three Steps' Destructive Sign",
    3,
    requirements: <UniqueSkill>[destructionInThreeSteps],
  ),
  destructionInThreeStepsThreeStepsSecretIntoxication(
    "Destruction in Three Steps: Three Steps' Secret Intoxication",
    3,
    requirements: <UniqueSkill>[destructionInThreeSteps],
  ),
  missingPowerKishinPower(
    'Missing Power: Kishin Power',
    5,
    requirements: <UniqueSkill>[missingPowerUninhibitedPower],
  ),
  earthSpiritSparseRearPersistence(
    'Earth Spirit -Sparse-: Rear Persistence',
    3,
    requirements: <UniqueSkill>[
      missingPowerUninhibitedPower,
      earthSpiritSparse3,
    ],
  ),
  // Wriggle skills
  littleBug('Wriggle Sign "Little Bug"', 3),
  toxinAbsorption('Toxin Absorption', 5),
  commanderOfInsects('Commander of Insects', 3),
  gushingVaccine('Gushing Vaccine', 3),
  shootingStarsOnEarth(
    'Firefly Sign "Shooting Stars on Earth"',
    3,
    requirements: <UniqueSkill>[littleBug],
  ),
  poisonTouch('Poison Touch', 3, requirements: <UniqueSkill>[toxinAbsorption]),
  gushingVaccine2(
    'Gushing Vaccine+',
    2,
    requirements: <UniqueSkill>[gushingVaccine],
  ),
  shootingStarsOnEarthPsnSuccessToDamageTakenDown(
    'Shooting Stars on Earth: PSN Success to Damage Taken ↓',
    2,
    requirements: <UniqueSkill>[shootingStarsOnEarth],
  ),
  insectilePoisonQueen(
    'Insectile Poison Queen',
    2,
    requirements: <UniqueSkill>[toxinAbsorption],
  ),
  fireflyPhenomenon(
    'Lamp Sign "Firefly Phenomenon"',
    3,
    requirements: <UniqueSkill>[toxinAbsorption],
  ),
  commanderOfInsects2(
    'Commander of Insects+',
    2,
    requirements: <UniqueSkill>[commanderOfInsects],
  ),
  healthyBody('Healthy Body', 3, requirements: <UniqueSkill>[gushingVaccine]),
  fixedStarsOnEarth(
    'Firefly Sign "Fixed Stars on Earth"',
    3,
    requirements: <UniqueSkill>[shootingStarsOnEarth],
  ),
  shootingStarsOnEarthPsnChanceUp(
    'Shooting Stars on Earth: PSN Chance ↑',
    5,
    requirements: <UniqueSkill>[shootingStarsOnEarth],
  ),
  poisonTouch2('Poison Touch+', 2, requirements: <UniqueSkill>[poisonTouch]),
  poisonNeutralization(
    'Poison Neutralization',
    3,
    requirements: <UniqueSkill>[toxinAbsorption],
  ),
  littleBugStorm(
    'Wriggle Sign "Little Bug Storm"',
    3,
    requirements: <UniqueSkill>[insectilePoisonQueen],
  ),
  commanderOfInsectsShieldConversion(
    'Commander of Insects: Shield Conversion',
    2,
    requirements: <UniqueSkill>[commanderOfInsects2],
  ),
  fixedStarsOnEarthPsnSlay(
    'Fixed Stars on Earth: PSN Slay',
    3,
    requirements: <UniqueSkill>[healthyBody, fixedStarsOnEarth],
  ),
  shootingStarsOnEarthPsnFailureToDamageDealtUp(
    'Shooting Stars on Earth: PSN Failure to Damage Dealt ↑',
    2,
    requirements: <UniqueSkill>[
      shootingStarsOnEarthPsnSuccessToDamageTakenDown,
    ],
  ),
  bioaccumulation(
    'Bioaccumulation',
    3,
    requirements: <UniqueSkill>[poisonNeutralization],
  ),
  insectilePoisonEmpress(
    'Insectile Poison Empress',
    2,
    requirements: <UniqueSkill>[insectilePoisonQueen],
  ),
  nightbugStorm(
    'Wriggle Sign "Nightbug Storm"',
    4,
    requirements: <UniqueSkill>[littleBugStorm],
  ),
  fireflyPhenomenonSelfNeutralization(
    'Firefly Phenomenon: Self-Neutralization',
    4,
    requirements: <UniqueSkill>[fireflyPhenomenon, commanderOfInsects2],
  ),
  healthyBody2('Healthy Body+', 2, requirements: <UniqueSkill>[healthyBody]),
  shootingStarsOnEarthPsnStacking(
    'Shooting Stars on Earth: PSN Stacking',
    3,
    requirements: <UniqueSkill>[
      fixedStarsOnEarth,
      shootingStarsOnEarthPsnChanceUp,
    ],
  ),
  paralyzingCounter(
    'Paralyzing Counter',
    2,
    requirements: <UniqueSkill>[poisonTouch2],
  ),
  toxicCounter(
    'Toxic Counter',
    2,
    requirements: <UniqueSkill>[poisonTouch2, bioaccumulation],
  ),
  poisonNeutralization2(
    'Poison Neutralization+',
    2,
    requirements: <UniqueSkill>[bioaccumulation],
  ),
  nightbugStormStormOfWingedInsects(
    'Nightbug Storm: Storm of Winged Insects',
    2,
    requirements: <UniqueSkill>[nightbugStorm],
  ),
  nightbugTornado(
    'Wriggle Sign "Nightbug Tornado"',
    5,
    requirements: <UniqueSkill>[nightbugStorm],
  ),
  gushingVaccineRearPersistence(
    'Gushing Vaccine: Rear Persistence',
    2,
    requirements: <UniqueSkill>[gushingVaccine2],
  ),
  fixedStarsOnEarthPsnSlay2(
    'Fixed Stars on Earth: PSN Slay+',
    2,
    requirements: <UniqueSkill>[fixedStarsOnEarthPsnSlay],
  ),
  cometsOnEarth(
    'Firefly Sign "Comets on Earth"',
    4,
    requirements: <UniqueSkill>[shootingStarsOnEarthPsnStacking],
  ),
  debilitatingPoisonAffix(
    'Debilitating Poison Affix',
    6,
    requirements: <UniqueSkill>[
      shootingStarsOnEarthPsnFailureToDamageDealtUp,
      paralyzingCounter,
    ],
  ),
  lethalPoisonAffix(
    'Lethal Poison Affix',
    6,
    requirements: <UniqueSkill>[toxicCounter],
  ),
  totalPoisonNeutralization(
    'Total Poison Neutralization',
    3,
    requirements: <UniqueSkill>[
      poisonNeutralization2,
      nightbugStormStormOfWingedInsects,
    ],
  ),
  nightbugTornadoPoisonTornado(
    'Nightbug Tornado: Poison Tornado',
    3,
    requirements: <UniqueSkill>[nightbugTornado],
  ),
  nightbugTornadoPoisonousInsectGale(
    'Nightbug Tornado: Poisonous Insect Gale',
    3,
    requirements: <UniqueSkill>[nightbugTornado],
  ),
  fireflyPhenomenonDamageDealtTakenAffix(
    'Firefly Phenomenon: Damage Dealt/Taken Affix',
    2,
    requirements: <UniqueSkill>[fireflyPhenomenonSelfNeutralization],
  ),
  cometsOnEarthInauspiciousComets(
    'Comets on Earth: Inauspicious Comets',
    4,
    requirements: <UniqueSkill>[gushingVaccineRearPersistence, cometsOnEarth],
  ),
  paralyzingCounter2(
    'Paralyzing Counter+',
    2,
    requirements: <UniqueSkill>[paralyzingCounter],
  ),
  toxicCounter2('Toxic Counter+', 2, requirements: <UniqueSkill>[toxicCounter]),
  nightbugTornadoPoisonousInsectGale2(
    'Nightbug Tornado: Poisonous Insect Gale+',
    4,
    requirements: <UniqueSkill>[nightbugTornadoPoisonousInsectGale],
  ),
  // Mystia skills
  illStarredDive('Hawk Sign "Ill-Starred Dive"', 3),
  songOfTheNightSparrow('Night-Blindness "Song of the Night Sparrow"', 3),
  songWhichShattersSilence(
    'Song Which Shatters Silence',
    3,
    requirements: <UniqueSkill>[illStarredDive],
  ),
  songstressOfTheDark(
    'Songstress of the Dark',
    3,
    requirements: <UniqueSkill>[songOfTheNightSparrow],
  ),
  cageOfSilence('Cage of Silence', 4),
  nightSparrowApparition('Night Sparrow Apparition', 3),
  mysteriousSong(
    'Bird Sign "Mysterious Song"',
    3,
    requirements: <UniqueSkill>[songWhichShattersSilence],
  ),
  illStarredDiveSilSlay(
    'Ill-Starred Dive: SIL Slay',
    2,
    requirements: <UniqueSkill>[illStarredDive],
  ),
  illStarredDiveDelayDown(
    'Ill-Starred Dive: Delay ↓',
    3,
    requirements: <UniqueSkill>[illStarredDive],
  ),
  songOfTheNightSparrowNightSparrowsEncore(
    "Song of the Night Sparrow: Night Sparrow's Encore",
    3,
    requirements: <UniqueSkill>[songstressOfTheDark],
  ),
  aSilentPheasantRemainsUnshot(
    'A Silent Pheasant Remains Unshot',
    4,
    requirements: <UniqueSkill>[mysteriousSong],
  ),
  songWhichShattersSilence2(
    'Song Which Shatters Silence+',
    2,
    requirements: <UniqueSkill>[songWhichShattersSilence],
  ),
  illStarredDiveChainDive(
    'Ill-Starred Dive: Chain Dive',
    3,
    requirements: <UniqueSkill>[illStarredDive],
  ),
  songstresssDiscipline(
    "Songstress's Discipline",
    3,
    requirements: <UniqueSkill>[songstressOfTheDark],
  ),
  songstressOfTheDark2(
    'Songstress of the Dark+',
    3,
    requirements: <UniqueSkill>[songstressOfTheDark],
  ),
  poisonousMothsDanceInTheDark(
    '''Deadly Toxin "Poisonous Moth's Dance in the Dark"''',
    3,
    requirements: <UniqueSkill>[songOfTheNightSparrowNightSparrowsEncore],
  ),
  cageOfSilence2(
    'Cage of Silence+',
    3,
    requirements: <UniqueSkill>[cageOfSilence],
  ),
  nightSparrowApparition2(
    'Night Sparrow Apparition+',
    2,
    requirements: <UniqueSkill>[nightSparrowApparition],
  ),
  aSilentPheasantRemainsUnshotPheasantOfSilence(
    'A Silent Pheasant Remains Unshot: Pheasant of Silence',
    2,
    requirements: <UniqueSkill>[aSilentPheasantRemainsUnshot],
  ),
  mysteriousSongMysteriousChorus(
    'Mysterious Song: Mysterious Chorus',
    2,
    requirements: <UniqueSkill>[mysteriousSong],
  ),
  songstresssSilenceSlaying(
    "Songstress's Silence Slaying",
    3,
    requirements: <UniqueSkill>[illStarredDiveSilSlay],
  ),
  songstresssDelayReduction(
    "Songstress's Delay Reduction",
    4,
    requirements: <UniqueSkill>[illStarredDiveDelayDown],
  ),
  soothingSong(
    'Soothing Song',
    3,
    requirements: <UniqueSkill>[songstresssDiscipline, songstressOfTheDark2],
  ),
  midnightChorusMaster(
    'Night Sparrow "Midnight Chorus Master"',
    3,
    requirements: <UniqueSkill>[songOfTheNightSparrowNightSparrowsEncore],
  ),
  poisonousMothsDanceInTheDarkAilmentSlay(
    "Poisonous Moth's Dance in the Dark: Ailment Slay",
    2,
    requirements: <UniqueSkill>[poisonousMothsDanceInTheDark],
  ),
  hootingInTheNight(
    'Hooting in the Night',
    5,
    requirements: <UniqueSkill>[nightSparrowApparition2, cageOfSilence2],
  ),
  aSilentPheasantRemainsUnshotDamageTakenDownBoost(
    'A Silent Pheasant Remains Unshot: Damage Taken ↓ Boost',
    2,
    requirements: <UniqueSkill>[aSilentPheasantRemainsUnshot],
  ),
  aSilentPheasantRemainsUnshotDamageDealtUpAugment(
    'A Silent Pheasant Remains Unshot: Damage Dealt ↑ Augment',
    2,
    requirements: <UniqueSkill>[aSilentPheasantRemainsUnshot],
  ),
  songWhichShattersSilenceRearPersistence(
    'Song Which Shatters Silence: Rear Persistence',
    2,
    requirements: <UniqueSkill>[songWhichShattersSilence2],
  ),
  illStarredDiveChainDive2(
    'Ill-Starred Dive: Chain Dive+',
    3,
    requirements: <UniqueSkill>[illStarredDiveChainDive],
  ),
  songstresssDiscipline2(
    "Songstress's Discipline+",
    2,
    requirements: <UniqueSkill>[songstresssDiscipline],
  ),
  songstressOfTheDark3(
    'Songstress of the Dark++',
    3,
    requirements: <UniqueSkill>[songstressOfTheDark2],
  ),
  midnightChorusMasterSongstresssEncore(
    "Midnight Chorus Master: Songstress's Encore",
    2,
    requirements: <UniqueSkill>[midnightChorusMaster],
  ),
  poisonousMothsDanceInTheDarkSongstresssDance(
    "Poisonous Moth's Dance in the Dark: Songstress's Dance",
    2,
    requirements: <UniqueSkill>[poisonousMothsDanceInTheDark],
  ),
  cageOfSilence3(
    'Cage of Silence++',
    3,
    requirements: <UniqueSkill>[cageOfSilence2],
  ),
  nightSparrowApparitionBoostConversion(
    'Night Sparrow Apparition: Boost Conversion',
    2,
    requirements: <UniqueSkill>[nightSparrowApparition2],
  ),
  silencesSecretStrength(
    "Silence's Secret Strength",
    3,
    requirements: <UniqueSkill>[
      songstressOfTheDark3,
      midnightChorusMasterSongstresssEncore,
    ],
  ),
  midnightChorusMasterNightSparrowChoir(
    'Midnight Chorus Master: Night Sparrow Choir',
    2,
    requirements: <UniqueSkill>[midnightChorusMaster],
  ),
  poisonousMothsDanceInTheDarkAilmentSlay2(
    "Poisonous Moth's Dance in the Dark: Ailment Slay+",
    2,
    requirements: <UniqueSkill>[poisonousMothsDanceInTheDarkAilmentSlay],
  ),
  nightSparrowsDyingCry(
    "Night Sparrow's Dying Cry",
    5,
    requirements: <UniqueSkill>[hootingInTheNight],
  ),
  aSilentPheasantRemainsUnshotBouquetOfUnshotPheasants(
    'A Silent Pheasant Remains Unshot: Bouquet of Unshot Pheasants',
    4,
    requirements: <UniqueSkill>[
      aSilentPheasantRemainsUnshotDamageTakenDownBoost,
      aSilentPheasantRemainsUnshotDamageDealtUpAugment,
      songWhichShattersSilenceRearPersistence,
    ],
  ),
  songstressShiningInTheDark(
    'Songstress Shining in the Dark',
    2,
    requirements: <UniqueSkill>[songstresssDiscipline2],
  ),
  silencesSecretStrength2(
    "Silence's Secret Strength+",
    4,
    requirements: <UniqueSkill>[
      silencesSecretStrength,
      poisonousMothsDanceInTheDarkAilmentSlay2,
    ],
  ),
  // Eirin skills
  specialCurativeElixir('Special Curative Elixir', 3),
  physiciansArcanum("Physician's Arcanum", 3),
  omoikanesDevice('''Leading God "Omoikane's Device"''', 3),
  astoundingFocus(
    'Astounding Focus',
    2,
    requirements: <UniqueSkill>[specialCurativeElixir],
  ),
  pharmacistsToxicMixture("Pharmacist's Toxic Mixture", 4),
  quicksilverSea('Elixir "Quicksilver Sea"', 3),
  physiciansFocus(
    "Physician's Focus",
    3,
    requirements: <UniqueSkill>[specialCurativeElixir],
  ),
  specialCurativeElixirPhysicianRecoveryUp(
    'Special Curative Elixir: Physician Recovery ↑',
    2,
    requirements: <UniqueSkill>[specialCurativeElixir],
  ),
  houraiElixir(
    'Forbidden Medicine "Hourai Elixir"',
    3,
    requirements: <UniqueSkill>[physiciansArcanum],
  ),
  physiciansArcanum2(
    "Physician's Arcanum+",
    2,
    requirements: <UniqueSkill>[physiciansArcanum],
  ),
  medicinalLimitBreak(
    'Medicinal Limit Break',
    5,
    requirements: <UniqueSkill>[physiciansArcanum],
  ),
  pharmacistsToxicMixture2(
    "Pharmacist's Toxic Mixture+",
    5,
    requirements: <UniqueSkill>[pharmacistsToxicMixture],
  ),
  physiciansFocus2(
    "Physician's Focus+",
    3,
    requirements: <UniqueSkill>[physiciansFocus],
  ),
  apollo13(
    '''Heaven's Curse "Apollo 13"''',
    4,
    requirements: <UniqueSkill>[hundredYearSolitude, houraiElixir],
  ),
  philosophersForbiddenTonic(
    '''Forbidden Medicine "Philosopher's Forbidden Tonic"''',
    4,
    requirements: <UniqueSkill>[houraiElixir],
  ),
  omoikanesDevicePhysicianDebuffUp(
    "Omoikane's Device: Physician Debuff ↑",
    3,
    requirements: <UniqueSkill>[omoikanesDevice],
  ),
  omoikanesDevicePhysicianPowUp(
    "Omoikane's Device: Physician POW ↑",
    2,
    requirements: <UniqueSkill>[omoikanesDevice],
  ),
  quicksilverSeaPhysicianDamageUp(
    'Quicksilver Sea: Physician Damage ↑',
    2,
    requirements: <UniqueSkill>[quicksilverSea],
  ),
  quicksilverSeaPhysicianDebuffUp(
    'Quicksilver Sea: Physician Debuff ↑',
    3,
    requirements: <UniqueSkill>[quicksilverSea],
  ),
  gameOfLife(
    'Revival "Game of Life"',
    9,
    requirements: <UniqueSkill>[
      physiciansFocus2,
      specialCurativeElixirPhysicianRecoveryUp,
    ],
  ),
  specialCurativeElixirCustomMadeMentalStabilization(
    'Special Curative Elixir: Custom-Made Mental Stabilization',
    2,
    requirements: <UniqueSkill>[
      specialCurativeElixirPhysicianRecoveryUp,
      hundredYearSolitude2,
    ],
  ),
  apollo13CenterOfHeavensCurse(
    "Apollo 13: Center of Heaven's Curse",
    3,
    requirements: <UniqueSkill>[hundredYearSolitude2, apollo13],
  ),
  physiciansArcanum3(
    "Physician's Arcanum++",
    3,
    requirements: <UniqueSkill>[physiciansArcanum2],
  ),
  medicinalLimitBreakLimitBreak2(
    'Medicinal Limit Break: Limit Break+',
    3,
    requirements: <UniqueSkill>[medicinalLimitBreak],
  ),
  toxicCatalyst(
    'Toxic Catalyst',
    4,
    requirements: <UniqueSkill>[
      omoikanesDevicePhysicianPowUp,
      quicksilverSeaPhysicianDamageUp,
      pharmacistsToxicMixture2,
    ],
  ),
  gameOfLifePeriod19Oscillator(
    'Game of Life: Period-19 Oscillator',
    3,
    requirements: <UniqueSkill>[gameOfLife],
  ),
  specialCurativeElixirQuickCureArts(
    'Special Curative Elixir: Quick-Cure Arts',
    3,
    requirements: <UniqueSkill>[
      specialCurativeElixirCustomMadeMentalStabilization,
    ],
  ),
  astronomicalCoverUp(
    'Esoterica "Astronomical Cover-Up"',
    5,
    requirements: <UniqueSkill>[apollo13],
  ),
  philosophersForbiddenPanacea(
    '''Forbidden Medicine "Philosopher's Forbidden Panacea"''',
    5,
    requirements: <UniqueSkill>[philosophersForbiddenTonic],
  ),
  omoikanesDeviceSomnificSappingToxin(
    "Omoikane's Device: Somnific Sapping Toxin",
    3,
    requirements: <UniqueSkill>[omoikanesDevicePhysicianDebuffUp],
  ),
  omoikanesDeviceSomnificToxin(
    "Omoikane's Device: Somnific Toxin",
    2,
    requirements: <UniqueSkill>[
      omoikanesDevicePhysicianDebuffUp,
      toxicCatalyst,
    ],
  ),
  quicksilverSeaDebilitatingToxin(
    'Quicksilver Sea: Debilitating Toxin',
    2,
    requirements: <UniqueSkill>[toxicCatalyst, quicksilverSeaPhysicianDebuffUp],
  ),
  quicksilverSeaDebilitatingSappingToxin(
    'Quicksilver Sea: Debilitating Sapping Toxin',
    3,
    requirements: <UniqueSkill>[quicksilverSeaPhysicianDebuffUp],
  ),
  gameOfLifeEfficientGalaxyCreationProtocol(
    'Game of Life: Efficient Galaxy Creation Protocol',
    5,
    requirements: <UniqueSkill>[gameOfLifePeriod19Oscillator],
  ),
  physiciansArcanum4(
    "Physician's Arcanum+++",
    4,
    requirements: <UniqueSkill>[physiciansArcanum3],
  ),
  medicinalLimitBreakBrokenLimitBreak(
    'Medicinal Limit Break: Broken Limit Break',
    3,
    requirements: <UniqueSkill>[medicinalLimitBreakLimitBreak2],
  ),
  omoikanesDeviceSomnificSappingToxin2(
    "Omoikane's Device: Somnific Sapping Toxin+",
    2,
    requirements: <UniqueSkill>[
      omoikanesDeviceSomnificSappingToxin,
      omoikanesDeviceSomnificToxin,
    ],
  ),
  quicksilverSeaDebilitatingSappingToxin2(
    'Quicksilver Sea: Debilitating Sapping Toxin+',
    2,
    requirements: <UniqueSkill>[
      quicksilverSeaDebilitatingToxin,
      quicksilverSeaDebilitatingSappingToxin,
    ],
  ),
  // Byakuren skills
  strengtheningSutraScroll('Strengthening Sutra Scroll', 3),
  hanumansDance("Hanuman's Dance", 3),
  garudasTalons("Garuda's Talons", 3),
  virupakshasEyes("Virupaksha's Eyes", 3),
  indrasThunder("Indra's Thunder", 3),
  ceremonialSutraScroll('Ceremonial Sutra Scroll', 3),
  sorcerersSutraScrollSuperHealing(
    "Sorcerer's Sutra Scroll - Super Healing",
    4,
  ),
  sorcerersSutraScrollInvitationOfStrength(
    "Sorcerer's Sutra Scroll - Invitation of Strength",
    4,
    requirements: <UniqueSkill>[strengtheningSutraScroll, hanumansDance],
  ),
  sorcerersSutraScrollVajraShield(
    "Sorcerer's Sutra Scroll - Vajra Shield",
    4,
    requirements: <UniqueSkill>[hanumansDance, garudasTalons],
  ),
  sorcerersSutraScrollSurgingStorm(
    "Sorcerer's Sutra Scroll - Surging Storm",
    4,
    requirements: <UniqueSkill>[garudasTalons, virupakshasEyes],
  ),
  sorcerersSutraScrollFocusedMind(
    "Sorcerer's Sutra Scroll - Focused Mind",
    4,
    requirements: <UniqueSkill>[virupakshasEyes, indrasThunder],
  ),
  sorcerersSutraScrollImprovedIncantations(
    "Sorcerer's Sutra Scroll - Improved Incantations",
    4,
    requirements: <UniqueSkill>[indrasThunder, ceremonialSutraScroll],
  ),
  sorcerersSutraScrollCopyChant("Sorcerer's Sutra Scroll - Copy Chant", 6),
  defendersStrengtheningScroll(
    "Defender's Strengthening Scroll",
    3,
    requirements: <UniqueSkill>[
      sorcerersSutraScrollSuperHealing,
      sorcerersSutraScrollInvitationOfStrength,
      strengtheningSutraScroll,
    ],
  ),
  hanumansDanceDanceOfTheSun(
    "Hanuman's Dance: Dance of the Sun",
    2,
    requirements: <UniqueSkill>[hanumansDance],
  ),
  garudasTalonsBurningTalons(
    "Garuda's Talons: Burning Talons",
    2,
    requirements: <UniqueSkill>[garudasTalons],
  ),
  virupakshasEyesVirupakshasClairvoyance(
    "Virupaksha's Eyes: Virupaksha's Clairvoyance",
    2,
    requirements: <UniqueSkill>[virupakshasEyes],
  ),
  indrasThunderWarGodsRage(
    "Indra's Thunder: War God's Rage",
    2,
    requirements: <UniqueSkill>[indrasThunder],
  ),
  defendersCeremonialScroll(
    "Defender's Ceremonial Scroll",
    3,
    requirements: <UniqueSkill>[
      sorcerersSutraScrollImprovedIncantations,
      sorcerersSutraScrollCopyChant,
      ceremonialSutraScroll,
    ],
  ),
  sorcerersSutraScrollSuperHealing2(
    "Sorcerer's Sutra Scroll - Super Healing+",
    2,
    requirements: <UniqueSkill>[sorcerersSutraScrollSuperHealing],
  ),
  sorcerersSutraScrollInvitationOfStrength2(
    "Sorcerer's Sutra Scroll - Invitation of Strength+",
    2,
    requirements: <UniqueSkill>[sorcerersSutraScrollInvitationOfStrength],
  ),
  sorcerersSutraScrollVajraShield2(
    "Sorcerer's Sutra Scroll - Vajra Shield+",
    2,
    requirements: <UniqueSkill>[sorcerersSutraScrollVajraShield],
  ),
  sorcerersSutraScrollSurgingStorm2(
    "Sorcerer's Sutra Scroll - Surging Storm+",
    2,
    requirements: <UniqueSkill>[sorcerersSutraScrollSurgingStorm],
  ),
  sorcerersSutraScrollFocusedMind2(
    "Sorcerer's Sutra Scroll - Focused Mind+",
    2,
    requirements: <UniqueSkill>[sorcerersSutraScrollFocusedMind],
  ),
  sorcerersSutraScrollImprovedIncantations2(
    "Sorcerer's Sutra Scroll - Improved Incantations+",
    2,
    requirements: <UniqueSkill>[sorcerersSutraScrollImprovedIncantations],
  ),
  sorcerersSutraScrollCopyChantCopyBoost(
    "Sorcerer's Sutra Scroll - Copy Chant: Copy Boost",
    2,
    requirements: <UniqueSkill>[sorcerersSutraScrollCopyChant],
  ),
  everpresentStrengtheningScroll(
    'Everpresent Strengthening Scroll',
    3,
    requirements: <UniqueSkill>[defendersStrengtheningScroll],
  ),
  fiveElementMountainOfShakyamuni(
    'Heaven Sign "Five-Element Mountain of Shakyamuni"',
    4,
    requirements: <UniqueSkill>[
      sorcerersSutraScrollInvitationOfStrength2,
      sorcerersSutraScrollVajraShield2,
      hanumansDanceDanceOfTheSun,
    ],
  ),
  garudasWings(
    '''Superhuman "Garuda's Wings"''',
    4,
    requirements: <UniqueSkill>[
      sorcerersSutraScrollVajraShield2,
      sorcerersSutraScrollSurgingStorm2,
      garudasTalonsBurningTalons,
    ],
  ),
  brahmasEyes(
    "Brahma's Eyes",
    4,
    requirements: <UniqueSkill>[
      sorcerersSutraScrollSurgingStorm2,
      sorcerersSutraScrollFocusedMind2,
      virupakshasEyesVirupakshasClairvoyance,
    ],
  ),
  indrasVajra(
    '''Light Sign "Indra's Vajra"''',
    4,
    requirements: <UniqueSkill>[
      sorcerersSutraScrollFocusedMind2,
      sorcerersSutraScrollImprovedIncantations2,
      indrasThunderWarGodsRage,
    ],
  ),
  everpresentCeremonialScroll(
    'Everpresent Ceremonial Scroll',
    3,
    requirements: <UniqueSkill>[defendersCeremonialScroll],
  ),
  sorcerersSutraScrollSuperHealing3(
    "Sorcerer's Sutra Scroll - Super Healing++",
    3,
    requirements: <UniqueSkill>[sorcerersSutraScrollSuperHealing2],
  ),
  sorcerersSutraScrollInvitationOfStrength3(
    "Sorcerer's Sutra Scroll - Invitation of Strength++",
    3,
    requirements: <UniqueSkill>[sorcerersSutraScrollInvitationOfStrength2],
  ),
  sorcerersSutraScrollVajraShield3(
    "Sorcerer's Sutra Scroll - Vajra Shield++",
    3,
    requirements: <UniqueSkill>[sorcerersSutraScrollVajraShield2],
  ),
  sorcerersSutraScrollSurgingStorm3(
    "Sorcerer's Sutra Scroll - Surging Storm++",
    3,
    requirements: <UniqueSkill>[sorcerersSutraScrollSurgingStorm2],
  ),
  sorcerersSutraScrollFocusedMind3(
    "Sorcerer's Sutra Scroll - Focused Mind++",
    3,
    requirements: <UniqueSkill>[sorcerersSutraScrollFocusedMind2],
  ),
  sorcerersSutraScrollImprovedIncantations3(
    "Sorcerer's Sutra Scroll - Improved Incantations++",
    3,
    requirements: <UniqueSkill>[sorcerersSutraScrollImprovedIncantations2],
  ),
  sorcerersSutraScrollCopyChantCopyBoost2(
    "Sorcerer's Sutra Scroll - Copy Chant: Copy Boost+",
    2,
    requirements: <UniqueSkill>[sorcerersSutraScrollCopyChantCopyBoost],
  ),
  everpresentStrengtheningScroll2(
    'Everpresent Strengthening Scroll+',
    2,
    requirements: <UniqueSkill>[
      sorcerersSutraScrollSuperHealing3,
      sorcerersSutraScrollInvitationOfStrength3,
      everpresentStrengtheningScroll,
    ],
  ),
  fiveElementMountainOfShakyamuniBuddhasPalm(
    "Five-Element Mountain of Shakyamuni: Buddha's Palm",
    2,
    requirements: <UniqueSkill>[fiveElementMountainOfShakyamuni],
  ),
  garudasWingsShiningWings(
    "Garuda's Wings: Shining Wings",
    2,
    requirements: <UniqueSkill>[garudasWings],
  ),
  brahmasEyesBrahmanAtmanOneness(
    "Brahma's Eyes: Brahman-Atman Oneness",
    2,
    requirements: <UniqueSkill>[brahmasEyes],
  ),
  indrasVajraGrandSacredBones(
    "Indra's Vajra: Grand Sacred Bones",
    2,
    requirements: <UniqueSkill>[indrasVajra],
  ),
  everpresentCeremonialScroll2(
    'Everpresent Ceremonial Scroll+',
    2,
    requirements: <UniqueSkill>[
      sorcerersSutraScrollImprovedIncantations3,
      sorcerersSutraScrollCopyChantCopyBoost2,
      everpresentCeremonialScroll,
    ],
  ),
  sorcerersSutraScrollSuperHealing4(
    "Sorcerer's Sutra Scroll - Super Healing+++",
    3,
    requirements: <UniqueSkill>[sorcerersSutraScrollSuperHealing3],
  ),
  sorcerersSutraScrollInvitationOfStrength4(
    "Sorcerer's Sutra Scroll - Invitation of Strength+++",
    3,
    requirements: <UniqueSkill>[
      sorcerersSutraScrollInvitationOfStrength3,
      fiveElementMountainOfShakyamuniBuddhasPalm,
    ],
  ),
  sorcerersSutraScrollVajraShield4(
    "Sorcerer's Sutra Scroll - Vajra Shield+++",
    3,
    requirements: <UniqueSkill>[
      fiveElementMountainOfShakyamuniBuddhasPalm,
      garudasWingsShiningWings,
      sorcerersSutraScrollVajraShield3,
    ],
  ),
  sorcerersSutraScrollSurgingStorm4(
    "Sorcerer's Sutra Scroll - Surging Storm+++",
    3,
    requirements: <UniqueSkill>[
      garudasWingsShiningWings,
      brahmasEyesBrahmanAtmanOneness,
      sorcerersSutraScrollSurgingStorm3,
    ],
  ),
  sorcerersSutraScrollFocusedMind4(
    "Sorcerer's Sutra Scroll - Focused Mind+++",
    3,
    requirements: <UniqueSkill>[
      brahmasEyesBrahmanAtmanOneness,
      indrasVajraGrandSacredBones,
      sorcerersSutraScrollFocusedMind3,
    ],
  ),
  sorcerersSutraScrollImprovedIncantations4(
    "Sorcerer's Sutra Scroll - Improved Incantations+++",
    3,
    requirements: <UniqueSkill>[
      indrasVajraGrandSacredBones,
      sorcerersSutraScrollImprovedIncantations3,
    ],
  ),
  sorcerersSutraScrollCopyChantCopyBoost3(
    "Sorcerer's Sutra Scroll - Copy Chant: Copy Boost++",
    3,
    requirements: <UniqueSkill>[sorcerersSutraScrollCopyChantCopyBoost2],
  ),
  // Iku skills
  elekiterDragonPalace('Thunder Sign "Elekiter Dragon Palace"', 3),
  shiningDragonEye('Shining Dragon Eye', 3),
  dragonfishsHagoromo("Dragonfish's Hagoromo", 3),
  elekiterDragonPalaceParBoost(
    'Elekiter Dragon Palace: PAR Boost',
    2,
    requirements: <UniqueSkill>[elekiterDragonPalace],
  ),
  hagoromoLikeTheWind(
    'Hagoromo Like the Wind',
    3,
    requirements: <UniqueSkill>[shiningDragonEye],
  ),
  whiskersOfTheDragonGod('Whiskers of the Dragon God', 3),
  messengerOfTheDragonGod('Messenger of the Dragon God', 3),
  elekiterDragonPalaceDefDownAffix(
    'Elekiter Dragon Palace: DEF ↓ Affix',
    2,
    requirements: <UniqueSkill>[elekiterDragonPalace],
  ),
  thundercloudStickleback('Thorn Sign "Thundercloud Stickleback"', 3),
  dragonfishsHagoromoEmergencyHeal(
    "Dragonfish's Hagoromo: Emergency Heal",
    3,
    requirements: <UniqueSkill>[dragonfishsHagoromo],
  ),
  magicAttackCounter(
    'Magic Attack Counter',
    4,
    requirements: <UniqueSkill>[dragonfishsHagoromo],
  ),
  swimmerOfTheSeaOfMysteriousClouds(
    'Swimmer of the Sea of Mysterious Clouds',
    3,
  ),
  dragonfishDrill(
    'Fish Sign "Dragonfish Drill"',
    3,
    requirements: <UniqueSkill>[elekiterDragonPalaceDefDownAffix],
  ),
  paralysisCancel(
    'Paralysis Cancel',
    3,
    requirements: <UniqueSkill>[elekiterDragonPalaceParBoost],
  ),
  residenceOfTheThunderGod(
    'Thunder Sign "Residence of the Thunder God"',
    3,
    requirements: <UniqueSkill>[elekiterDragonPalaceParBoost, shiningDragonEye],
  ),
  wideOpenDragonEye(
    'Wide-Open Dragon Eye',
    3,
    requirements: <UniqueSkill>[shiningDragonEye],
  ),
  hagoromoLikeTheWind2(
    'Hagoromo Like the Wind+',
    2,
    requirements: <UniqueSkill>[hagoromoLikeTheWind],
  ),
  insulationGuard(
    'Insulation Guard',
    3,
    requirements: <UniqueSkill>[
      thundercloudStickleback,
      whiskersOfTheDragonGod,
    ],
  ),
  whiskersOfTheDragonGodDragonEyeBoost(
    'Whiskers of the Dragon God: Dragon Eye Boost',
    2,
    requirements: <UniqueSkill>[whiskersOfTheDragonGod],
  ),
  hagoromoLikeTheWater(
    'Hagoromo Like the Water',
    4,
    requirements: <UniqueSkill>[magicAttackCounter],
  ),
  messengerOfTheDragonGod2(
    'Messenger of the Dragon God+',
    2,
    requirements: <UniqueSkill>[messengerOfTheDragonGod],
  ),
  dragonfishDrillDefDownSlay(
    'Dragonfish Drill: DEF ↓ Slay',
    2,
    requirements: <UniqueSkill>[dragonfishDrill],
  ),
  elekiterDragonPalaceDefDownAffix2(
    'Elekiter Dragon Palace: DEF ↓ Affix+',
    2,
    requirements: <UniqueSkill>[elekiterDragonPalaceDefDownAffix],
  ),
  residenceOfTheThunderGodDragonEyeRefundBoost(
    'Residence of the Thunder God: Dragon Eye Refund Boost',
    2,
    requirements: <UniqueSkill>[residenceOfTheThunderGod],
  ),
  lightDragonsSigh(
    '''Light Star "Light Dragon's Sigh"''',
    3,
    requirements: <UniqueSkill>[wideOpenDragonEye],
  ),
  hagoromoLikeTheWindShieldConversion(
    'Hagoromo Like the Wind: Shield Conversion',
    2,
    requirements: <UniqueSkill>[hagoromoLikeTheWind2],
  ),
  thundercloudSticklebackDragonEyeBoost(
    'Thundercloud Stickleback: Dragon Eye Boost',
    2,
    requirements: <UniqueSkill>[thundercloudStickleback],
  ),
  eyeOfTheTyphoon(
    'Eye of the Typhoon',
    5,
    requirements: <UniqueSkill>[
      dragonfishsHagoromoEmergencyHeal,
      magicAttackCounter,
    ],
  ),
  magicAttackCounter2(
    'Magic Attack Counter+',
    2,
    requirements: <UniqueSkill>[magicAttackCounter],
  ),
  swimmerOfTheSeaOfMysteriousClouds2(
    'Swimmer of the Sea of Mysterious Clouds+',
    2,
    requirements: <UniqueSkill>[swimmerOfTheSeaOfMysteriousClouds],
  ),
  dragonfishDrillPersistentDefDownAffix(
    'Dragonfish Drill: Persistent DEF ↓ Affix',
    4,
    requirements: <UniqueSkill>[dragonfishDrillDefDownSlay],
  ),
  elekiterDragonPalaceDragonEyeDefDownBoost(
    'Elekiter Dragon Palace: Dragon Eye DEF ↓ Boost',
    2,
    requirements: <UniqueSkill>[elekiterDragonPalaceDefDownAffix2],
  ),
  paralysisCancel2(
    'Paralysis Cancel+',
    3,
    requirements: <UniqueSkill>[paralysisCancel],
  ),
  residenceOfTheThunderGodDragonEyeParBoost(
    'Residence of the Thunder God: Dragon Eye PAR Boost',
    2,
    requirements: <UniqueSkill>[residenceOfTheThunderGod],
  ),
  wideOpenDragonEye2(
    'Wide-Open Dragon Eye+',
    4,
    requirements: <UniqueSkill>[wideOpenDragonEye],
  ),
  dragonGodsStrike(
    "Dragon God's Strike",
    5,
    requirements: <UniqueSkill>[
      hagoromoLikeTheWind2,
      thundercloudSticklebackDragonEyeBoost,
    ],
  ),
  insulationGuard2(
    'Insulation Guard+',
    3,
    requirements: <UniqueSkill>[insulationGuard],
  ),
  ableSwimmingDragonfish(
    'Able-Swimming Dragonfish',
    4,
    requirements: <UniqueSkill>[whiskersOfTheDragonGodDragonEyeBoost],
  ),
  eyeOfTheTyphoonHurricaneGirl(
    'Eye of the Typhoon: Hurricane Girl',
    2,
    requirements: <UniqueSkill>[eyeOfTheTyphoon],
  ),
  hagoromoLikeTheWater2(
    'Hagoromo Like the Water+',
    3,
    requirements: <UniqueSkill>[
      hagoromoLikeTheWater,
      swimmerOfTheSeaOfMysteriousClouds2,
    ],
  ),
  messengerOfTheDragonGodShieldConversion(
    'Messenger of the Dragon God: Shield Conversion',
    2,
    requirements: <UniqueSkill>[messengerOfTheDragonGod2],
  ),
  lightDragonsSighParSlay(
    "Light Dragon's Sigh: PAR Slay",
    2,
    requirements: <UniqueSkill>[lightDragonsSigh],
  ),
  dragonGodsStrikeSuperParSlay(
    "Dragon God's Strike: Super PAR Slay",
    4,
    requirements: <UniqueSkill>[dragonGodsStrike],
  ),
  thundercloudSticklebackDragonEyeBoost2(
    'Thundercloud Stickleback: Dragon Eye Boost+',
    2,
    requirements: <UniqueSkill>[thundercloudSticklebackDragonEyeBoost],
  ),
  whiskersOfTheDragonGodDragonEyeBoost2(
    'Whiskers of the Dragon God: Dragon Eye Boost+',
    2,
    requirements: <UniqueSkill>[whiskersOfTheDragonGodDragonEyeBoost],
  ),
  ableSwimmingDragonfishBuffLossOddsDown(
    'Able-Swimming Dragonfish: Buff Loss Odds ↓',
    2,
    requirements: <UniqueSkill>[ableSwimmingDragonfish],
  ),
  magicAttackCounter3(
    'Magic Attack Counter++',
    2,
    requirements: <UniqueSkill>[magicAttackCounter2],
  ),
  swimmerOfTheSeaOfMysteriousCloudsRearPersistence(
    'Swimmer of the Sea of Mysterious Clouds: Rear Persistence',
    2,
    requirements: <UniqueSkill>[swimmerOfTheSeaOfMysteriousClouds2],
  ),
  dragonfishDrillPersistentDefDownAffix2(
    'Dragonfish Drill: Persistent DEF ↓ Affix+',
    3,
    requirements: <UniqueSkill>[dragonfishDrillPersistentDefDownAffix],
  ),
  paralysisCancel3(
    'Paralysis Cancel++',
    3,
    requirements: <UniqueSkill>[paralysisCancel2],
  ),
  dragonGodsStrikeRangeUp(
    "Dragon God's Strike: Range ↑",
    2,
    requirements: <UniqueSkill>[dragonGodsStrike],
  ),
  hagoromoLikeTheWater3(
    'Hagoromo Like the Water++',
    3,
    requirements: <UniqueSkill>[hagoromoLikeTheWater2],
  ),
  // Momiji skills
  shieldGuard('Shield Guard', 5),
  whiteWolfShieldBash('White Wolf Shield Bash', 3),
  patrolTengusWatchfulEyes("Patrol Tengu's Watchful Eyes", 3),
  shieldGuardGuardingBuffs(
    'Shield Guard: Guarding Buffs',
    2,
    requirements: <UniqueSkill>[shieldGuard],
  ),
  whiteWolfShieldBashBashMastery(
    'White Wolf Shield Bash: Bash Mastery',
    2,
    requirements: <UniqueSkill>[whiteWolfShieldBash],
  ),
  rabiesBite('Dog Sign "Rabies Bite"', 3),
  abilityToSeeAThousandRiAhead('Ability to See a Thousand Ri Ahead', 5),
  shieldGuardBetterProtection(
    'Shield Guard: Better Protection',
    2,
    requirements: <UniqueSkill>[shieldGuard],
  ),
  wideShieldGuard(
    'Wide Shield Guard',
    5,
    requirements: <UniqueSkill>[shieldGuard],
  ),
  whiteWolfShieldBashShkAffix(
    'White Wolf Shield Bash: SHK Affix',
    3,
    requirements: <UniqueSkill>[whiteWolfShieldBash],
  ),
  whiteWolfShieldBashDefScaling(
    'White Wolf Shield Bash: DEF Scaling',
    2,
    requirements: <UniqueSkill>[whiteWolfShieldBash],
  ),
  twoHanding('Two-Handing', 3, requirements: <UniqueSkill>[rabiesBite]),
  shieldGuardGuardingBuffs2(
    'Shield Guard: Guarding Buffs+',
    2,
    requirements: <UniqueSkill>[shieldGuardGuardingBuffs],
  ),
  shieldGuardCounter(
    'Shield Guard Counter',
    3,
    requirements: <UniqueSkill>[wideShieldGuard],
  ),
  protectorsOath(
    "Protector's Oath",
    3,
    requirements: <UniqueSkill>[wideShieldGuard],
  ),
  whiteWolfShieldBoomerang(
    'White Wolf Shield Boomerang',
    3,
    requirements: <UniqueSkill>[whiteWolfShieldBashDefScaling],
  ),
  expelleesCanaan(
    '''Mountain Nomad "Expellee's Canaan"''',
    3,
    requirements: <UniqueSkill>[twoHanding, patrolTengusWatchfulEyes],
  ),
  patrolTengusWatchfulEyes2(
    "Patrol Tengu's Watchful Eyes+",
    2,
    requirements: <UniqueSkill>[patrolTengusWatchfulEyes],
  ),
  abilityToSeeAThousandRiAhead2(
    'Ability to See a Thousand Ri Ahead+',
    3,
    requirements: <UniqueSkill>[abilityToSeeAThousandRiAhead],
  ),
  shieldGuardBetterProtection2(
    'Shield Guard: Better Protection+',
    2,
    requirements: <UniqueSkill>[shieldGuardBetterProtection],
  ),
  wideShieldGuardGuardingBuffs(
    'Wide Shield Guard: Guarding Buffs',
    2,
    requirements: <UniqueSkill>[wideShieldGuard],
  ),
  protectorsCounteroffensive(
    "Protector's Counteroffensive",
    3,
    requirements: <UniqueSkill>[protectorsOath],
  ),
  whiteWolfShieldBashShkOath(
    'White Wolf Shield Bash: SHK Oath',
    2,
    requirements: <UniqueSkill>[protectorsOath, whiteWolfShieldBashShkAffix],
  ),
  highPositionMistStance(
    'High Position - Mist Stance',
    2,
    requirements: <UniqueSkill>[twoHanding],
  ),
  lowPositionPreparedStance(
    'Low Position - Prepared Stance',
    3,
    requirements: <UniqueSkill>[twoHanding],
  ),
  patrolTengusWatchfulEyesShieldConversion(
    "Patrol Tengu's Watchful Eyes: Shield Conversion",
    2,
    requirements: <UniqueSkill>[patrolTengusWatchfulEyes2],
  ),
  shieldGuardSelfProtection(
    'Shield Guard: Self-Protection',
    3,
    requirements: <UniqueSkill>[
      shieldGuardGuardingBuffs2,
      shieldGuardBetterProtection2,
    ],
  ),
  wideShieldGuardBetterProtection(
    'Wide Shield Guard: Better Protection',
    2,
    requirements: <UniqueSkill>[wideShieldGuard],
  ),
  shieldGuardCounter2(
    'Shield Guard Counter+',
    2,
    requirements: <UniqueSkill>[shieldGuardCounter, protectorsCounteroffensive],
  ),
  protectorsEndurance(
    "Protector's Endurance",
    2,
    requirements: <UniqueSkill>[protectorsOath],
  ),
  whiteWolfShieldBoomerangBoomerangMastery(
    'White Wolf Shield Boomerang: Boomerang Mastery',
    2,
    requirements: <UniqueSkill>[whiteWolfShieldBoomerang],
  ),
  expelleesCanaanEvaDownSlay(
    "Expellee's Canaan: EVA ↓ Slay",
    2,
    requirements: <UniqueSkill>[expelleesCanaan],
  ),
  abilityToSeeAThousandRiAhead3(
    'Ability to See a Thousand Ri Ahead++',
    3,
    requirements: <UniqueSkill>[abilityToSeeAThousandRiAhead2],
  ),
  wideShieldGuardSelfProtection(
    'Wide Shield Guard: Self-Protection',
    3,
    requirements: <UniqueSkill>[
      wideShieldGuardBetterProtection,
      wideShieldGuardGuardingBuffs2,
    ],
  ),
  wideShieldGuardGuardingBuffs2(
    'Wide Shield Guard: Guarding Buffs+',
    2,
    requirements: <UniqueSkill>[wideShieldGuardGuardingBuffs],
  ),
  protectorsDetermination(
    "Protector's Determination",
    5,
    requirements: <UniqueSkill>[protectorsCounteroffensive],
  ),
  whiteWolfShieldBoomerangDefScaling(
    'White Wolf Shield Boomerang: DEF Scaling',
    2,
    requirements: <UniqueSkill>[whiteWolfShieldBoomerangBoomerangMastery],
  ),
  astonishingSwordplay(
    'Astonishing Swordplay',
    2,
    requirements: <UniqueSkill>[highPositionMistStance],
  ),
  tengusSecretSword(
    "Tengu's Secret Sword",
    4,
    requirements: <UniqueSkill>[lowPositionPreparedStance],
  ),
  shieldbearersResolve(
    "Shieldbearer's Resolve",
    4,
    requirements: <UniqueSkill>[
      shieldGuardSelfProtection,
      wideShieldGuardSelfProtection,
    ],
  ),
  whiteWolfShieldBoomerangAccurateThrow(
    'White Wolf Shield Boomerang: Accurate Throw',
    2,
    requirements: <UniqueSkill>[whiteWolfShieldBoomerangBoomerangMastery],
  ),
  chewingSatisfaction(
    'Fang Sign "Chewing Satisfaction"',
    3,
    requirements: <UniqueSkill>[expelleesCanaanEvaDownSlay],
  ),
  // Tenshi skills
  worldCreationPress('Keystone "World Creation Press"', 3),
  guardingKeystones('Guarding Keystones', 3),
  rebelliousCelestialsProvocation("Rebellious Celestial's Provocation", 3),
  worldCreationPressHardeningAugment(
    'World Creation Press: Hardening Augment',
    2,
    requirements: <UniqueSkill>[worldCreationPress],
  ),
  stonePillarOfRighteousPunishment(
    'Stone Pillar of Righteous Punishment',
    3,
    requirements: <UniqueSkill>[worldCreationPress],
  ),
  michimisHermitPeach("Michimi's Hermit Peach", 4),
  notBotheredOneBit(
    'Not Bothered One Bit',
    3,
    requirements: <UniqueSkill>[worldCreationPressHardeningAugment],
  ),
  worldCreationPressBuffsToPow(
    'World Creation Press: Buffs to POW',
    2,
    requirements: <UniqueSkill>[worldCreationPress],
  ),
  guardingKeystones2(
    'Guarding Keystones+',
    2,
    requirements: <UniqueSkill>[guardingKeystones],
  ),
  rebelliousCelestialsOpeningProvocation(
    "Rebellious Celestial's Opening Provocation",
    3,
    requirements: <UniqueSkill>[rebelliousCelestialsProvocation],
  ),
  awakeningOfTheEarthSpirits('Awakening of the Earth Spirits', 3),
  stonePillarOfRighteousPunishmentRequiredDamageDown(
    'Stone Pillar of Righteous Punishment: Required Damage ↓',
    2,
    requirements: <UniqueSkill>[stonePillarOfRighteousPunishment],
  ),
  stonePillarsProtection(
    "Stone Pillar's Protection",
    2,
    requirements: <UniqueSkill>[stonePillarOfRighteousPunishment],
  ),
  stateOfFreedomFromWorldlyThoughts(
    'Spirit Sign "State of Freedom from Worldly Thoughts"',
    4,
    requirements: <UniqueSkill>[
      stonePillarOfRighteousPunishment,
      guardingKeystones,
    ],
  ),
  swordOfNeitherPerceptionNorNonPerception(
    'Non-Perception "Sword of Neither Perception nor Non-Perception"',
    4,
    requirements: <UniqueSkill>[guardingKeystones],
  ),
  powerfulProvocation(
    'Powerful Provocation',
    4,
    requirements: <UniqueSkill>[rebelliousCelestialsProvocation],
  ),
  michimisHermitPeach2(
    "Michimi's Hermit Peach+",
    4,
    requirements: <UniqueSkill>[michimisHermitPeach],
  ),
  notBotheredOneBit2(
    'Not Bothered One Bit+',
    2,
    requirements: <UniqueSkill>[notBotheredOneBit],
  ),
  swordOfPleasureAfterHardship(
    'Earthquake "Sword of Pleasure After Hardship"',
    3,
    requirements: <UniqueSkill>[worldCreationPressBuffsToPow],
  ),
  stonePillarOfRighteousPunishmentShkChanceUp(
    'Stone Pillar of Righteous Punishment: SHK Chance ↑',
    2,
    requirements: <UniqueSkill>[
      stonePillarOfRighteousPunishmentRequiredDamageDown,
      stonePillarsProtection,
    ],
  ),
  damageTakenDownIfPar(
    'Damage Taken ↓ if PAR',
    4,
    requirements: <UniqueSkill>[stateOfFreedomFromWorldlyThoughts],
  ),
  damageDealtUpIfHvy(
    'Damage Dealt ↑ if HVY',
    4,
    requirements: <UniqueSkill>[stateOfFreedomFromWorldlyThoughts],
  ),
  guardingKeystones3(
    'Guarding Keystones++',
    2,
    requirements: <UniqueSkill>[guardingKeystones2],
  ),
  rebelliousCelestialsOpeningProvocation2(
    "Rebellious Celestial's Opening Provocation+",
    3,
    requirements: <UniqueSkill>[rebelliousCelestialsOpeningProvocation],
  ),
  rebelliousCelestialsHarshWords(
    "Rebellious Celestial's Harsh Words",
    4,
    requirements: <UniqueSkill>[rebelliousCelestialsOpeningProvocation],
  ),
  awakeningOfTheEarthSpirits2(
    'Awakening of the Earth Spirits+',
    2,
    requirements: <UniqueSkill>[awakeningOfTheEarthSpirits],
  ),
  swordOfPleasureAfterHardshipHardeningAugment(
    'Sword of Pleasure After Hardship: Hardening Augment',
    2,
    requirements: <UniqueSkill>[swordOfPleasureAfterHardship],
  ),
  stonePillarOfRighteousPunishmentRequiredDamageDown2(
    'Stone Pillar of Righteous Punishment: Required Damage ↓+',
    2,
    requirements: <UniqueSkill>[
      stonePillarOfRighteousPunishmentRequiredDamageDown,
    ],
  ),
  stonePillarsProtection2(
    "Stone Pillar's Protection+",
    2,
    requirements: <UniqueSkill>[stonePillarsProtection],
  ),
  kashimaProtection(
    'Kashima Protection',
    5,
    requirements: <UniqueSkill>[stateOfFreedomFromWorldlyThoughts],
  ),
  swordOfNeitherPerceptionNorNonPerceptionBuffSeal(
    'Sword of Neither Perception nor Non-Perception: Buff Seal',
    3,
    requirements: <UniqueSkill>[swordOfNeitherPerceptionNorNonPerception],
  ),
  qianKunEarthquakeStrike(
    'Earth Sign "Qian & Kun Earthquake Strike"',
    3,
    requirements: <UniqueSkill>[
      swordOfNeitherPerceptionNorNonPerception,
      tryTryAgain,
    ],
  ),
  coerciveProvocation(
    'Coercive Provocation',
    4,
    requirements: <UniqueSkill>[powerfulProvocation],
  ),
  michimisHermitPeach3(
    "Michimi's Hermit Peach++",
    4,
    requirements: <UniqueSkill>[michimisHermitPeach2],
  ),
  swordOfPleasureAfterHardshipPartyHardeningAugment(
    'Sword of Pleasure After Hardship: Party Hardening Augment',
    2,
    requirements: <UniqueSkill>[swordOfPleasureAfterHardshipHardeningAugment],
  ),
  swordOfPleasureAfterHardshipActivationSpeedUp(
    'Sword of Pleasure After Hardship: Activation Speed ↑',
    2,
    requirements: <UniqueSkill>[swordOfPleasureAfterHardship],
  ),
  stonePillarOfRighteousPunishmentRecoveryAugment(
    'Stone Pillar of Righteous Punishment: Recovery Augment',
    2,
    requirements: <UniqueSkill>[stonePillarOfRighteousPunishmentShkChanceUp],
  ),
  damageTakenDownIfPar2(
    'Damage Taken ↓ if PAR+',
    2,
    requirements: <UniqueSkill>[damageTakenDownIfPar],
  ),
  damageDealtUpIfHvy2(
    'Damage Dealt ↑ if HVY+',
    2,
    requirements: <UniqueSkill>[damageDealtUpIfHvy],
  ),
  qianKunEarthquakeStrikeDeadlyDoubleStrike(
    'Qian & Kun Earthquake Strike: Deadly Double Strike',
    3,
    requirements: <UniqueSkill>[qianKunEarthquakeStrike],
  ),
  awakeningOfTheEarthSpiritsShieldConversion(
    'Awakening of the Earth Spirits: Shield Conversion',
    2,
    requirements: <UniqueSkill>[awakeningOfTheEarthSpirits2],
  ),
  swordOfPleasureAfterHardshipPartyRecoveryAugment(
    'Sword of Pleasure After Hardship: Party Recovery Augment',
    2,
    requirements: <UniqueSkill>[swordOfPleasureAfterHardshipHardeningAugment],
  ),
  stonePillarOfRighteousPunishmentRecoveryAugment2(
    'Stone Pillar of Righteous Punishment: Recovery Augment+',
    2,
    requirements: <UniqueSkill>[
      stonePillarOfRighteousPunishmentRecoveryAugment,
    ],
  ),
  kashimaProtectionTakemikazuchisDivineProtection(
    "Kashima Protection: Takemikazuchi's Divine Protection",
    3,
    requirements: <UniqueSkill>[kashimaProtection],
  ),
  swordOfNeitherPerceptionNorNonPerceptionTemperamentAbsorption(
    'Sword of Neither Perception nor Non-Perception: Temperament Absorption',
    3,
    requirements: <UniqueSkill>[
      swordOfNeitherPerceptionNorNonPerceptionBuffSeal,
    ],
  ),
  michimisHermitPeach4(
    "Michimi's Hermit Peach+++",
    4,
    requirements: <UniqueSkill>[michimisHermitPeach3],
  ),
  // Yuyuko skills
  resurrectionButterfly10Reflowering(
    'Resurrection Butterfly -10% Reflowering-',
    3,
  ),
  ghostlyPrincess('Ghostly Princess', 3),
  oneWhoGovernsDeath('One Who Governs Death', 3),
  resurrectionButterfly10Reflowering10RefloweringPrincess(
    'Resurrection Butterfly -10% Reflowering-: 10% Reflowering Princess',
    2,
    requirements: <UniqueSkill>[resurrectionButterfly10Reflowering],
  ),
  ghostlyDreamButterfly(
    'Sign I "Ghostly Dream Butterfly"',
    3,
    requirements: <UniqueSkill>[ghostlyPrincess],
  ),
  inkBlackSakuraSeal(
    'Sakura Sign "Ink-Black Sakura -Seal-"',
    3,
    requirements: <UniqueSkill>[ghostlyPrincess],
  ),
  saigyouAyakashisSeal("Saigyou Ayakashi's Seal", 5),
  agelessDream('Spirit Sign "Ageless Dream"', 3),
  resurrectionButterfly30Reflowering(
    'Resurrection Butterfly -30% Reflowering-',
    3,
    requirements: <UniqueSkill>[resurrectionButterfly10Reflowering],
  ),
  princesssMelancholy(
    "Princess's Melancholy",
    3,
    requirements: <UniqueSkill>[ghostlyPrincess],
  ),
  inkBlackSakuraSealSealBoost(
    'Ink-Black Sakura -Seal-: Seal Boost',
    2,
    requirements: <UniqueSkill>[inkBlackSakuraSeal],
  ),
  oneWhoGovernsDeath2(
    'One Who Governs Death+',
    2,
    requirements: <UniqueSkill>[oneWhoGovernsDeath],
  ),
  agelessDreamDthChanceUp(
    'Ageless Dream: DTH Chance ↑',
    2,
    requirements: <UniqueSkill>[agelessDream],
  ),
  resurrectionButterfly30Reflowering30RefloweringPrincess(
    'Resurrection Butterfly -30% Reflowering-: 30% Reflowering Princess',
    3,
    requirements: <UniqueSkill>[resurrectionButterfly30Reflowering],
  ),
  ghostlyDreamButterflyButterflyDelusion(
    'Ghostly Dream Butterfly: Butterfly Delusion',
    3,
    requirements: <UniqueSkill>[ghostlyDreamButterfly],
  ),
  inkBlackSakuraSelfLoss(
    'Sakura Sign "Ink-Black Sakura -Self-Loss-"',
    3,
    requirements: <UniqueSkill>[inkBlackSakuraSeal],
  ),
  saigyouAyakashisSeal2(
    "Saigyou Ayakashi's Seal+",
    5,
    requirements: <UniqueSkill>[
      inkBlackSakuraSealSealBoost,
      saigyouAyakashisSeal,
    ],
  ),
  swallowtailCrestLance(
    'Swallowtail Crest Lance',
    3,
    requirements: <UniqueSkill>[managerOfGhosts2, oneWhoGovernsDeath2],
  ),
  oneWhoGovernsDeathRearPersistence(
    'One Who Governs Death: Rear Persistence',
    2,
    requirements: <UniqueSkill>[oneWhoGovernsDeath2],
  ),
  resurrectionButterfly50Reflowering(
    'Resurrection Butterfly -50% Reflowering-',
    3,
    requirements: <UniqueSkill>[resurrectionButterfly30Reflowering],
  ),
  butterflyTemptation(
    'Butterfly Temptation',
    3,
    requirements: <UniqueSkill>[
      resurrectionButterfly30Reflowering30RefloweringPrincess,
      ghostlyDreamButterflyButterflyDelusion,
    ],
  ),
  princesssMelancholy2(
    "Princess's Melancholy+",
    3,
    requirements: <UniqueSkill>[princesssMelancholy],
  ),
  inkBlackSakuraSelfLossSelfLossBoost(
    'Ink-Black Sakura -Self-Loss-: Self-Loss Boost',
    2,
    requirements: <UniqueSkill>[inkBlackSakuraSelfLoss],
  ),
  managerOfGhostsShieldConversion(
    'Manager of Ghosts: Shield Conversion',
    2,
    requirements: <UniqueSkill>[managerOfGhosts2],
  ),
  oneWhoGovernsDeathLightOfTheUnborn(
    'One Who Governs Death: Light of the Unborn',
    2,
    requirements: <UniqueSkill>[oneWhoGovernsDeath2],
  ),
  ticketToTheAgelessLand(
    'Lifespan "Ticket to the Ageless Land"',
    3,
    requirements: <UniqueSkill>[
      oneWhoGovernsDeathRearPersistence,
      agelessDreamDthChanceUp,
    ],
  ),
  resurrectionButterfly50Reflowering50RefloweringPrincess(
    'Resurrection Butterfly -50% Reflowering-: 50% Reflowering Princess',
    4,
    requirements: <UniqueSkill>[resurrectionButterfly50Reflowering],
  ),
  ghostlyDreamButterflyButterflyDelusion2(
    'Ghostly Dream Butterfly: Butterfly Delusion+',
    3,
    requirements: <UniqueSkill>[ghostlyDreamButterflyButterflyDelusion],
  ),
  inkBlackSakuraSpringSleep(
    'Sakura Sign "Ink-Black Sakura -Spring Sleep-"',
    3,
    requirements: <UniqueSkill>[inkBlackSakuraSelfLoss],
  ),
  saigyouAyakashisSeal3(
    "Saigyou Ayakashi's Seal++",
    5,
    requirements: <UniqueSkill>[
      inkBlackSakuraSelfLossSelfLossBoost,
      saigyouAyakashisSeal2,
    ],
  ),
  swallowtailCrestLanceGuardPierce(
    'Swallowtail Crest Lance: Guard Pierce',
    2,
    requirements: <UniqueSkill>[swallowtailCrestLance],
  ),
  resurrectionButterfly80Reflowering(
    'Resurrection Butterfly -80% Reflowering-',
    3,
    requirements: <UniqueSkill>[resurrectionButterfly50Reflowering],
  ),
  butterflyTemptation2(
    'Butterfly Temptation+',
    2,
    requirements: <UniqueSkill>[butterflyTemptation],
  ),
  princesssMelancholy3(
    "Princess's Melancholy++",
    4,
    requirements: <UniqueSkill>[princesssMelancholy2],
  ),
  inkBlackSakuraSpringSleepSpringSleepBoost(
    'Ink-Black Sakura -Spring Sleep-: Spring Sleep Boost',
    2,
    requirements: <UniqueSkill>[inkBlackSakuraSpringSleep],
  ),
  outOfSeasonFullBloomResurrectionSakura(
    'Out-of-Season Full-Bloom Resurrection Sakura',
    3,
    requirements: <UniqueSkill>[grandPresence3, ticketToTheAgelessLand],
  ),
  resurrectionArtsImperfection(
    'Resurrection Arts -Imperfection-',
    5,
    requirements: <UniqueSkill>[
      oneWhoGovernsDeathLightOfTheUnborn,
      resurrectionButterfly80Reflowering,
    ],
  ),
  resurrectionButterfly80Reflowering80RefloweringPrincess(
    'Resurrection Butterfly -80% Reflowering-: 80% Reflowering Princess',
    5,
    requirements: <UniqueSkill>[resurrectionButterfly80Reflowering],
  ),
  perfectInkBlackSakuraBloom(
    'Sakura Sign "Perfect Ink-Black Sakura -Bloom-"',
    5,
    requirements: <UniqueSkill>[inkBlackSakuraSpringSleep],
  ),
  saigyouAyakashisSeal4(
    "Saigyou Ayakashi's Seal+++",
    5,
    requirements: <UniqueSkill>[saigyouAyakashisSeal3],
  ),
  // Mokou skills
  regeneration('Regeneration', 5),
  blazingBird('Blazing Bird', 3),
  selfHarmingFireTalons('Self-Harming Fire Talons', 3),
  blazing('Blazing', 3),
  curseOfTsukiNoIwakasa(
    'Prescribed "Curse of Tsuki no Iwakasa"',
    3,
    requirements: <UniqueSkill>[regeneration],
  ),
  resurrection('Resurrection', 7, requirements: <UniqueSkill>[regeneration]),
  selfHarmingFireTalonsWoundsToPow(
    'Self-Harming Fire Talons: Wounds to POW',
    2,
    requirements: <UniqueSkill>[selfHarmingFireTalons],
  ),
  alongsideKeine('Alongside Keine', 3),
  regeneration2('Regeneration+', 3, requirements: <UniqueSkill>[regeneration]),
  imperishableShooting(
    'Imperishable Shooting',
    3,
    requirements: <UniqueSkill>[resurrection, blazingBird],
  ),
  expiationThroughSelfPunishment(
    'Expiation Through Self-Punishment',
    3,
    requirements: <UniqueSkill>[blazingBird],
  ),
  desperateClaw(
    'Claw Sign "Desperate Claw"',
    3,
    requirements: <UniqueSkill>[selfHarmingFireTalons],
  ),
  eleventhHoursReserves(
    "Eleventh Hour's Reserves",
    3,
    requirements: <UniqueSkill>[curseOfTsukiNoIwakasa],
  ),
  curseOfTsukiNoIwakasaAtkDownSlay(
    'Curse of Tsuki no Iwakasa: ATK ↓ Slay',
    2,
    requirements: <UniqueSkill>[curseOfTsukiNoIwakasa],
  ),
  restorativeRegeneration(
    'Restorative Regeneration',
    2,
    requirements: <UniqueSkill>[regeneration],
  ),
  revitalizingRegeneration(
    'Revitalizing Regeneration',
    2,
    requirements: <UniqueSkill>[regeneration2],
  ),
  resurrection2('Resurrection+', 3, requirements: <UniqueSkill>[resurrection]),
  fireBirdHouyokuTenshou(
    'Undying "Fire Bird -Houyoku Tenshou-"',
    3,
    requirements: <UniqueSkill>[blazingBird],
  ),
  selfHarmingFireTalonsWoundGainUp(
    'Self-Harming Fire Talons: Wound Gain ↑',
    2,
    requirements: <UniqueSkill>[selfHarmingFireTalonsWoundsToPow],
  ),
  immortalitysRecklessSacrifice(
    '''Regretful Life "Immortality's Reckless Sacrifice"''',
    3,
    requirements: <UniqueSkill>[selfHarmingFireTalonsWoundsToPow],
  ),
  desperateClawHpDrain(
    'Desperate Claw: HP Drain',
    3,
    requirements: <UniqueSkill>[desperateClaw],
  ),
  selfInjuryRegeneration(
    'Self-Injury Regeneration',
    4,
    requirements: <UniqueSkill>[selfHarmingFireTalons],
  ),
  eleventhHoursVigor(
    "Eleventh Hour's Vigor",
    3,
    requirements: <UniqueSkill>[eleventhHoursReserves],
  ),
  xuFusSpacetime(
    '''Undying "Xu Fu's Spacetime"''',
    5,
    requirements: <UniqueSkill>[
      restorativeRegeneration,
      revitalizingRegeneration,
    ],
  ),
  regeneration3(
    'Regeneration++',
    3,
    requirements: <UniqueSkill>[regeneration2],
  ),
  imperishableShooting2(
    'Imperishable Shooting+',
    2,
    requirements: <UniqueSkill>[
      resurrection2,
      fireBirdHouyokuTenshou,
      imperishableShooting,
    ],
  ),
  expiationThroughSelfPunishment2(
    'Expiation Through Self-Punishment+',
    2,
    requirements: <UniqueSkill>[
      expiationThroughSelfPunishment,
      selfHarmingFireTalonsWoundGainUp,
    ],
  ),
  desperateClawWoundsToMultiplierUp(
    'Desperate Claw: Wounds to Multiplier ↑',
    2,
    requirements: <UniqueSkill>[desperateClaw],
  ),
  selfDestructiveFlameTornado(
    'Blaze Sign "Self-Destructive Flame Tornado"',
    4,
    requirements: <UniqueSkill>[desperateClawHpDrain],
  ),
  blazing2('Blazing+', 2, requirements: <UniqueSkill>[blazing]),
  eleventhHoursReserves2(
    "Eleventh Hour's Reserves+",
    2,
    requirements: <UniqueSkill>[eleventhHoursReserves],
  ),
  curseOfTsukiNoIwakasaDebuffUp(
    'Curse of Tsuki no Iwakasa: Debuff ↑',
    3,
    requirements: <UniqueSkill>[curseOfTsukiNoIwakasaAtkDownSlay],
  ),
  resurrection3(
    'Resurrection++',
    3,
    requirements: <UniqueSkill>[resurrection2],
  ),
  fireBirdLegendOfImmortality(
    'Fire Bird -Legend of Immortality-',
    3,
    requirements: <UniqueSkill>[fireBirdHouyokuTenshou],
  ),
  immortalitysRecklessSacrificeBuffAugment(
    "Immortality's Reckless Sacrifice: Buff Augment",
    2,
    requirements: <UniqueSkill>[immortalitysRecklessSacrifice],
  ),
  selfDestructiveFlameTornadoLowHpBoost(
    'Self-Destructive Flame Tornado: Low HP Boost',
    3,
    requirements: <UniqueSkill>[selfDestructiveFlameTornado],
  ),
  selfInjuryRegeneration2(
    'Self-Injury Regeneration+',
    3,
    requirements: <UniqueSkill>[
      selfDestructiveFlameTornado,
      selfInjuryRegeneration,
    ],
  ),
  alongsideKeine2(
    'Alongside Keine+',
    2,
    requirements: <UniqueSkill>[alongsideKeine],
  ),
  blazingShieldConversion(
    'Blazing: Shield Conversion',
    2,
    requirements: <UniqueSkill>[blazing2],
  ),
  southWindClearSkyFujiyamaVolcano(
    'Hourai "South Wind, Clear Sky -Fujiyama Volcano-"',
    5,
    requirements: <UniqueSkill>[curseOfTsukiNoIwakasaDebuffUp, xuFusSpacetime],
  ),
  xuFusSpacetimeVitalityRefund(
    "Xu Fu's Spacetime: Vitality Refund",
    2,
    requirements: <UniqueSkill>[xuFusSpacetime],
  ),
  regeneration4(
    'Regeneration+++',
    3,
    requirements: <UniqueSkill>[regeneration3],
  ),
  expiationThroughSelfPunishment3(
    'Expiation Through Self-Punishment++',
    3,
    requirements: <UniqueSkill>[
      expiationThroughSelfPunishment2,
      immortalitysRecklessSacrificeBuffAugment,
    ],
  ),
  untilThisLifeRepeatedCountlessTimesBurnsAway(
    'Until This Life, Repeated Countless Times, Burns Away',
    5,
    requirements: <UniqueSkill>[desperateClawWoundsToMultiplierUp],
  ),
  selfDestructiveFlameTornadoBurningAwayTogether(
    'Self-Destructive Flame Tornado: Burning Away Together',
    3,
    requirements: <UniqueSkill>[selfDestructiveFlameTornado],
  ),
  southWindClearSkyFujiyamaVolcanoResurrectionsToPow(
    'South Wind, Clear Sky -Fujiyama Volcano-: Resurrections to POW',
    3,
    requirements: <UniqueSkill>[
      eleventhHoursReserves2,
      southWindClearSkyFujiyamaVolcano,
    ],
  ),
  southWindClearSkyFujiyamaVolcanoPartyRecovery(
    'South Wind, Clear Sky -Fujiyama Volcano-: Party Recovery',
    3,
    requirements: <UniqueSkill>[southWindClearSkyFujiyamaVolcano],
  ),
  imperishableShooting3(
    'Imperishable Shooting++',
    2,
    requirements: <UniqueSkill>[
      resurrection3,
      fireBirdLegendOfImmortality,
      imperishableShooting2,
    ],
  ),
  fireBirdAtkDownSlay(
    'Fire Bird ATK ↓ Slay',
    2,
    requirements: <UniqueSkill>[fireBirdLegendOfImmortality],
  ),
  untilThisLifeRepeatedCountlessTimesBurnsAwayStatUpAugment(
    'Until This Life, Repeated Countless Times, Burns Away: Stat ↑ Augment',
    2,
    requirements: <UniqueSkill>[untilThisLifeRepeatedCountlessTimesBurnsAway],
  ),
  // Kokoro skills
  maskOfEmotionJoy('Mask of Emotion - Joy', 2),
  maskOfEmotionAnger('Mask of Emotion - Anger', 2),
  maskOfEmotionMelancholy('Mask of Emotion - Melancholy', 2),
  enrapturedHyottokoMask(
    'Enraptured Hyottoko Mask',
    3,
    requirements: <UniqueSkill>[maskOfEmotionJoy],
  ),
  roaringYoukaiFoxMask(
    'Roaring Youkai Fox Mask',
    3,
    requirements: <UniqueSkill>[maskOfEmotionAnger],
  ),
  sighingOsakabeMask(
    'Sighing Osakabe Mask',
    3,
    requirements: <UniqueSkill>[maskOfEmotionMelancholy],
  ),
  controlOfJoy(
    'Control of Joy',
    4,
    requirements: <UniqueSkill>[maskOfEmotionJoy],
  ),
  enrapturedHyottokoMaskJoyfulMagDownSlay(
    'Enraptured Hyottoko Mask: Joyful MAG ↓ Slay',
    2,
    requirements: <UniqueSkill>[enrapturedHyottokoMask],
  ),
  kokoroRoulette(
    'Kokoro Roulette',
    3,
    requirements: <UniqueSkill>[maskOfEmotionAnger],
  ),
  controlOfAnger(
    'Control of Anger',
    4,
    requirements: <UniqueSkill>[maskOfEmotionAnger],
  ),
  controlOfMelancholy(
    'Control of Melancholy',
    4,
    requirements: <UniqueSkill>[maskOfEmotionMelancholy],
  ),
  intensePainsMelancholy(
    "Intense Pain's Melancholy",
    4,
    requirements: <UniqueSkill>[maskOfEmotionMelancholy],
  ),
  enrapturedHyottokoMaskJoyfulMagDownChanceUp(
    'Enraptured Hyottoko Mask: Joyful MAG ↓ Chance ↑',
    2,
    requirements: <UniqueSkill>[
      enrapturedHyottokoMask,
      enrapturedHyottokoMaskJoyfulMagDownSlay,
    ],
  ),
  kokoroRouletteEmotionlessReaction(
    'Kokoro Roulette: Emotionless Reaction',
    3,
    requirements: <UniqueSkill>[kokoroRoulette],
  ),
  roaringYoukaiFoxMaskTurnGaugeDrain(
    'Roaring Youkai Fox Mask: Turn Gauge Drain',
    4,
    requirements: <UniqueSkill>[roaringYoukaiFoxMask],
  ),
  aestheticCounter(
    'Aesthetic Counter',
    3,
    requirements: <UniqueSkill>[roaringYoukaiFoxMask],
  ),
  theManOfQiWorriesAboutTheEarth(
    'Melancholy Mask "The Man of Qi Worries about the Earth"',
    5,
    requirements: <UniqueSkill>[sighingOsakabeMask],
  ),
  theMelancholicWorldIsAMelancholicCart(
    'Melancholy Sign "The Melancholic World is a Melancholic Cart"',
    3,
    requirements: <UniqueSkill>[intensePainsMelancholy, controlOfMelancholy],
  ),
  joyfulStep('Joyful Step', 2, requirements: <UniqueSkill>[controlOfJoy]),
  enrapturedHyottokoMaskJoyfulDamageBuff(
    'Enraptured Hyottoko Mask: Joyful Damage Buff',
    2,
    requirements: <UniqueSkill>[enrapturedHyottokoMaskJoyfulMagDownSlay],
  ),
  invigoratedKagurajishi(
    'Joy Sign "Invigorated Kagurajishi"',
    3,
    requirements: <UniqueSkill>[
      enrapturedHyottokoMaskJoyfulMagDownSlay,
      kokoroRoulette,
    ],
  ),
  kokoroRouletteAwkwardShowOfEmotions(
    'Kokoro Roulette: Awkward Show of Emotions',
    2,
    requirements: <UniqueSkill>[kokoroRoulette],
  ),
  angerOutlet('Anger Outlet', 2, requirements: <UniqueSkill>[controlOfAnger]),
  aestheticCounterAestheticsOfAnger(
    'Aesthetic Counter: Aesthetics of Anger',
    3,
    requirements: <UniqueSkill>[aestheticCounter],
  ),
  aestheticCounterAestheticsOfMelancholy(
    'Aesthetic Counter: Aesthetics of Melancholy',
    4,
    requirements: <UniqueSkill>[
      aestheticCounter,
      theManOfQiWorriesAboutTheEarth,
    ],
  ),
  melancholicDeliberation(
    'Melancholic Deliberation',
    2,
    requirements: <UniqueSkill>[controlOfMelancholy],
  ),
  intensePainsMelancholy2(
    "Intense Pain's Melancholy+",
    3,
    requirements: <UniqueSkill>[intensePainsMelancholy],
  ),
  delightedLionMask(
    'Delighted Lion Mask',
    3,
    requirements: <UniqueSkill>[enrapturedHyottokoMaskJoyfulMagDownChanceUp],
  ),
  invigoratedKagurajishiTumultuousLion(
    'Invigorated Kagurajishi: Tumultuous Lion',
    4,
    requirements: <UniqueSkill>[invigoratedKagurajishi],
  ),
  invigoratedKagurajishiHeroicLion(
    'Invigorated Kagurajishi: Heroic Lion',
    4,
    requirements: <UniqueSkill>[invigoratedKagurajishi],
  ),
  maskOfAnAngryHatedWolf(
    'Anger Sign "Mask of an Angry Hated Wolf"',
    3,
    requirements: <UniqueSkill>[roaringYoukaiFoxMaskTurnGaugeDrain],
  ),
  aestheticCounterGracefulCounter(
    'Aesthetic Counter: Graceful Counter',
    3,
    requirements: <UniqueSkill>[aestheticCounter],
  ),
  theManOfQiWorriesAboutTheEarthCombinedAilmentSlay(
    'The Man of Qi Worries about the Earth: Combined Ailment Slay',
    3,
    requirements: <UniqueSkill>[theManOfQiWorriesAboutTheEarth],
  ),
  melancholicOgressMask(
    'Melancholic Ogress Mask',
    5,
    requirements: <UniqueSkill>[sighingOsakabeMask],
  ),
  fourHumorsFengShuiArt(
    '''Mask Wind Sign "Four Humors' Feng Shui Art"''',
    5,
    requirements: <UniqueSkill>[
      theMelancholicWorldIsAMelancholicCart,
      melancholicDeliberation,
    ],
  ),
  intenseJoy('Intense Joy', 2, requirements: <UniqueSkill>[joyfulStep]),
  delightedLionMaskJoyfulStatBoost(
    'Delighted Lion Mask: Joyful Stat Boost',
    3,
    requirements: <UniqueSkill>[delightedLionMask],
  ),
  fourHumorsPossession(
    'Possession "Four Humors Possession"',
    3,
    requirements: <UniqueSkill>[
      invigoratedKagurajishiTumultuousLion,
      invigoratedKagurajishiHeroicLion,
    ],
  ),
  intenseAnger('Intense Anger', 2, requirements: <UniqueSkill>[angerOutlet]),
  danceOfTheEmptyHeartedMasksNohOfDarkness(
    'Dance of the Empty-Hearted Masks: Noh of Darkness',
    3,
    requirements: <UniqueSkill>[
      aestheticCounterGracefulCounter,
      theManOfQiWorriesAboutTheEarthCombinedAilmentSlay,
    ],
  ),
  intenseMelancholy(
    'Intense Melancholy',
    4,
    requirements: <UniqueSkill>[melancholicDeliberation],
  ),
  intensePainsMelancholy3(
    "Intense Pain's Melancholy++",
    3,
    requirements: <UniqueSkill>[intensePainsMelancholy2],
  ),
  fourHumorsPossessionFourHumorsChaos(
    "Four Humors Possession: Four Humors' Chaos",
    5,
    requirements: <UniqueSkill>[intenseJoy, fourHumorsPossession],
  ),
  fourHumorsPossession66EmotionsCombined(
    'Four Humors Possession: 66 Emotions Combined',
    4,
    requirements: <UniqueSkill>[fourHumorsPossession, intenseAnger],
  ),
  maskOfAnAngryHatedWolfTurnGaugeSlay(
    'Mask of an Angry Hated Wolf: Turn Gauge Slay',
    4,
    requirements: <UniqueSkill>[maskOfAnAngryHatedWolf],
  ),
  nohOfDarknessImpromptuKagura(
    'Noh of Darkness: Impromptu Kagura',
    2,
    requirements: <UniqueSkill>[danceOfTheEmptyHeartedMasksNohOfDarkness],
  ),
  nohOfDarknessEndlessKagura(
    'Noh of Darkness: Endless Kagura',
    2,
    requirements: <UniqueSkill>[danceOfTheEmptyHeartedMasksNohOfDarkness],
  ),
  fourHumorsFengShuiArtPrinciplesOfFengShui(
    "Four Humors' Feng Shui Art: Principles of Feng Shui",
    2,
    requirements: <UniqueSkill>[fourHumorsFengShuiArt],
  ),
  // Satori skills
  memoriesOfTheElements('Memories of the Elements', 2),
  brainFingerprint('Brain Sign "Brain Fingerprint"', 3),
  mindReadingTraumaPrevention('Mind-Reading Trauma Prevention', 3),
  spellCardRecollectionBasics(
    'Spell Card Recollection: Basics',
    3,
    requirements: <UniqueSkill>[memoriesOfTheElements],
  ),
  traumaRecollection('Trauma Recollection', 3),
  perfectMindlink(
    'Perfect Mindlink',
    8,
    requirements: <UniqueSkill>[mindReadingTraumaPrevention],
  ),
  elementalMemoryShield(
    'Elemental Memory Shield',
    3,
    requirements: <UniqueSkill>[memoriesOfTheElements],
  ),
  rearSwitchMpRecovery(
    'Rear Switch MP Recovery',
    3,
    requirements: <UniqueSkill>[spellCardRecollectionBasics],
  ),
  cameraShyRose('Heart Flower "Camera-Shy Rose"', 3),
  elementalMemoryAmplification(
    'Elemental Memory Amplification',
    2,
    requirements: <UniqueSkill>[spellCardRecollectionBasics],
  ),
  spellCardRecollectionAppliedKnowledge(
    'Spell Card Recollection: Applied Knowledge',
    4,
    requirements: <UniqueSkill>[spellCardRecollectionBasics],
  ),
  recollectionFocusingArts(
    'Recollection-Focusing Arts',
    2,
    requirements: <UniqueSkill>[rearSwitchMpRecovery],
  ),
  mindReadingRelaxationTherapy(
    'Mind-Reading Relaxation Therapy',
    3,
    requirements: <UniqueSkill>[brainFingerprint, traumaRecollection],
  ),
  traumaRecollection2(
    'Trauma Recollection+',
    2,
    requirements: <UniqueSkill>[traumaRecollection],
  ),
  mindReadingTranceTherapy(
    'Mind-Reading Trance Therapy',
    3,
    requirements: <UniqueSkill>[traumaRecollection, cameraShyRose],
  ),
  perfectMindlinkEmergencyLinkSevering(
    'Perfect Mindlink: Emergency Link Severing',
    4,
    requirements: <UniqueSkill>[perfectMindlink],
  ),
  elementalMemoryShield2(
    'Elemental Memory Shield+',
    2,
    requirements: <UniqueSkill>[elementalMemoryShield],
  ),
  memoryLimiterFirCldWndNtr(
    'Memory Limiter: FIR/CLD/WND/NTR',
    2,
    requirements: <UniqueSkill>[elementalMemoryShield],
  ),
  memoryLimiterMysSpiDrkPhy(
    'Memory Limiter: MYS/SPI/DRK/PHY',
    2,
    requirements: <UniqueSkill>[elementalMemoryAmplification],
  ),
  elementThoughtRetention(
    'Element Thought Retention',
    3,
    requirements: <UniqueSkill>[
      spellCardRecollectionAppliedKnowledge,
      rearSwitchMpRecovery,
    ],
  ),
  brainFingerprintElementalMemoryAugment(
    'Brain Fingerprint: Elemental Memory Augment',
    2,
    requirements: <UniqueSkill>[recollectionFocusingArts, brainFingerprint],
  ),
  mindReadingRelaxationTherapyEffectUp(
    'Mind-Reading Relaxation Therapy: Effect ↑',
    2,
    requirements: <UniqueSkill>[mindReadingRelaxationTherapy],
  ),
  mindReadingTranceTherapyEffectUp(
    'Mind-Reading Trance Therapy: Effect ↑',
    2,
    requirements: <UniqueSkill>[mindReadingTranceTherapy],
  ),
  cameraShyRoseTimidHeart(
    'Camera-Shy Rose: Timid Heart',
    2,
    requirements: <UniqueSkill>[cameraShyRose],
  ),
  perfectMindlinkRecoverySharing(
    'Perfect Mindlink: Recovery Sharing',
    6,
    requirements: <UniqueSkill>[cameraShyRose, perfectMindlink],
  ),
  perfectMindlinkBuffSharing(
    'Perfect Mindlink: Buff Sharing',
    6,
    requirements: <UniqueSkill>[perfectMindlink],
  ),
  mindReadingTraumaPrevention2(
    'Mind-Reading Trauma Prevention+',
    2,
    requirements: <UniqueSkill>[mindReadingTraumaPrevention],
  ),
  elementalMemoryAmplification2(
    'Elemental Memory Amplification+',
    2,
    requirements: <UniqueSkill>[elementalMemoryAmplification],
  ),
  spellCardRecollectionFurtherAdvancements(
    'Spell Card Recollection: Further Advancements',
    5,
    requirements: <UniqueSkill>[spellCardRecollectionAppliedKnowledge],
  ),
  recollectionFocusingArts2(
    'Recollection-Focusing Arts+',
    2,
    requirements: <UniqueSkill>[
      elementThoughtRetention,
      brainFingerprintElementalMemoryAugment,
      recollectionFocusingArts,
    ],
  ),
  mindReadingRelaxationTherapyDurationUp(
    'Mind-Reading Relaxation Therapy: Duration ↑',
    2,
    requirements: <UniqueSkill>[
      brainFingerprintElementalMemoryAugment,
      mindReadingRelaxationTherapy,
    ],
  ),
  trueTraumaRecollection(
    'True Trauma Recollection',
    2,
    requirements: <UniqueSkill>[
      mindReadingRelaxationTherapyEffectUp,
      mindReadingTranceTherapyEffectUp,
      traumaRecollection2,
    ],
  ),
  mindReadingTranceTherapyDurationUp(
    'Mind-Reading Trance Therapy: Duration ↑',
    2,
    requirements: <UniqueSkill>[
      mindReadingTranceTherapy,
      cameraShyRoseTimidHeart,
    ],
  ),
  cameraShyRoseReverseSecondhandEmbarrassment(
    'Camera-Shy Rose: Reverse Secondhand Embarrassment',
    2,
    requirements: <UniqueSkill>[cameraShyRoseTimidHeart],
  ),
  perfectMindlinkFlawlessProtection(
    'Perfect Mindlink: Flawless Protection',
    4,
    requirements: <UniqueSkill>[
      mindReadingTraumaPrevention2,
      perfectMindlinkBuffSharing,
      perfectMindlinkRecoverySharing,
    ],
  ),
  elementThoughtRetentionMpCostDown(
    'Element Thought Retention: MP Cost ↓',
    2,
    requirements: <UniqueSkill>[
      spellCardRecollectionFurtherAdvancements,
      elementThoughtRetention,
    ],
  ),
  brainFingerprintHighEvaSlay(
    'Brain Fingerprint: High EVA Slay',
    2,
    requirements: <UniqueSkill>[brainFingerprintElementalMemoryAugment],
  ),
  mindReadingRelaxationTherapyDeepRelaxation(
    'Mind-Reading Relaxation Therapy: Deep Relaxation',
    2,
    requirements: <UniqueSkill>[mindReadingRelaxationTherapyDurationUp],
  ),
  mindReadingTranceTherapyDeepTrance(
    'Mind-Reading Trance Therapy: Deep Trance',
    2,
    requirements: <UniqueSkill>[mindReadingTranceTherapyDurationUp],
  ),
  cameraShyRoseElementalMemoryAugment(
    'Camera-Shy Rose: Elemental Memory Augment',
    2,
    requirements: <UniqueSkill>[cameraShyRoseTimidHeart],
  ),
  mindReadingTraumaPreventionRearPersistence(
    'Mind-Reading Trauma Prevention: Rear Persistence',
    2,
    requirements: <UniqueSkill>[mindReadingTraumaPrevention2],
  ),
  spellCardRecollectionMastery(
    'Spell Card Recollection: Mastery',
    6,
    requirements: <UniqueSkill>[spellCardRecollectionFurtherAdvancements],
  ),
  recollectionFocusingArts3(
    'Recollection-Focusing Arts++',
    3,
    requirements: <UniqueSkill>[
      elementThoughtRetentionMpCostDown,
      recollectionFocusingArts2,
    ],
  ),
  vagueRecollectionOfKinkakuJi(
    'Recollection "Vague Recollection of Kinkaku-ji"',
    5,
    requirements: <UniqueSkill>[
      mindReadingRelaxationTherapyDeepRelaxation,
      mindReadingTranceTherapyDeepTrance,
    ],
  ),
  perfectMindlinkFlawlessOffense(
    'Perfect Mindlink: Flawless Offense',
    4,
    requirements: <UniqueSkill>[
      cameraShyRoseReverseSecondhandEmbarrassment,
      perfectMindlinkFlawlessProtection,
    ],
  ),
  // Utsuho skills
  petitFlare(
    'Explosion Sign "Petit Flare"',
    3,
    requirements: <UniqueSkill>[atomicHeatChain],
  ),
  atomicHeatChain('Atomic Heat Chain', 2),
  nuclearHeatVisor(
    'Light Cover "Nuclear Heat Visor"',
    3,
    requirements: <UniqueSkill>[petitFlare],
  ),
  planetaryRevolution(
    'Blazing Star "Planetary Revolution"',
    3,
    requirements: <UniqueSkill>[atomicHeatChain],
  ),
  petitFlareGuardPierce(
    'Petit Flare: Guard Pierce',
    2,
    requirements: <UniqueSkill>[petitFlare],
  ),
  megaFlare(
    'Explosion Sign "Mega Flare"',
    3,
    requirements: <UniqueSkill>[petitFlare],
  ),
  hellsTokamak(
    "Hell's Tokamak",
    3,
    requirements: <UniqueSkill>[planetaryRevolution],
  ),
  flareUp('Flare Up', 3, requirements: <UniqueSkill>[petitFlareGuardPierce]),
  megaFlareGuardPierce(
    'Mega Flare: Guard Pierce',
    2,
    requirements: <UniqueSkill>[megaFlare],
  ),
  chainReactionAccelerant(
    'Chain Reaction Accelerant',
    3,
    requirements: <UniqueSkill>[atomicHeatChain],
  ),
  atomicHeatChainAcceleration(
    'Atomic Heat Chain Acceleration',
    3,
    requirements: <UniqueSkill>[atomicHeatChain],
  ),
  planetaryRevolutionAtomicHeatStabilization(
    'Planetary Revolution: Atomic Heat Stabilization',
    3,
    requirements: <UniqueSkill>[planetaryRevolution],
  ),
  hellsTokamakMndDownBoost(
    "Hell's Tokamak: MND ↓ Boost",
    3,
    requirements: <UniqueSkill>[hellsTokamak],
  ),
  uncontainableNuclearReaction(
    'Atomic Fire "Uncontainable Nuclear Reaction"',
    3,
    requirements: <UniqueSkill>[planetaryRevolution],
  ),
  nuclearHeatVisorHeatBarrierBoost(
    'Nuclear Heat Visor: Heat Barrier Boost',
    2,
    requirements: <UniqueSkill>[nuclearHeatVisor],
  ),
  megaFlareCriticalMassDown(
    'Mega Flare: Critical Mass ↓',
    3,
    requirements: <UniqueSkill>[flareUp, megaFlareGuardPierce],
  ),
  gigaFlare(
    'Explosion Sign "Giga Flare"',
    4,
    requirements: <UniqueSkill>[megaFlare],
  ),
  criticalHeatPreservation(
    'Critical Heat Preservation',
    3,
    requirements: <UniqueSkill>[atomicHeatChain],
  ),
  chainConservation(
    'Chain Conservation',
    3,
    requirements: <UniqueSkill>[atomicHeatChain],
  ),
  abyssNova(
    'Abyss Nova',
    3,
    requirements: <UniqueSkill>[planetaryRevolutionAtomicHeatStabilization],
  ),
  hellsTokamakMndDownSlay(
    "Hell's Tokamak: MND ↓ Slay",
    3,
    requirements: <UniqueSkill>[hellsTokamakMndDownBoost],
  ),
  flareUpEnergyOptimization(
    'Flare Up: Energy Optimization',
    2,
    requirements: <UniqueSkill>[flareUp],
  ),
  gigaFlareGuardPierce(
    'Giga Flare: Guard Pierce',
    3,
    requirements: <UniqueSkill>[gigaFlare],
  ),
  chainReactionAccelerant2(
    'Chain Reaction Accelerant+',
    3,
    requirements: <UniqueSkill>[chainReactionAccelerant],
  ),
  chainGenerationTimeControl(
    'Chain Generation Time Control',
    2,
    requirements: <UniqueSkill>[chainConservation, atomicHeatChainAcceleration],
  ),
  abyssNovaAtomicHeatChainDemandDown(
    'Abyss Nova: Atomic Heat Chain Demand ↓',
    3,
    requirements: <UniqueSkill>[abyssNova],
  ),
  tenEvilStars(
    'Blazing Star "Ten Evil Stars"',
    4,
    requirements: <UniqueSkill>[
      planetaryRevolutionAtomicHeatStabilization,
      hellsTokamakMndDownSlay,
    ],
  ),
  uncontainableNuclearReactionCriticalMassDown(
    'Uncontainable Nuclear Reaction: Critical Mass ↓',
    3,
    requirements: <UniqueSkill>[uncontainableNuclearReaction],
  ),
  nuclearHeatVisorHeatBarrierBoost2(
    'Nuclear Heat Visor: Heat Barrier Boost+',
    3,
    requirements: <UniqueSkill>[nuclearHeatVisorHeatBarrierBoost],
  ),
  gigaFlareCriticalMassDown(
    'Giga Flare: Critical Mass ↓',
    3,
    requirements: <UniqueSkill>[
      megaFlareCriticalMassDown,
      gigaFlareGuardPierce,
    ],
  ),
  petaFlare(
    'Explosion Sign "Peta Flare"',
    5,
    requirements: <UniqueSkill>[gigaFlare],
  ),
  criticalHeatPreservation2(
    'Critical Heat Preservation+',
    4,
    requirements: <UniqueSkill>[
      chainReactionAccelerant2,
      criticalHeatPreservation,
    ],
  ),
  chainConservation2(
    'Chain Conservation+',
    3,
    requirements: <UniqueSkill>[chainConservation],
  ),
  abyssNovaUndyingFixedStar(
    'Abyss Nova: Undying Fixed Star',
    4,
    requirements: <UniqueSkill>[abyssNova],
  ),
  tenEvilStarsEleventhDisastrousStar(
    'Ten Evil Stars: Eleventh Disastrous Star',
    3,
    requirements: <UniqueSkill>[tenEvilStars],
  ),
  hellsTokamakChainReactionAcceleration(
    "Hell's Tokamak: Chain Reaction Acceleration",
    3,
    requirements: <UniqueSkill>[hellsTokamakMndDownSlay],
  ),
  petaFlareChainConservation(
    'Peta Flare: Chain Conservation',
    3,
    requirements: <UniqueSkill>[gigaFlareCriticalMassDown, petaFlare],
  ),
  petaFlareGuardPierce(
    'Peta Flare: Guard Pierce',
    4,
    requirements: <UniqueSkill>[petaFlare],
  ),
  chainGenerationTimeControl2(
    'Chain Generation Time Control+',
    2,
    requirements: <UniqueSkill>[chainGenerationTimeControl],
  ),
  abyssNovaEternalFixedStar(
    'Abyss Nova: Eternal Fixed Star',
    5,
    requirements: <UniqueSkill>[abyssNovaUndyingFixedStar],
  ),
  tenEvilStarsEvilStarsTwinkle(
    "Ten Evil Stars: Evil Stars' Twinkle",
    5,
    requirements: <UniqueSkill>[
      abyssNovaAtomicHeatChainDemandDown,
      tenEvilStars,
    ],
  ),
  tenEvilStarsDisastrousBinaryStarCluster(
    'Ten Evil Stars: Disastrous Binary Star Cluster',
    2,
    requirements: <UniqueSkill>[tenEvilStarsEleventhDisastrousStar],
  ),
  uncontainableNuclearReactionRunawayNuclearReactionTrigger(
    'Uncontainable Nuclear Reaction: Runaway Nuclear Reaction Trigger',
    3,
    requirements: <UniqueSkill>[uncontainableNuclearReactionCriticalMassDown],
  ),
  // Kaguya skills
  fireRatsRobeUnhurriedMind(
    '''Impossible Request "Fire Rat's Robe -Unhurried Mind-"''',
    3,
    requirements: <UniqueSkill>[fiveImpossibleRequests],
  ),
  fiveImpossibleRequests('Five Impossible Requests', 2),
  jewelFromTheDragonsNeckFiveColoredShots(
    '''Impossible Request "Jewel from the Dragon's Neck -Five-Colored Shots-"''',
    3,
    requirements: <UniqueSkill>[fireRatsRobeUnhurriedMind],
  ),
  fireRatsRobeUnhurriedMindSpdUpAugment(
    "Fire Rat's Robe -Unhurried Mind-: SPD ↑ Augment",
    3,
    requirements: <UniqueSkill>[fireRatsRobeUnhurriedMind],
  ),
  fireRatsRobeUnhurriedMindTragicAbe(
    "Fire Rat's Robe -Unhurried Mind-: Tragic Abe",
    3,
    requirements: <UniqueSkill>[fireRatsRobeUnhurriedMind],
  ),
  buddhasStoneBowlIndomitableWill(
    '''Impossible Request "Buddha's Stone Bowl -Indomitable Will-"''',
    3,
    requirements: <UniqueSkill>[jewelFromTheDragonsNeckFiveColoredShots],
  ),
  jewelFromTheDragonsNeckFiveColoredShotsAtkDownSlay(
    "Jewel from the Dragon's Neck -Five-Colored Shots-: ATK ↓ Slay",
    3,
    requirements: <UniqueSkill>[jewelFromTheDragonsNeckFiveColoredShots],
  ),
  jewelFromTheDragonsNeckFiveColoredShotsUnenduringOotomo(
    "Jewel from the Dragon's Neck -Five-Colored Shots-: Unenduring Ootomo",
    3,
    requirements: <UniqueSkill>[jewelFromTheDragonsNeckFiveColoredShots],
  ),
  salamanderShield(
    'Divine Treasure "Salamander Shield"',
    4,
    requirements: <UniqueSkill>[
      fireRatsRobeUnhurriedMindSpdUpAugment,
      fireRatsRobeUnhurriedMindTragicAbe,
    ],
  ),
  fiveImpossibleRequestsDecayChanceDown(
    'Five Impossible Requests: Decay Chance ↓',
    4,
    requirements: <UniqueSkill>[fiveImpossibleRequests],
  ),
  intenseFocus(
    'Intense Focus',
    3,
    requirements: <UniqueSkill>[fiveImpossibleRequests],
  ),
  swallowsCowrieShellEverlastingLife(
    '''Impossible Request "Swallow's Cowrie Shell -Everlasting Life-"''',
    3,
    requirements: <UniqueSkill>[buddhasStoneBowlIndomitableWill],
  ),
  buddhasStoneBowlIndomitableWillDefDownSlay(
    "Buddha's Stone Bowl -Indomitable Will-: DEF ↓ Slay",
    3,
    requirements: <UniqueSkill>[buddhasStoneBowlIndomitableWill],
  ),
  buddhasStoneBowlIndomitableWillShamelessIshizukuri(
    "Buddha's Stone Bowl -Indomitable Will-: Shameless Ishizukuri",
    3,
    requirements: <UniqueSkill>[buddhasStoneBowlIndomitableWill],
  ),
  brilliantDragonBullet(
    'Divine Treasure "Brilliant Dragon Bullet"',
    4,
    requirements: <UniqueSkill>[
      jewelFromTheDragonsNeckFiveColoredShotsAtkDownSlay,
      jewelFromTheDragonsNeckFiveColoredShotsUnenduringOotomo,
    ],
  ),
  restfulTendencies(
    'Restful Tendencies',
    2,
    requirements: <UniqueSkill>[
      jewelFromTheDragonsNeckFiveColoredShotsUnenduringOotomo,
      salamanderShield,
    ],
  ),
  dreamsOfImpossibleRequests(
    'Dreams of Impossible Requests',
    3,
    requirements: <UniqueSkill>[intenseFocus],
  ),
  bulletBranchOfHouraiRainbowDanmaku(
    'Impossible Request "Bullet Branch of Hourai -Rainbow Danmaku-"',
    3,
    requirements: <UniqueSkill>[swallowsCowrieShellEverlastingLife],
  ),
  swallowsCowrieShellEverlastingLifeMagDownSlay(
    "Swallow's Cowrie Shell -Everlasting Life-: MAG ↓ Slay",
    3,
    requirements: <UniqueSkill>[swallowsCowrieShellEverlastingLife],
  ),
  swallowsCowrieShellEverlastingLifeWorthlessIsonokami(
    "Swallow's Cowrie Shell -Everlasting Life-: Worthless Isonokami",
    3,
    requirements: <UniqueSkill>[swallowsCowrieShellEverlastingLife],
  ),
  buddhistDiamond(
    'Divine Treasure "Buddhist Diamond"',
    4,
    requirements: <UniqueSkill>[
      buddhasStoneBowlIndomitableWillDefDownSlay,
      buddhasStoneBowlIndomitableWillShamelessIshizukuri,
    ],
  ),
  fiveImpossibleRequestsDecayChanceDown2(
    'Five Impossible Requests: Decay Chance ↓+',
    3,
    requirements: <UniqueSkill>[fiveImpossibleRequestsDecayChanceDown],
  ),
  intenseFocus2('Intense Focus+', 3, requirements: <UniqueSkill>[intenseFocus]),
  quickenedFocus(
    'Quickened Focus',
    3,
    requirements: <UniqueSkill>[dreamsOfImpossibleRequests],
  ),
  bulletBranchOfHouraiRainbowDanmakuMndDownSlay(
    'Bullet Branch of Hourai -Rainbow Danmaku-: MND ↓ Slay',
    3,
    requirements: <UniqueSkill>[bulletBranchOfHouraiRainbowDanmaku],
  ),
  bulletBranchOfHouraiRainbowDanmakuCoincidentalKuramochi(
    'Bullet Branch of Hourai -Rainbow Danmaku-: Coincidental Kuramochi',
    3,
    requirements: <UniqueSkill>[bulletBranchOfHouraiRainbowDanmaku],
  ),
  lifeSpringInfinity(
    'Divine Treasure "Life Spring Infinity"',
    4,
    requirements: <UniqueSkill>[
      swallowsCowrieShellEverlastingLifeMagDownSlay,
      swallowsCowrieShellEverlastingLifeWorthlessIsonokami,
    ],
  ),
  restfulTendencies2(
    'Restful Tendencies+',
    3,
    requirements: <UniqueSkill>[
      buddhasStoneBowlIndomitableWillShamelessIshizukuri,
      restfulTendencies,
    ],
  ),
  imperishableNightsEnd1Am(
    "Imperishable Night's End -1 AM-",
    4,
    requirements: <UniqueSkill>[hundredYearSolitude],
  ),
  dreamsOfImpossibleRequests2(
    'Dreams of Impossible Requests+',
    3,
    requirements: <UniqueSkill>[dreamsOfImpossibleRequests],
  ),
  jeweledBranchOfHouraiDreamlikeParadise(
    'Divine Treasure "Jeweled Branch of Hourai -Dreamlike Paradise-"',
    3,
    requirements: <UniqueSkill>[
      bulletBranchOfHouraiRainbowDanmakuMndDownSlay,
      bulletBranchOfHouraiRainbowDanmakuCoincidentalKuramochi,
    ],
  ),
  imperishableNightsEnd3Am(
    "Imperishable Night's End -3 AM-",
    4,
    requirements: <UniqueSkill>[imperishableNightsEnd1Am],
  ),
  imperishableNightsEnd1AmRequestLossChanceDown(
    "Imperishable Night's End -1 AM-: Request Loss Chance ↓",
    3,
    requirements: <UniqueSkill>[imperishableNightsEnd1Am],
  ),
  venerablePeopleOfTheMoon(
    'Venerable People of the Moon',
    3,
    requirements: <UniqueSkill>[noblePeopleOfTheMoon],
  ),
  fiveImpossibleRequestsDecayChanceDown3(
    'Five Impossible Requests: Decay Chance ↓++',
    3,
    requirements: <UniqueSkill>[fiveImpossibleRequestsDecayChanceDown2],
  ),
  intenseFocus3(
    'Intense Focus++',
    3,
    requirements: <UniqueSkill>[intenseFocus2],
  ),
  imperishableNightsEndMorningStar(
    "Imperishable Night's End -Morning Star-",
    5,
    requirements: <UniqueSkill>[imperishableNightsEnd3Am],
  ),
  imperishableNightsEnd3AmRequestLossChanceDown(
    "Imperishable Night's End -3 AM-: Request Loss Chance ↓",
    3,
    requirements: <UniqueSkill>[imperishableNightsEnd3Am],
  ),
  imperishableNightsEnd1AmInflictionBoost(
    "Imperishable Night's End -1 AM-: Infliction Boost",
    4,
    requirements: <UniqueSkill>[imperishableNightsEnd1Am],
  ),
  fiveImpossibleRequestsDecayChanceDown4(
    'Five Impossible Requests: Decay Chance ↓+++',
    2,
    requirements: <UniqueSkill>[
      hundredYearSolitude2,
      venerablePeopleOfTheMoon,
      fiveImpossibleRequestsDecayChanceDown3,
    ],
  ),
  ultimateImpossibleRequest(
    'Ultimate Impossible Request',
    4,
    requirements: <UniqueSkill>[
      fiveImpossibleRequestsDecayChanceDown3,
      intenseFocus3,
    ],
  ),
  // Flandre skills
  ripplesOf495Years('QED "Ripples of 495 Years"', 3),
  whimsicalDestructiveDevil('Whimsical Destructive Devil', 3),
  vampiresWrath("Vampire's Wrath", 3),
  andMyTargetIs(
    'And My Target Is...!',
    3,
    requirements: <UniqueSkill>[ripplesOf495Years],
  ),
  starbowBreak('Forbidden Barrage "Starbow Break"', 3),
  smolderingInsanity(
    'Smoldering Insanity',
    3,
    requirements: <UniqueSkill>[vampiresWrath],
  ),
  moodRecoil(
    'Mood Recoil',
    3,
    requirements: <UniqueSkill>[whimsicalDestructiveDevil],
  ),
  fourOfAKind(
    'Taboo "Four of a Kind"',
    3,
    requirements: <UniqueSkill>[whimsicalDestructiveDevil],
  ),
  vampiresWrath2(
    "Vampire's Wrath+",
    3,
    requirements: <UniqueSkill>[vampiresWrath],
  ),
  cranberryTrap('Taboo "Cranberry Trap"', 3),
  randomBurst('Random Burst!', 3, requirements: <UniqueSkill>[andMyTargetIs]),
  ripplesOf495YearsRippleExpansion(
    'Ripples of 495 Years: Ripple Expansion',
    3,
    requirements: <UniqueSkill>[ripplesOf495Years],
  ),
  boredVampire('Bored Vampire', 3, requirements: <UniqueSkill>[moodRecoil]),
  moodRecoil2('Mood Recoil+', 3, requirements: <UniqueSkill>[moodRecoil]),
  fourOfAKindInsanityControl(
    'Four of a Kind: Insanity Control',
    3,
    requirements: <UniqueSkill>[fourOfAKind],
  ),
  starbowBreakPowRecoilUp(
    'Starbow Break: POW+Recoil ↑',
    3,
    requirements: <UniqueSkill>[whimsicalDestructiveDevil, starbowBreak],
  ),
  starbowBreakMadnessUnleashed(
    'Starbow Break: Madness Unleashed',
    3,
    requirements: <UniqueSkill>[starbowBreak],
  ),
  cranberryTrapChargeTimeDown(
    'Cranberry Trap: Charge Time ↓',
    3,
    requirements: <UniqueSkill>[cranberryTrap],
  ),
  randomBurstInsaneDestructiveImpulse(
    'Random Burst!: Insane Destructive Impulse',
    3,
    requirements: <UniqueSkill>[randomBurst],
  ),
  impactAttack('Impact Attack!', 3, requirements: <UniqueSkill>[randomBurst]),
  whimsicalDestructiveDevil2(
    'Whimsical Destructive Devil+',
    3,
    requirements: <UniqueSkill>[
      ripplesOf495YearsRippleExpansion,
      whimsicalDestructiveDevil,
    ],
  ),
  happySurprise('Happy Surprise!', 3, requirements: <UniqueSkill>[moodRecoil]),
  fourOfAKindCopyTeamwork(
    'Four of a Kind: Copy Teamwork',
    3,
    requirements: <UniqueSkill>[fourOfAKind],
  ),
  starbowBreakPiercingStarbow(
    'Starbow Break: Piercing Starbow',
    3,
    requirements: <UniqueSkill>[fourOfAKind, starbowBreakPowRecoilUp],
  ),
  cranberryTrapSilAffix(
    'Cranberry Trap: SIL Affix',
    3,
    requirements: <UniqueSkill>[cranberryTrapChargeTimeDown],
  ),
  cranberryTrapPinchOfBelladonna(
    'Cranberry Trap: Pinch of Belladonna',
    3,
    requirements: <UniqueSkill>[cranberryTrapChargeTimeDown],
  ),
  ripplesOf495YearsEchoingRipples(
    'Ripples of 495 Years: Echoing Ripples',
    3,
    requirements: <UniqueSkill>[ripplesOf495YearsRippleExpansion],
  ),
  boredVampire2(
    'Bored Vampire+',
    3,
    requirements: <UniqueSkill>[whimsicalDestructiveDevil2, boredVampire],
  ),
  forbiddenFruit(
    'Taboo "Forbidden Fruit"',
    3,
    requirements: <UniqueSkill>[
      happySurprise,
      fourOfAKindCopyTeamwork,
      moodRecoil2,
    ],
  ),
  fourOfAKindInsanityControl2(
    'Four of a Kind: Insanity Control+',
    3,
    requirements: <UniqueSkill>[fourOfAKindInsanityControl],
  ),
  starbowBreakPiercingStarbow2(
    'Starbow Break: Piercing Starbow+',
    3,
    requirements: <UniqueSkill>[starbowBreakPiercingStarbow],
  ),
  starbowBreakRecoilControl(
    'Starbow Break: Recoil Control',
    3,
    requirements: <UniqueSkill>[starbowBreakPowRecoilUp],
  ),
  starbowBreakMadnessUnleashed2(
    'Starbow Break: Madness Unleashed+',
    3,
    requirements: <UniqueSkill>[starbowBreakMadnessUnleashed],
  ),
  smolderingInsanity2(
    'Smoldering Insanity+',
    3,
    requirements: <UniqueSkill>[smolderingInsanity, cranberryTrapSilAffix],
  ),
  cranberryTrapChargeTimeUp(
    'Cranberry Trap: Charge Time ↑',
    3,
    requirements: <UniqueSkill>[cranberryTrapPinchOfBelladonna],
  ),
  randomBurstDestructiveImpulseTransmission(
    'Random Burst!: Destructive Impulse Transmission',
    3,
    requirements: <UniqueSkill>[randomBurstInsaneDestructiveImpulse],
  ),
  impactAttack2(
    'Impact Attack!+',
    3,
    requirements: <UniqueSkill>[impactAttack],
  ),
  whimsicalDestructiveDevil3(
    'Whimsical Destructive Devil++',
    3,
    requirements: <UniqueSkill>[whimsicalDestructiveDevil2],
  ),
  languidElegantTeatime(
    'Languid & Elegant Teatime',
    3,
    requirements: <UniqueSkill>[boredVampire2, happySurprise],
  ),
  fourOfAKindAllTogetherNow(
    'Four of a Kind: All Together Now',
    3,
    requirements: <UniqueSkill>[fourOfAKindCopyTeamwork],
  ),
  starbowBreakDoubleStarbow(
    'Starbow Break: Double Starbow',
    3,
    requirements: <UniqueSkill>[starbowBreakRecoilControl],
  ),
  lavatein(
    'Taboo "Lävatein"',
    3,
    requirements: <UniqueSkill>[
      starbowBreakPowRecoilUp,
      starbowBreakMadnessUnleashed2,
    ],
  ),
  vampiresWrath3(
    "Vampire's Wrath++",
    3,
    requirements: <UniqueSkill>[vampiresWrath2],
  ),
  battleFrenzy(
    'Battle Frenzy',
    3,
    requirements: <UniqueSkill>[cranberryTrapChargeTimeUp, smolderingInsanity2],
  ),
  cranberryTrapShkAffix(
    'Cranberry Trap: SHK Affix',
    3,
    requirements: <UniqueSkill>[cranberryTrapChargeTimeUp],
  ),
  languidElegantTeatime2(
    'Languid & Elegant Teatime+',
    3,
    requirements: <UniqueSkill>[impactAttack2, languidElegantTeatime],
  ),
  forbiddenFruitSilSlay(
    'Forbidden Fruit: SIL Slay',
    3,
    requirements: <UniqueSkill>[forbiddenFruit],
  ),
  lavateinStaffOfLegend(
    'Lävatein: Staff of Legend',
    3,
    requirements: <UniqueSkill>[starbowBreakDoubleStarbow, lavatein],
  ),
  lavateinShkSlay(
    'Lävatein: SHK Slay',
    3,
    requirements: <UniqueSkill>[lavatein],
  ),
  starbowBreakMadnessBirthingStarbow(
    'Starbow Break: Madness-Birthing Starbow',
    3,
    requirements: <UniqueSkill>[starbowBreakMadnessUnleashed2, vampiresWrath3],
  ),
  battleFrenzy2(
    'Battle Frenzy+',
    3,
    requirements: <UniqueSkill>[vampiresWrath3, battleFrenzy],
  ),
  // Sagume skills
  fortuneStoppingCurse('Fortune-Stopping Curse', 3),
  fearsomeSlipOfTheTongue('Fearsome Slip of the Tongue', 3),
  fortuneReversingCurse(
    'Fortune-Reversing Curse',
    3,
    requirements: <UniqueSkill>[fortuneStoppingCurse],
  ),
  impureBodyDetectionMines(
    'Orb Sign "Impure Body Detection Mines"',
    3,
    requirements: <UniqueSkill>[fearsomeSlipOfTheTongue],
  ),
  disorderlyFlocksCurse(
    '''Orb Sign "Disorderly Flock's Curse"''',
    3,
    requirements: <UniqueSkill>[fearsomeSlipOfTheTongue],
  ),
  abilityToReverseASituationBySpeakingOfIt(
    'Ability to Reverse a Situation by Speaking of It',
    3,
  ),
  impureBodyDetectionMinesDebuffSlay(
    'Impure Body Detection Mines: Debuff Slay',
    3,
    requirements: <UniqueSkill>[impureBodyDetectionMines],
  ),
  goddessWhoInvitesSlipsOfTheTongue(
    'Goddess Who Invites Slips of the Tongue',
    3,
    requirements: <UniqueSkill>[fearsomeSlipOfTheTongue],
  ),
  hardToPhotographShotgunCoronation(
    'Orb Sign "Hard-to-Photograph Shotgun Coronation"',
    3,
    requirements: <UniqueSkill>[fearsomeSlipOfTheTongue],
  ),
  fortuneAveraging(
    'Fortune Averaging',
    3,
    requirements: <UniqueSkill>[fearsomeSlipOfTheTongue],
  ),
  disorderlyFlocksReverseCurse(
    '''Orb Sign "Disorderly Flock's Reverse Curse"''',
    3,
    requirements: <UniqueSkill>[disorderlyFlocksCurse],
  ),
  impregnableFortressYinYangOrbs(
    'Orb Sign "Impregnable Fortress Yin-Yang Orbs"',
    3,
    requirements: <UniqueSkill>[disorderlyFlocksCurse],
  ),
  wheelOfFortune(
    'Wheel of Fortune',
    3,
    requirements: <UniqueSkill>[fortuneReversingCurse],
  ),
  theTongueIsTheRootOfCalamity(
    'The Tongue is the Root of Calamity',
    3,
    requirements: <UniqueSkill>[fortuneReversingCurse],
  ),
  oneWingedWhiteHeron(
    'One-Winged White Heron',
    3,
    requirements: <UniqueSkill>[impureBodyDetectionMinesDebuffSlay],
  ),
  impureBodyDetectionMinesRequirementsDown(
    'Impure Body Detection Mines: Requirements ↓',
    3,
    requirements: <UniqueSkill>[impureBodyDetectionMines],
  ),
  hardToPhotographShotgunCoronationPersistentBuffAbsorption(
    'Hard-to-Photograph Shotgun Coronation: Persistent Buff Absorption',
    3,
    requirements: <UniqueSkill>[
      hardToPhotographShotgunCoronation,
      fortuneAveraging,
    ],
  ),
  disorderlyFlocksReverseCurseBuffReversingCurse(
    "Disorderly Flock's Reverse Curse: Buff-Reversing Curse",
    3,
    requirements: <UniqueSkill>[disorderlyFlocksReverseCurse],
  ),
  fortuneReversal(
    'Fortune Reversal',
    3,
    requirements: <UniqueSkill>[disorderlyFlocksReverseCurse],
  ),
  impregnableFortressYinYangOrbsDebuffErasure(
    'Impregnable Fortress Yin-Yang Orbs: Debuff Erasure',
    3,
    requirements: <UniqueSkill>[impregnableFortressYinYangOrbs],
  ),
  abilityToReverseASituationBySpeakingOfIt2(
    'Ability to Reverse a Situation by Speaking of It+',
    2,
    requirements: <UniqueSkill>[abilityToReverseASituationBySpeakingOfIt],
  ),
  fortuneReversingDestiny(
    'Fortune-Reversing Destiny',
    3,
    requirements: <UniqueSkill>[fortuneReversingCurse],
  ),
  oneWingedWhiteHeronSilAffix(
    'One-Winged White Heron: SIL Affix',
    3,
    requirements: <UniqueSkill>[oneWingedWhiteHeron],
  ),
  goddessWhoInvitesSlipsOfTheTongue2(
    'Goddess Who Invites Slips of the Tongue+',
    3,
    requirements: <UniqueSkill>[
      goddessWhoInvitesSlipsOfTheTongue,
      peopleOfTheMoon,
    ],
  ),
  hardToPhotographShotgunCoronationDurationUp(
    'Hard-to-Photograph Shotgun Coronation: Duration ↑',
    3,
    requirements: <UniqueSkill>[
      peopleOfTheMoon,
      hardToPhotographShotgunCoronation,
    ],
  ),
  fortuneAveraging2(
    'Fortune Averaging+',
    3,
    requirements: <UniqueSkill>[fortuneAveraging],
  ),
  disorderlyFlocksDuplexCurse(
    '''Orb Sign "Disorderly Flock's Duplex Curse"''',
    3,
    requirements: <UniqueSkill>[disorderlyFlocksReverseCurse],
  ),
  shiningShotgunCoronationOfTheGods(
    'Orb Sign "Shining Shotgun Coronation of the Gods"',
    3,
    requirements: <UniqueSkill>[fortuneReversal],
  ),
  wheelOfFortune2(
    'Wheel of Fortune+',
    3,
    requirements: <UniqueSkill>[wheelOfFortune],
  ),
  theTongueIsTheRootOfCalamity2(
    'The Tongue is the Root of Calamity+',
    3,
    requirements: <UniqueSkill>[theTongueIsTheRootOfCalamity],
  ),
  oneWingedWhiteHeronSelfDebuffBoost(
    'One-Winged White Heron: Self-Debuff Boost',
    3,
    requirements: <UniqueSkill>[oneWingedWhiteHeron],
  ),
  impureBodyDetectionMinesV2(
    'Orb Sign "Impure Body Detection Mines V2"',
    3,
    requirements: <UniqueSkill>[impureBodyDetectionMinesRequirementsDown],
  ),
  hardToPhotographShotgunCoronationAbsorptionLimitUp(
    'Hard-to-Photograph Shotgun Coronation: Absorption Limit ↑',
    3,
    requirements: <UniqueSkill>[
      hardToPhotographShotgunCoronationPersistentBuffAbsorption,
      fortuneAveraging2,
    ],
  ),
  disorderlyFlocksDuplexCurseBuffReversingCurse(
    "Disorderly Flock's Duplex Curse: Buff-Reversing Curse",
    3,
    requirements: <UniqueSkill>[disorderlyFlocksDuplexCurse],
  ),
  fortuneReversalReversalBoost(
    'Fortune Reversal: Reversal Boost',
    3,
    requirements: <UniqueSkill>[fortuneReversal],
  ),
  impregnableFortressYinYangOrbsErasureBonus(
    'Impregnable Fortress Yin-Yang Orbs: Erasure Bonus',
    3,
    requirements: <UniqueSkill>[impregnableFortressYinYangOrbsDebuffErasure],
  ),
  abilityToReverseASituationBySpeakingOfItRearPersistence(
    'Ability to Reverse a Situation by Speaking of It: Rear Persistence',
    2,
    requirements: <UniqueSkill>[abilityToReverseASituationBySpeakingOfIt2],
  ),
  inescapableFortune(
    'Inescapable Fortune',
    2,
    requirements: <UniqueSkill>[fortuneReversingDestiny],
  ),
  oneWingedDreamHeron(
    'Dream Heron "One-Winged Dream Heron"',
    3,
    requirements: <UniqueSkill>[
      oneWingedWhiteHeronSilAffix,
      oneWingedWhiteHeronSelfDebuffBoost,
    ],
  ),
  impureBodyDetectionMinesV2RequirementsDown(
    'Impure Body Detection Mines V2: Requirements ↓',
    3,
    requirements: <UniqueSkill>[impureBodyDetectionMinesV2],
  ),
  goddessWhoInvitesSlipsOfTheTongue3(
    'Goddess Who Invites Slips of the Tongue++',
    3,
    requirements: <UniqueSkill>[
      goddessWhoInvitesSlipsOfTheTongue2,
      noblePeopleOfTheMoon,
    ],
  ),
  hardToPhotographShotgunCoronationDurationUp2(
    'Hard-to-Photograph Shotgun Coronation: Duration ↑+',
    3,
    requirements: <UniqueSkill>[
      noblePeopleOfTheMoon,
      hardToPhotographShotgunCoronationDurationUp,
    ],
  ),
  reversedWheelOfFortune(
    'Reversed Wheel of Fortune',
    3,
    requirements: <UniqueSkill>[fortuneReversalReversalBoost],
  ),
  shiningShotgunCoronationOfTheGodsFearsomeDebuffChanceUp(
    'Shining Shotgun Coronation of the Gods: Fearsome Debuff Chance ↑',
    3,
    requirements: <UniqueSkill>[
      shiningShotgunCoronationOfTheGods,
      impregnableFortressYinYangOrbsErasureBonus,
    ],
  ),
  wheelOfFortune3(
    'Wheel of Fortune++',
    3,
    requirements: <UniqueSkill>[wheelOfFortune2],
  ),
  theTongueIsTheRootOfCalamity3(
    'The Tongue is the Root of Calamity++',
    3,
    requirements: <UniqueSkill>[theTongueIsTheRootOfCalamity2],
  ),
  oneWingedDreamHeronDebuffSlay(
    'One-Winged Dream Heron: Debuff Slay',
    3,
    requirements: <UniqueSkill>[oneWingedDreamHeron],
  ),
  hardToPhotographShotgunCoronationAbsorptionLimitUp2(
    'Hard-to-Photograph Shotgun Coronation: Absorption Limit ↑+',
    3,
    requirements: <UniqueSkill>[
      hardToPhotographShotgunCoronationAbsorptionLimitUp,
    ],
  ),
  reversedWheelOfFortuneReversalBoost(
    'Reversed Wheel of Fortune: Reversal Boost',
    3,
    requirements: <UniqueSkill>[reversedWheelOfFortune],
  ),
  impregnableFortressYinYangOrbsErasureRecovery(
    'Impregnable Fortress Yin-Yang Orbs: Erasure Recovery',
    3,
    requirements: <UniqueSkill>[impregnableFortressYinYangOrbsErasureBonus],
  ),
  // Miko skills
  princeShoutokusOopart("Prince Shoutoku's OOPArt", 3),
  trueAdministrator('True Administrator', 3),
  toyosatomimiSage('Toyosatomimi Sage', 3),
  cipanguTheGoldenSword('Cipangu the Golden Sword', 3),
  lasersOfSeventeenArticles('Discernment "Lasers of Seventeen Articles"', 3),
  princeShoutokusOopart2(
    "Prince Shoutoku's OOPArt+",
    3,
    requirements: <UniqueSkill>[princeShoutokusOopart],
  ),
  wishfulSoulOfDesireGreedyDesire(
    'Wishful Soul of Desire - Greedy Desire',
    3,
    requirements: <UniqueSkill>[cipanguTheGoldenSword],
  ),
  cipanguTheGoldenSwordEvilBoost(
    'Cipangu the Golden Sword: Evil Boost',
    3,
    requirements: <UniqueSkill>[cipanguTheGoldenSword],
  ),
  traditionOfJustRewards(
    'Human Sign "Tradition of Just Rewards"',
    3,
    requirements: <UniqueSkill>[trueAdministrator],
  ),
  lasersOfSeventeenArticlesGoodBoost(
    'Lasers of Seventeen Articles: Good Boost',
    3,
    requirements: <UniqueSkill>[lasersOfSeventeenArticles],
  ),
  wishfulSoulOfDesireDrainingDesire(
    'Wishful Soul of Desire - Draining Desire',
    3,
    requirements: <UniqueSkill>[lasersOfSeventeenArticles],
  ),
  toyosatomimiSage2(
    'Toyosatomimi Sage+',
    3,
    requirements: <UniqueSkill>[toyosatomimiSage],
  ),
  wishfulSoulOfDesireGreedyDesireSpreadingEvil(
    'Wishful Soul of Desire - Greedy Desire: Spreading Evil',
    3,
    requirements: <UniqueSkill>[wishfulSoulOfDesireGreedyDesire],
  ),
  cipanguTheGoldenSwordDthDefDownAffix(
    'Cipangu the Golden Sword: DTH+DEF ↓ Affix',
    3,
    requirements: <UniqueSkill>[cipanguTheGoldenSword],
  ),
  shukuchiCape(
    'Shukuchi Cape',
    3,
    requirements: <UniqueSkill>[trueAdministrator],
  ),
  traditionOfJustRewardsEvilBoost(
    'Tradition of Just Rewards: Evil Boost',
    3,
    requirements: <UniqueSkill>[traditionOfJustRewards],
  ),
  traditionOfJustRewardsGoodBoost(
    'Tradition of Just Rewards: Good Boost',
    3,
    requirements: <UniqueSkill>[traditionOfJustRewards],
  ),
  tenfoldListening(
    'Tenfold Listening',
    3,
    requirements: <UniqueSkill>[trueAdministrator],
  ),
  lasersOfSeventeenArticlesWryAffix(
    'Lasers of Seventeen Articles: WRY Affix',
    3,
    requirements: <UniqueSkill>[lasersOfSeventeenArticles],
  ),
  wishfulSoulOfDesireDrainingDesireGoodCharity(
    'Wishful Soul of Desire - Draining Desire: Good Charity',
    3,
    requirements: <UniqueSkill>[wishfulSoulOfDesireDrainingDesire],
  ),
  princeShoutokusOopart3(
    "Prince Shoutoku's OOPArt++",
    3,
    requirements: <UniqueSkill>[
      princeShoutokusOopart2,
      wishfulSoulOfDesireGreedyDesireSpreadingEvil,
    ],
  ),
  theGreatFiendsArteriesAndVeins(
    "*The Great Fiend's Arteries and Veins*",
    3,
    requirements: <UniqueSkill>[wishfulSoulOfDesireGreedyDesire],
  ),
  shukuchiCapeEvilStrikesQuickly(
    'Shukuchi Cape: Evil Strikes Quickly',
    3,
    requirements: <UniqueSkill>[shukuchiCape],
  ),
  initialEvil(
    'Initial Evil',
    3,
    requirements: <UniqueSkill>[shukuchiCape, traditionOfJustRewardsEvilBoost],
  ),
  administrationForWhom(
    'Administration For Whom?',
    3,
    requirements: <UniqueSkill>[traditionOfJustRewards],
  ),
  initialGood(
    'Initial Good',
    3,
    requirements: <UniqueSkill>[
      traditionOfJustRewardsGoodBoost,
      tenfoldListening,
    ],
  ),
  tenfoldListeningGoodBoost(
    'Tenfold Listening: Good Boost',
    3,
    requirements: <UniqueSkill>[tenfoldListening],
  ),
  haloOfTheGuseKannon(
    'Light Sign "Halo of the Guse Kannon"',
    3,
    requirements: <UniqueSkill>[wishfulSoulOfDesireDrainingDesire],
  ),
  toyosatomimiSage3(
    'Toyosatomimi Sage++',
    3,
    requirements: <UniqueSkill>[
      toyosatomimiSage2,
      wishfulSoulOfDesireDrainingDesireGoodCharity,
    ],
  ),
  theGreatFiendsArteriesAndVeinsEvilDrain(
    "The Great Fiend's Arteries and Veins: Evil Drain",
    3,
    requirements: <UniqueSkill>[theGreatFiendsArteriesAndVeins],
  ),
  cipanguTheGoldenSwordHighHpSlay(
    'Cipangu the Golden Sword: High HP Slay',
    3,
    requirements: <UniqueSkill>[cipanguTheGoldenSwordDthDefDownAffix],
  ),
  shukuchiCapeTargetUnlock(
    'Shukuchi Cape: Target Unlock',
    3,
    requirements: <UniqueSkill>[shukuchiCape],
  ),
  tenfoldListeningSagesEars(
    "Tenfold Listening: Sage's Ears",
    3,
    requirements: <UniqueSkill>[tenfoldListening],
  ),
  lasersOfSeventeenArticlesMagDownSlay(
    'Lasers of Seventeen Articles: MAG ↓ Slay',
    3,
    requirements: <UniqueSkill>[lasersOfSeventeenArticlesWryAffix],
  ),
  haloOfTheGuseKannonAilmentCureBoost(
    'Halo of the Guse Kannon: Ailment Cure & Boost',
    3,
    requirements: <UniqueSkill>[haloOfTheGuseKannon],
  ),
  princeShoutokusOopart4(
    "Prince Shoutoku's OOPArt+++",
    3,
    requirements: <UniqueSkill>[princeShoutokusOopart3],
  ),
  theGreatFiendsArteriesAndVeinsEvilDuplication(
    "The Great Fiend's Arteries and Veins: Evil Duplication",
    3,
    requirements: <UniqueSkill>[theGreatFiendsArteriesAndVeinsEvilDrain],
  ),
  myWayIsTrulyThatOfHeaven(
    'My Way is Truly That of Heaven',
    3,
    requirements: <UniqueSkill>[cipanguTheGoldenSwordHighHpSlay],
  ),
  trueAdministrator2(
    'True Administrator+',
    3,
    requirements: <UniqueSkill>[
      initialEvil,
      administrationForWhom,
      initialGood,
    ],
  ),
  heedTheCommandsWithAbsoluteCare(
    'Heed the Commands with Absolute Care',
    3,
    requirements: <UniqueSkill>[lasersOfSeventeenArticlesMagDownSlay],
  ),
  haloOfTheGuseKannonGoodAllUpAugment(
    'Halo of the Guse Kannon: Good All ↑ Augment',
    3,
    requirements: <UniqueSkill>[haloOfTheGuseKannonAilmentCureBoost],
  ),
  toyosatomimiSage4(
    'Toyosatomimi Sage+++',
    3,
    requirements: <UniqueSkill>[
      haloOfTheGuseKannonAilmentCureBoost,
      toyosatomimiSage3,
    ],
  ),
  fiendOfTheCenturyRedCapeBlueCape(
    "*Fiend of the Century, 'Red Cape Blue Cape'*",
    3,
    requirements: <UniqueSkill>[
      theGreatFiendsArteriesAndVeinsEvilDuplication,
      trueAdministrator2,
    ],
  ),
  colorsOfTwelveLevels(
    'Colors of Twelve Levels',
    3,
    requirements: <UniqueSkill>[shukuchiCapeTargetUnlock, trueAdministrator2],
  ),
  ranksOfTwelveLevels(
    'Ranks of Twelve Levels',
    3,
    requirements: <UniqueSkill>[trueAdministrator2, tenfoldListeningSagesEars],
  ),
  guseFlash(
    'Light Sign "Guse Flash"',
    3,
    requirements: <UniqueSkill>[
      trueAdministrator2,
      haloOfTheGuseKannonGoodAllUpAugment,
    ],
  );

  @override
  final String prettyName;

  @override
  final int cost;

  @override
  final List<UniqueSkill> requirements;

  const UncategorizedUniqueSkill(
    this.prettyName,
    this.cost, {
    this.requirements = const <UniqueSkill>[],
  });
}
