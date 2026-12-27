import 'package:thlaby3_save_editor/save/enums/element.dart';
import 'package:thlaby3_save_editor/save/enums/skills/attack_reaction.dart';
import 'package:thlaby3_save_editor/save/enums/skills/buff.dart';
import 'package:thlaby3_save_editor/save/enums/skills/conditional_damage.dart';
import 'package:thlaby3_save_editor/save/enums/skills/damage_reaction.dart';
import 'package:thlaby3_save_editor/save/enums/skills/focus_reaction.dart';
import 'package:thlaby3_save_editor/save/enums/skills/requirement.dart';
import 'package:thlaby3_save_editor/save/enums/skills/skill.dart';
import 'package:thlaby3_save_editor/save/enums/skills/skill_augment.dart';
import 'package:thlaby3_save_editor/save/enums/skills/stack_count.dart';
import 'package:thlaby3_save_editor/save/enums/skills/stat.dart';
import 'package:thlaby3_save_editor/save/enums/skills/unique.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell_augment.dart';
import 'package:thlaby3_save_editor/spell_analyze.dart';

const DamageSpell blossomingLightOrb = _BlossomingLightOrb();

const DamageSpell qiCrestBlossomingLightOrb = _QiCrestBlossomingLightOrb();
const SpellAugmentSkill qiCrestBlossomingLightOrbQigongGain =
    _QiCrestBlossomingLightOrbQigongGain();
const SpellAugmentSkill qiCrestBlossomingLightOrbParAffix =
    _QiCrestBlossomingLightOrbParAffix();
const SpellAugmentSkill qiCrestBlossomingLightOrb2 =
    _QiCrestBlossomingLightOrb2();
const NaturalAugment qiCrestBlossomingLightOrbQigongPow =
    _QiCrestBlossomingLightOrbQigongPow();
const SpellAugmentSkill qiCrestBlossomingLightOrbParBoost =
    _QiCrestBlossomingLightOrbParBoost();

const DamageSpell qiCrestStarPulseShot = _QiCrestStarPulseShot();
const SpellAugmentSkill qiCrestStarPulseShotQigongParAffix =
    _QiCrestStarPulseShotQigongParAffix();
const NaturalAugment qiCrestStarPulseShotQigongParAffixBoost =
    _QiCrestStarPulseShotQigongParAffixBoost();

const DamageSpell masterfulEarthMovingStarPulseShot =
    _MasterfulEarthMovingStarPulseShot();

const DamageSpell mountainBreakingCannon = _MountainBreakingCannon();
const SpellAugmentSkill mountainBreakingCannonQigongGain =
    _MountainBreakingCannonQigongGain();
const NaturalAugment mountainBreakingCannonAdditionalQigong =
    _MountainBreakingCannonAdditionalQigong();
const SpellAugmentSkill mountainBreakingCannon2 = _MountainBreakingCannon2();
const SpellAugmentSkill mountainBreakingCannonDelay =
    _MountainBreakingCannonDelay();
const SpellAugmentSkill mountainBreakingCannon3 = _MountainBreakingCannon3();
const SpellAugmentSkill mountainBreakingCannonQigongGain2 =
    _MountainBreakingCannonQigongGain2();

const DamageSpell qiCrestMountainBreakingCannon =
    _QiCrestMountainBreakingCannon();

const DamageSpell masterfulMountainBreakingCannon =
    _MasterfulMountainBreakingCannon();
const SpellAugmentSkill masterfulMountainBreakingCannonGuardPierce =
    _MasterfulMountainBreakingCannonGuardPierce();

const DamageSpell restorativeQigong = _RestorativeQigong();
const SpellAugmentSkill restorativeQigongAilmentRecovery =
    _RestorativeQigongAilmentRecovery();

const DamageSpell colorfulRain = _ColorfulRain();
const SpellAugmentSkill colorfulRainQigongGain = _ColorfulRainQigongGain();
const NaturalAugment colorfulRainAdditionalQigong =
    _ColorfulRainAdditionalQigong();
const SpellAugmentSkill colorfulRainQigongRecoveryUp =
    _ColorfulRainQigongRecoveryUp();

const DamageSpell directAttackCounter = _DirectAttackCounter();
const SpellAugmentSkill directAttackCounter2 = _DirectAttackCounter2();
const SpellAugmentSkill directAttackCounter3 = _DirectAttackCounter3();

const SpellSkill qigongEnvelopment = _QigongEnvelopment();
const SpellAugmentSkill qigongEnvelopment2 = _QigongEnvelopment2();
const SpellAugmentSkill qigongEnvelopment3 = _QigongEnvelopment3();

const UniqueSkill initialQigongGain = _InitialQigongGain();
const SkillAugmentSkill initialQigongGain2 = _InitialQigongGain2();
const SkillAugmentSkill initialQigongGain3 = _InitialQigongGain3();

const UniqueSkill combo = _Combo();
const SkillAugmentSkill combo2 = _Combo2();

const UniqueSkill focusedGuard = _FocusedGuard();
const SkillAugmentSkill focusedGuard2 = _FocusedGuard2();

const UniqueSkill gatekeepersDuty = _GatekeepersDuty();
const SkillAugmentSkill gatekeepersDuty2 = _GatekeepersDuty2();

const UniqueSkill painToQigong = _PainToQigong();
const SkillAugmentSkill painToQigong2 = _PainToQigong2();
const SkillAugmentSkill painToQigong3 = _PainToQigong3();

const UniqueSkill qigongToStats = _QigongToStats();

const UniqueSkill parSlay = _ParSlay();
const SkillAugmentSkill parSlay2 = _ParSlay2();

const UniqueSkill qigongFromParFoes = _QigongFromParFoes();

const UniqueSkill jiQigongResultsTraining = _JiQigongResultsTraining();
const SkillAugmentSkill jiQigongCulminationTraining =
    _JiQigongCulminationTraining();

const UniqueSkill jiQigongMuscleSolstice = _JiQigongMuscleSolstice();

class _BlossomingLightOrb with UniqueSkill implements DirectSpell {
  const _BlossomingLightOrb();

  @override
  String get prettyName => 'Light Sign "Blossoming Light Orb"';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];

  @override
  int get mpCost => 7;

  @override
  int get delay => 6600;

  @override
  List<Element> get elements => const <Element>[Element.spi];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.singleEnemy;

  @override
  int get accModifier => 8;

  @override
  double get defGuard => 50;

  @override
  double get mndGuard => 0;

  @override
  double get multiplier => 136;

  @override
  double get atkFactor => 112;
}

class _QiCrestBlossomingLightOrb
    with UniqueSkill
    implements DirectSpell, ConditionedEffect {
  const _QiCrestBlossomingLightOrb();

  @override
  String get prettyName => 'Light Qi "Qi Crest Blossoming Light Orb"';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[blossomingLightOrb];

  @override
  int get mpCost => 8;

  @override
  int get delay => 5400;

  @override
  List<Element> get elements => const <Element>[Element.spi];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.singleEnemy;

  @override
  int get accModifier => 8;

  @override
  double get defGuard => 50;

  @override
  double get mndGuard => 0;

  @override
  double get multiplier => 148;

  @override
  double get atkFactor => 124;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[StackCountRequirement(StackType.qigong, 1)];
}

class _QiCrestBlossomingLightOrbQigongGain
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, ConditionedEffect, StackCountIncreaseAugment {
  const _QiCrestBlossomingLightOrbQigongGain();

  @override
  String get prettyName => 'Qi Crest Blossoming Light Orb: Qigong Gain';

  @override
  int get cost => 2;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[qiCrestBlossomingLightOrb];

  @override
  SpellSkill get baseSkill => qiCrestBlossomingLightOrb;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[RandomNumberRequirement(50)];

  @override
  StackType get stackType => StackType.qigong;

  @override
  int get stackCountIncrease => 1;
}

class _QiCrestBlossomingLightOrbParAffix
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, ParalysisAugment {
  const _QiCrestBlossomingLightOrbParAffix();

  @override
  String get prettyName => 'Qi Crest Blossoming Light Orb: PAR Affix';

  @override
  int get cost => 2;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[qiCrestBlossomingLightOrb];

  @override
  SpellSkill get baseSkill => qiCrestBlossomingLightOrb;

  @override
  double get parChance => 48;

  @override
  int get parDuration => 12800;
}

class _QiCrestBlossomingLightOrb2
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, PowAugment, NaturallyAugmentedSkill {
  const _QiCrestBlossomingLightOrb2();

  @override
  String get prettyName => 'Qi Crest Blossoming Light Orb: POW ↑';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[qiCrestBlossomingLightOrbQigongGain];

  @override
  DamageSpell get baseSkill => qiCrestBlossomingLightOrb;

  @override
  double get pow => 8;

  @override
  List<NaturalAugment> get naturalAugments =>
      const <NaturalAugment>[qiCrestBlossomingLightOrbQigongPow];
}

class _QiCrestBlossomingLightOrbQigongPow
    with StackBasedEffect, StackBasedAugment, PowIncreasePerStackAugment
    implements NaturalAugment {
  const _QiCrestBlossomingLightOrbQigongPow();

  @override
  DamageSpell get baseSkill => qiCrestBlossomingLightOrb;

  @override
  String get description => 'Additional POW for Qigong';

  @override
  List<EffectRequirement> get effectRequirements => const <EffectRequirement>[
    LearnedSkillRequirement(qiCrestBlossomingLightOrb2),
  ];

  @override
  double get pow => 3;

  @override
  StackType get stackType => StackType.qigong;

  @override
  int? get stackCountCap => stackType.inherentCap;

  @override
  int get stackCountRequirement => 2;
}

class _QiCrestBlossomingLightOrbParBoost
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, ParalysisAugment {
  const _QiCrestBlossomingLightOrbParBoost();

  @override
  String get prettyName => 'Qi Crest Blossoming Light Orb: PAR Boost';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[
    qiCrestBlossomingLightOrbParAffix,
    qiCrestBlossomingLightOrb2,
  ];

  @override
  DamageSpell get baseSkill => qiCrestBlossomingLightOrb;

  @override
  double get parChance => 12;

  @override
  int get parDuration => 3200;
}

class _QiCrestStarPulseShot
    with UniqueSkill
    implements DirectSpell, ConditionedEffect, StackCountIncreaser {
  const _QiCrestStarPulseShot();

  @override
  String get prettyName => 'Star Qi "Qi Crest Star Pulse Shot"';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[qiCrestBlossomingLightOrbQigongGain];

  @override
  int get mpCost => 15;

  @override
  int get delay => 4000;

  @override
  List<Element> get elements => const <Element>[Element.spi];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.rowEnemy;

  @override
  int get accModifier => 0;

  @override
  double get defGuard => 50;

  @override
  double get mndGuard => 0;

  @override
  double get multiplier => 200;

  @override
  double get atkFactor => 112;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[StackCountRequirement(StackType.qigong, 3)];

  @override
  StackType get stackType => StackType.qigong;

  @override
  int get stackCountIncrease => -1;
}

class _QiCrestStarPulseShotQigongParAffix
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, ParalysisAugment, NaturallyAugmentedSkill {
  const _QiCrestStarPulseShotQigongParAffix();

  @override
  String get prettyName => 'Qi Crest Star Pulse Shot: Qigong PAR Affix';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[qiCrestStarPulseShot];

  @override
  SpellSkill get baseSkill => qiCrestStarPulseShot;

  @override
  double get parChance => 40;

  @override
  int get parDuration => 5000;

  @override
  List<NaturalAugment> get naturalAugments =>
      const <NaturalAugment>[qiCrestStarPulseShotQigongParAffixBoost];
}

class _QiCrestStarPulseShotQigongParAffixBoost
    with StackBasedEffect, StackBasedAugment, ParalysisPerStackEffect
    implements NaturalAugment {
  const _QiCrestStarPulseShotQigongParAffixBoost();

  @override
  UniqueSkill get baseSkill => qiCrestStarPulseShot;

  @override
  String get description => 'Additional PAR for Qigong';

  @override
  List<EffectRequirement> get effectRequirements => const <EffectRequirement>[
    LearnedSkillRequirement(qiCrestStarPulseShotQigongParAffix),
  ];

  @override
  StackType get stackType => StackType.qigong;

  @override
  int? get stackCountCap => stackType.inherentCap;

  @override
  int get stackCountRequirement => 0;

  @override
  double get parChance => 4;

  @override
  int get parDuration => 1000;
}

class _MasterfulEarthMovingStarPulseShot
    with UniqueSkill
    implements DirectSpell, ConditionedEffect, StackCountIncreaser {
  const _MasterfulEarthMovingStarPulseShot();

  @override
  String get prettyName =>
      'Ultimate Star "Masterful Earth-Moving Star Pulse Shot"';

  @override
  int get cost => 5;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[qiCrestStarPulseShotQigongParAffix];

  @override
  int get mpCost => 17;

  @override
  int get delay => 4000;

  @override
  List<Element> get elements => const <Element>[Element.ntr, Element.spi];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.rowEnemy;

  @override
  int get accModifier => 0;

  @override
  double get defGuard => 50;

  @override
  double get mndGuard => 0;

  @override
  double get multiplier => 250;

  @override
  double get atkFactor => 200;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[StackCountRequirement(StackType.jiQigong, 1)];

  @override
  StackType get stackType => StackType.jiQigong;

  @override
  int get stackCountIncrease => -1;
}

class _MountainBreakingCannon
    with UniqueSkill
    implements
        DirectSpell,
        OtherFactorSpell,
        ConditionedEffect,
        StackCountIncreaser {
  const _MountainBreakingCannon();

  @override
  String get prettyName => 'Flower Sign "Mountain-Breaking Cannon"';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];

  @override
  int get mpCost => 12;

  @override
  int get delay => 4000;

  @override
  List<Element> get elements => const <Element>[Element.ntr];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.singleEnemy;

  @override
  int get accModifier => -8;

  @override
  double get defGuard => 50;

  @override
  double get mndGuard => 0;

  @override
  double get multiplier => 120;

  @override
  double get atkFactor => 120;

  @override
  double get defFactor => 64;

  @override
  double get mndFactor => 0;

  @override
  double get spdFactor => 0;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[StackCountRequirement(StackType.qigong, 1)];

  @override
  StackType get stackType => StackType.qigong;

  @override
  int get stackCountIncrease => -1;
}

class _MountainBreakingCannonQigongGain
    with UniqueSkill, SkillAugmentSkill
    implements
        SpellAugmentSkill,
        ConditionedEffect,
        StackCountIncreaseAugment,
        NaturallyAugmentedSkill {
  const _MountainBreakingCannonQigongGain();

  @override
  String get prettyName => 'Mountain-Breaking Cannon: Qigong Gain';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[mountainBreakingCannon];

  @override
  SpellSkill get baseSkill => mountainBreakingCannon;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[RandomNumberRequirement(60)];

  @override
  StackType get stackType => StackType.qigong;

  @override
  int get stackCountIncrease => 1;

  @override
  List<NaturalAugment> get naturalAugments =>
      const <NaturalAugment>[mountainBreakingCannonAdditionalQigong];
}

class _MountainBreakingCannonAdditionalQigong
    implements NaturalAugment, StackCountIncreaseAugment {
  const _MountainBreakingCannonAdditionalQigong();

  @override
  UniqueSkill get baseSkill => mountainBreakingCannon;

  @override
  String get description => 'Additional Qigong gain';

  @override
  List<EffectRequirement> get effectRequirements => const <EffectRequirement>[
    LearnedSkillRequirement(mountainBreakingCannonQigongGain),
    RandomNumberRequirement(100 / 3),
  ];

  @override
  StackType get stackType => StackType.qigong;

  @override
  int get stackCountIncrease => 1;
}

class _MountainBreakingCannon2
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, PowAugment, DelayAugment {
  const _MountainBreakingCannon2();

  @override
  String get prettyName => 'Mountain-Breaking Cannon: POW ↑';

  @override
  int get cost => 2;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[
    mountainBreakingCannonQigongGain,
    directAttackCounter,
  ];

  @override
  DamageSpell get baseSkill => mountainBreakingCannon;

  @override
  double get pow => 6;

  @override
  int get delay => -800;
}

class _MountainBreakingCannonDelay
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, DelayAugment {
  const _MountainBreakingCannonDelay();

  @override
  String get prettyName => 'Mountain-Breaking Cannon: Delay ↓';

  @override
  int get cost => 2;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[mountainBreakingCannonQigongGain];

  @override
  DamageSpell get baseSkill => mountainBreakingCannon;

  @override
  int get delay => 2000;
}

class _MountainBreakingCannon3
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, PowAugment, DelayAugment {
  const _MountainBreakingCannon3();

  @override
  String get prettyName => 'Mountain-Breaking Cannon: POW ↑+';

  @override
  int get cost => 2;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[mountainBreakingCannon2, mountainBreakingCannonDelay];

  @override
  DamageSpell get baseSkill => mountainBreakingCannon;

  @override
  double get pow => 6;

  @override
  int get delay => -800;
}

class _MountainBreakingCannonQigongGain2
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, ConditionedEffect, StackCountIncreaseAugment {
  const _MountainBreakingCannonQigongGain2();

  @override
  String get prettyName => 'Mountain-Breaking Cannon: Qigong Gain+';

  @override
  int get cost => 2;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[mountainBreakingCannonDelay];

  @override
  SpellSkill get baseSkill => mountainBreakingCannon;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[RandomNumberRequirement(150)];

  @override
  StackType get stackType => StackType.qigong;

  @override
  int get stackCountIncrease => 0;
}

class _QiCrestMountainBreakingCannon
    with UniqueSkill
    implements
        DirectSpell,
        OtherFactorSpell,
        ConditionedEffect,
        StackCountIncreaser {
  const _QiCrestMountainBreakingCannon();

  @override
  String get prettyName => 'Flower Qi "Qi Crest Mountain-Breaking Cannon"';

  @override
  int get cost => 4;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[mountainBreakingCannonQigongGain];

  @override
  int get mpCost => 14;

  @override
  int get delay => 3000;

  @override
  List<Element> get elements => const <Element>[Element.ntr];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.singleEnemy;

  @override
  int get accModifier => -8;

  @override
  double get defGuard => 40;

  @override
  double get mndGuard => 0;

  @override
  double get multiplier => 140;

  @override
  double get atkFactor => 130;

  @override
  double get defFactor => 88;

  @override
  double get mndFactor => 0;

  @override
  double get spdFactor => 0;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[StackCountRequirement(StackType.qigong, 3)];

  @override
  StackType get stackType => StackType.qigong;

  @override
  int get stackCountIncrease => -2;
}

class _MasterfulMountainBreakingCannon
    with UniqueSkill
    implements DirectSpell, OtherFactorSpell, ConditionedEffect {
  const _MasterfulMountainBreakingCannon();

  @override
  String get prettyName =>
      'Ultimate Flower "Masterful Mountain-Breaking Cannon"';

  @override
  int get cost => 4;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[qiCrestMountainBreakingCannon, painToQigong2];

  @override
  int get mpCost => 10;

  @override
  int get delay => 2000;

  @override
  List<Element> get elements => const <Element>[Element.ntr];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.singleEnemy;

  @override
  int get accModifier => -8;

  @override
  double get defGuard => 40;

  @override
  double get mndGuard => 0;

  @override
  double get multiplier => 160;

  @override
  double get atkFactor => 144;

  @override
  double get defFactor => 144;

  @override
  double get mndFactor => 0;

  @override
  double get spdFactor => 0;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[StackCountRequirement(StackType.jiQigong, 1)];
}

class _MasterfulMountainBreakingCannonGuardPierce
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, GuardAugment {
  const _MasterfulMountainBreakingCannonGuardPierce();

  @override
  String get prettyName => 'Masterful Mountain-Breaking Cannon: Guard Pierce';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[masterfulMountainBreakingCannon, painToQigong3];

  @override
  DamageSpell get baseSkill => masterfulMountainBreakingCannon;

  @override
  double get defGuard => -25;

  @override
  double get mndGuard => 0;
}

class _RestorativeQigong with UniqueSkill implements DirectSpell {
  const _RestorativeQigong();

  @override
  String get prettyName => 'Restorative Qigong';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];

  @override
  int get mpCost => 6;

  @override
  int get delay => 6000;

  @override
  List<Element> get elements => const <Element>[Element.spi];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.singleAlly;

  @override
  int get accModifier => 10000;

  @override
  double get defGuard => 0;

  @override
  double get mndGuard => 0;

  @override
  double get multiplier => 100;

  @override
  double get atkFactor => -25;
}

class _RestorativeQigongAilmentRecovery
    with UniqueSkill, SkillAugmentSkill
    implements
        SpellAugmentSkill,
        PoisonCleanserAugment,
        ParalysisCleanserAugment,
        HeavyCleanserAugment {
  const _RestorativeQigongAilmentRecovery();

  @override
  String get prettyName => 'Restorative Qigong: Ailment Recovery Augment';

  @override
  int get cost => 2;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[restorativeQigong];

  @override
  SpellSkill get baseSkill => restorativeQigong;
}

class _ColorfulRain
    with UniqueSkill
    implements DirectSpell, ConditionedEffect, StackCountIncreaser {
  const _ColorfulRain();

  @override
  String get prettyName => 'Colorful Sign "Colorful Rain"';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[restorativeQigong];

  @override
  int get mpCost => 7;

  @override
  int get delay => 5000;

  @override
  List<Element> get elements => const <Element>[Element.spi];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.self;

  @override
  int get accModifier => 10000;

  @override
  double get defGuard => 0;

  @override
  double get mndGuard => 0;

  @override
  double get multiplier => 100;

  @override
  double get atkFactor => -40;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[StackCountRequirement(StackType.qigong, 1)];

  @override
  StackType get stackType => StackType.qigong;

  @override
  int get stackCountIncrease => -1;
}

class _ColorfulRainQigongGain
    with UniqueSkill, SkillAugmentSkill
    implements
        SpellAugmentSkill,
        ConditionedEffect,
        StackCountIncreaseAugment,
        NaturallyAugmentedSkill {
  const _ColorfulRainQigongGain();

  @override
  String get prettyName => 'Colorful Rain: Qigong Gain';

  @override
  int get cost => 2;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[colorfulRain];

  @override
  SpellSkill get baseSkill => colorfulRain;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[RandomNumberRequirement(80)];

  @override
  StackType get stackType => StackType.qigong;

  @override
  int get stackCountIncrease => 1;

  @override
  List<NaturalAugment> get naturalAugments =>
      const <NaturalAugment>[colorfulRainAdditionalQigong];
}

class _ColorfulRainAdditionalQigong
    implements NaturalAugment, StackCountIncreaseAugment {
  const _ColorfulRainAdditionalQigong();

  @override
  UniqueSkill get baseSkill => colorfulRain;

  @override
  String get description => 'Additional Qigong gain';

  @override
  List<EffectRequirement> get effectRequirements => const <EffectRequirement>[
    LearnedSkillRequirement(colorfulRainQigongGain),
    RandomNumberRequirement(50),
  ];

  @override
  StackType get stackType => StackType.qigong;

  @override
  int get stackCountIncrease => 1;
}

class _ColorfulRainQigongRecoveryUp
    with
        UniqueSkill,
        SkillAugmentSkill,
        StackBasedEffect,
        StackBasedAugment,
        MultiplierMultiplyPerStackAugment
    implements SpellAugmentSkill {
  const _ColorfulRainQigongRecoveryUp();

  @override
  String get prettyName => 'Colorful Rain: Qigong Recovery ↑';

  @override
  int get cost => 2;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[colorfulRainQigongGain];

  @override
  DamageSpell get baseSkill => colorfulRain;

  @override
  StackType get stackType => StackType.qigong;

  @override
  int? get stackCountCap => stackType.inherentCap;

  @override
  int get stackCountRequirement => 0;

  @override
  double get multiplier => 0.04;
}

class _DirectAttackCounter extends BasicAttack
    implements DirectSpell, ConditionedEffect {
  const _DirectAttackCounter();

  @override
  String get prettyName => 'Direct Attack Counter';

  @override
  List<Element> get elements => const <Element>[Element.phy];

  @override
  int get cost => 4;

  @override
  int get delay => -1;

  @override
  SpellTargetMode get targetMode => SpellTargetMode.counter;

  @override
  double get defGuard => 20;

  @override
  double get mndGuard => 0;

  @override
  double get atkFactor => 100;

  @override
  List<EffectRequirement> get effectRequirements => const <EffectRequirement>[
    SelfWithCondition('Damaged by a direct attack (ATK in POW)'),
    RandomNumberRequirement(50),
  ];
}

class _DirectAttackCounter2
    with UniqueSkill, SkillAugmentSkill
    implements
        SpellAugmentSkill,
        ConditionedEffect,
        PowAugment,
        MultiplierAugment {
  const _DirectAttackCounter2();

  @override
  String get prettyName => 'Direct Attack Counter+';

  @override
  int get cost => 2;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[directAttackCounter];

  @override
  DamageSpell get baseSkill => directAttackCounter;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[RandomNumberRequirement(150)];

  @override
  double get pow => 15;

  @override
  double get multiplier => 15;
}

class _DirectAttackCounter3
    with UniqueSkill, SkillAugmentSkill
    implements
        SpellAugmentSkill,
        ConditionedEffect,
        PowAugment,
        MultiplierAugment {
  const _DirectAttackCounter3();

  @override
  String get prettyName => 'Direct Attack Counter++';

  @override
  int get cost => 2;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[directAttackCounter2];

  @override
  DamageSpell get baseSkill => directAttackCounter;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[RandomNumberRequirement(120)];

  @override
  double get pow => 15;

  @override
  double get multiplier => 15;
}

class _QigongEnvelopment
    with UniqueSkill
    implements SpellSkill, StackCountIncreaser {
  const _QigongEnvelopment();

  @override
  String get prettyName => 'Qigong Envelopment';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];

  @override
  int get mpCost => 4;

  @override
  int get delay => 7000;

  @override
  List<Element> get elements => const <Element>[Element.spi];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.self;

  @override
  StackType get stackType => StackType.qigong;

  @override
  int get stackCountIncrease => 3;
}

class _QigongEnvelopment2
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, StackCountIncreaseAugment {
  const _QigongEnvelopment2();

  @override
  String get prettyName => 'Qigong Envelopment: Qigong Gain ↑';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[qigongEnvelopment];

  @override
  SpellSkill get baseSkill => qigongEnvelopment;

  @override
  StackType get stackType => StackType.qigong;

  @override
  int get stackCountIncrease => 1;
}

class _QigongEnvelopment3
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, StackCountIncreaseAugment {
  const _QigongEnvelopment3();

  @override
  String get prettyName => 'Qigong Envelopment: Qigong Gain ↑+';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[qigongEnvelopment2];

  @override
  SpellSkill get baseSkill => qigongEnvelopment;

  @override
  StackType get stackType => StackType.qigong;

  @override
  int get stackCountIncrease => 1;
}

class _InitialQigongGain
    with UniqueSkill
    implements StackCountInitiativeIncreaser {
  const _InitialQigongGain();

  @override
  String get prettyName => 'Initial Qigong Gain';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[focusedGuard];

  @override
  StackType get stackType => StackType.qigong;

  @override
  int get stackCountIncrease => 2;
}

class _InitialQigongGain2
    with UniqueSkill, SkillAugmentSkill, StackCountIncreaseAugment {
  const _InitialQigongGain2();

  @override
  String get prettyName => 'Initial Qigong Gain+';

  @override
  int get cost => 2;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[colorfulRainQigongGain, initialQigongGain];

  @override
  UniqueSkill get baseSkill => initialQigongGain;

  @override
  StackType get stackType => StackType.qigong;

  @override
  int get stackCountIncrease => 1;
}

class _InitialQigongGain3
    with UniqueSkill, SkillAugmentSkill, StackCountIncreaseAugment {
  const _InitialQigongGain3();

  @override
  String get prettyName => 'Initial Qigong Gain++';

  @override
  int get cost => 2;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[initialQigongGain2];

  @override
  UniqueSkill get baseSkill => initialQigongGain;

  @override
  StackType get stackType => StackType.qigong;

  @override
  int get stackCountIncrease => 1;
}

class _Combo
    with
        UniqueSkill,
        ConditionalMultiplierEnhancer,
        BasicAtackConditionalDamageEnhancer
    implements ConditionedEffect {
  const _Combo();

  @override
  String get prettyName => 'Combo';

  @override
  int get cost => 2;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];

  @override
  double get multiplierMultiply => 2;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[SelfWithCondition('Focused effect')];
}

class _Combo2
    with
        UniqueSkill,
        SkillAugmentSkill,
        ConditionalDamageEnhancerAugment,
        ConditionalMultiplierEnhancerAugment
    implements ConditionedEffect {
  const _Combo2();

  @override
  String get prettyName => 'C-C-Combo';

  @override
  int get cost => 2;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[combo];

  @override
  UniqueSkill get baseSkill => combo;

  @override
  double get multiplierMultiply => 0.66;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[SelfWithCondition('Focused effect')];
}

class _FocusedGuard
    with UniqueSkill
    implements FocusReactionerSkill, DamageReceivedBuffer {
  const _FocusedGuard();

  @override
  String get prettyName => 'Focused Guard';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];

  @override
  double get dmgReceivedBuff => 10;

  @override
  int get dmgReceivedBuffDuration => 1;
}

class _FocusedGuard2
    with UniqueSkill, SkillAugmentSkill, DamageReceivedBuffAugment {
  const _FocusedGuard2();

  @override
  String get prettyName => 'Focused Guard+';

  @override
  int get cost => 2;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[focusedGuard];

  @override
  UniqueSkill get baseSkill => focusedGuard;

  @override
  double get dmgReceivedBuff => 10;

  @override
  int get dmgReceivedBuffDuration => 0;
}

class _GatekeepersDuty
    with UniqueSkill
    implements ConditionedEffect, CustomRangeEffect, DefenseBuffer {
  const _GatekeepersDuty();

  @override
  String get prettyName => "Gatekeeper's Duty";

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[SelfTurnStartRequirement()];

  @override
  int get defBuff => 5;

  @override
  SkillRange get effectRange => SkillRange.frontline;
}

class _GatekeepersDuty2
    with UniqueSkill, SkillAugmentSkill, DefenseBuffAugment {
  const _GatekeepersDuty2();

  @override
  String get prettyName => "Gatekeeper's Duty+";

  @override
  int get cost => 2;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[gatekeepersDuty];

  @override
  UniqueSkill get baseSkill => gatekeepersDuty;

  @override
  int get defBuff => 3;
}

class _PainToQigong
    with UniqueSkill
    implements ConditionedDamageReactioner, StackCountIncreaser {
  const _PainToQigong();

  @override
  String get prettyName => 'Pain to Qigong';

  @override
  int get cost => 4;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[qigongEnvelopment];

  @override
  List<EffectRequirement> get reactionRequirements =>
      const <EffectRequirement>[RandomNumberRequirement(50)];

  @override
  StackType get stackType => StackType.qigong;

  @override
  int get stackCountIncrease => 1;
}

class _PainToQigong2
    with UniqueSkill, SkillAugmentSkill
    implements StackCountIncreaseAugment, ConditionedEffect {
  const _PainToQigong2();

  @override
  String get prettyName => 'Pain to Qigong+';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[painToQigong];

  @override
  UniqueSkill get baseSkill => painToQigong;

  @override
  StackType get stackType => StackType.qigong;

  @override
  int get stackCountIncrease => 0;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[RandomNumberRequirement(160)];
}

class _PainToQigong3
    with UniqueSkill, SkillAugmentSkill
    implements StackCountIncreaseAugment, ConditionedEffect {
  const _PainToQigong3();

  @override
  String get prettyName => 'Pain to Qigong++';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[painToQigong2];

  @override
  UniqueSkill get baseSkill => painToQigong;

  @override
  StackType get stackType => StackType.qigong;

  @override
  int get stackCountIncrease => 0;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[RandomNumberRequirement(125)];
}

class _QigongToStats
    with
        UniqueSkill,
        StackBasedEffect,
        StackBasedSkill,
        AttackIncreasePerStackEffect,
        DefenseIncreasePerStackEffect,
        SpeedIncreasePerStackEffect {
  const _QigongToStats();

  @override
  String get prettyName => 'Qigong to Stats';

  @override
  int get cost => 4;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[qigongEnvelopment];

  @override
  StackType get stackType => StackType.qigong;

  @override
  int? get stackCountCap => stackType.inherentCap;

  @override
  int get stackCountRequirement => 0;

  @override
  int get atkIncrease => 2;

  @override
  int get defIncrease => 2;

  @override
  int get spdIncrease => 2;
}

class _ParSlay
    with UniqueSkill
    implements ConditionalMultiplierEnhancer, ConditionedEffect {
  const _ParSlay();

  @override
  String get prettyName => 'PAR Slay';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[TargetWithCondition('PAR')];

  @override
  bool checkValidReport(SkillReport report) {
    UniqueSkill skill = report.baseSkill;
    return skill is DamageSpell && skill.targetMode.targetsEnemy;
  }

  @override
  double get multiplierMultiply => 1.5;
}

class _ParSlay2
    with UniqueSkill, SkillAugmentSkill, ConditionalDamageEnhancerAugment
    implements ConditionalMultiplierEnhancerAugment {
  const _ParSlay2();

  @override
  String get prettyName => 'PAR Slay+';

  @override
  int get cost => 2;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[parSlay];

  @override
  UniqueSkill get baseSkill => parSlay;

  @override
  double get multiplierMultiply => 0.3;
}

class _QigongFromParFoes
    with UniqueSkill
    implements ConditionedAttackReactioner, StackCountIncreaser {
  const _QigongFromParFoes();

  @override
  String get prettyName => 'Qigong From PAR-Afflicted Foes';

  @override
  int get cost => 5;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[restorativeQigongAilmentRecovery];

  @override
  List<EffectRequirement> get reactionRequirements =>
      const <EffectRequirement>[TargetWithCondition('PAR')];

  @override
  StackType get stackType => StackType.qigong;

  @override
  int get stackCountIncrease => 2;
}

class _JiQigongResultsTraining
    with UniqueSkill
    implements ConditionedEffect, AllIncreaser {
  const _JiQigongResultsTraining();

  @override
  String get prettyName => 'Ji Qigong: Results of Training';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[PassiveSkill.masterfulQigongEnvelopment];

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[StackCountRequirement(StackType.jiQigong, 1)];

  @override
  int get atkIncrease => 10;

  @override
  int get defIncrease => 10;

  @override
  int get magIncrease => 10;

  @override
  int get mndIncrease => 10;

  @override
  int get spdIncrease => 10;

  @override
  int get accIncrease => 10;

  @override
  int get evaIncrease => 10;
}

class _JiQigongCulminationTraining
    with UniqueSkill, SkillAugmentSkill
    implements AllIncreaseAugment {
  const _JiQigongCulminationTraining();

  @override
  String get prettyName => 'Ji Qigong: Culmination of Training';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[painToQigong3, jiQigongResultsTraining];

  @override
  UniqueSkill get baseSkill => jiQigongResultsTraining;

  @override
  int get atkIncrease => 10;

  @override
  int get defIncrease => 10;

  @override
  int get magIncrease => 10;

  @override
  int get mndIncrease => 10;

  @override
  int get spdIncrease => 10;

  @override
  int get accIncrease => 10;

  @override
  int get evaIncrease => 10;
}

class _JiQigongMuscleSolstice
    with UniqueSkill
    implements ConditionedEffect, PermanentAllBuffer {
  const _JiQigongMuscleSolstice();

  @override
  String get prettyName => 'Ji Qigong: Muscle Solstice';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[
    PassiveSkill.masterfulQigongEnvelopment,
    PassiveSkill.parRemovalDown2,
  ];

  @override
  List<EffectRequirement> get effectRequirements => const <EffectRequirement>[
    StackCountRequirement(StackType.jiQigong, 1),
    SelfTurnStartRequirement(),
  ];

  @override
  int get permAtkBuff => 1;

  @override
  double get permAtkBuffCap => 10;

  @override
  int get permDefBuff => 1;

  @override
  double get permDefBuffCap => 10;

  @override
  int get permMagBuff => 1;

  @override
  double get permMagBuffCap => 10;

  @override
  int get permMndBuff => 1;

  @override
  double get permMndBuffCap => 10;

  @override
  int get permSpdBuff => 1;

  @override
  double get permSpdBuffCap => 10;

  @override
  int get permAccBuff => 1;

  @override
  double get permAccBuffCap => 10;

  @override
  int get permEvaBuff => 1;

  @override
  double get permEvaBuffCap => 10;
}
