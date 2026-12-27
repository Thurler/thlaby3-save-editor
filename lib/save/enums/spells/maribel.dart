import 'package:thlaby3_save_editor/save/enums/character.dart';
import 'package:thlaby3_save_editor/save/enums/element.dart';
import 'package:thlaby3_save_editor/save/enums/skills/ailment.dart';
import 'package:thlaby3_save_editor/save/enums/skills/buff.dart';
import 'package:thlaby3_save_editor/save/enums/skills/conditional_damage.dart';
import 'package:thlaby3_save_editor/save/enums/skills/debuff.dart';
import 'package:thlaby3_save_editor/save/enums/skills/requirement.dart';
import 'package:thlaby3_save_editor/save/enums/skills/skill.dart';
import 'package:thlaby3_save_editor/save/enums/skills/skill_augment.dart';
import 'package:thlaby3_save_editor/save/enums/skills/stack_count.dart';
import 'package:thlaby3_save_editor/save/enums/skills/stat.dart';
import 'package:thlaby3_save_editor/save/enums/skills/turn_count.dart';
import 'package:thlaby3_save_editor/save/enums/skills/unique.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell_augment.dart';
import 'package:thlaby3_save_editor/spell_analyze.dart';

const SpellSkill hazyBarrierDefense = _HazyBarrierDefense();

const DamageSpell hazyBarrierAttack = _HazyBarrierAttack();
const SpellAugmentSkill hazyBarrierAttackLucidification =
    _HazyBarrierAttackLucidification();
const SpellAugmentSkill hazyBarrierAttackSpi = _HazyBarrierAttackSpi();

const SpellSkill noviceBarrier = _NoviceHandmadeBarrier();
const SpellAugmentSkill noviceBarrierRecovery = _NoviceBarrierRecovery();
const SpellAugmentSkill noviceBarrier2 = _NoviceHandmadeBarrier2();
const SpellAugmentChainSkill noviceBarrierRecovery2 = _NoviceBarrierRecovery2();
const SpellAugmentSkill noviceBarrier3 = _NoviceHandmadeBarrier3();
const SpellAugmentSkill noviceBarrierKnowledge = _NoviceBarrierKnowledge();

const DamageSpell disorderlyBarrier = _DisorderlyDuplexBarrier();
const SpellAugmentSkill disorderlyBarrierThirdLayer =
    _DisorderlyDuplexBarrierLayer3();
const NaturalAugment disorderlyBarrierThirdLayerCooldown =
    _DisorderlyDuplexBarrierLayer3Cooldown();
const SpellAugmentSkill disorderlyBarrierFourthLayer =
    _DisorderlyDuplexBarrierLayer4();
const NaturalAugment disorderlyBarrierFourthLayerCooldown =
    _DisorderlyDuplexBarrierLayer4Cooldown();
const SpellAugmentSkill disorderlyBarrierExpansion =
    _DisorderlyBarrierExpansion();

const SpellSkill overflowingAnomalousPower = _OverflowingAnomalousPower();
const SpellAugmentSkill overflowingAnomalousPowerAnomaly =
    _OverflowingAnomalousPowerAnomaly();
const SpellAugmentSkill overflowingAnomalousPowerFearsome =
    _OverflowingAnomalousPowerFearsome();
const SpellAugmentSkill overflowingAnomalousPowerBudding =
    _OverflowingAnomalousPowerBudding();

const DamageSpell abilityUnbridled = _AbilityUnbridled();
const SpellAugmentSkill abilityUnbridledGuardPierce =
    _AbilityUnbridledGuardPierce();
const SpellAugmentSkill abilityUnbridledPowerControl =
    _AbilityUnbridledPowerControl();
const SpellAugmentSkill abilityUnbridledGuardPierce2 =
    _AbilityUnbridledGuardPierce2();
const SpellAugmentSkill abilityUnbridledPowerDevelopment =
    _AbilityUnbridledPowerDevelopment();
const SpellAugmentSkill abilityUnbridledPowerAwakening =
    _AbilityUnbridledPowerAwakening();

const DamageSpell chaosBarrier = _ChaosBarrier();
const NaturalAugment chaosBarrierEnemyBuff = _ChaosBarrierEnemyBuff();
const SpellAugmentSkill chaosBarrierBoundary = _ChaosBarrierBoundary();
const SpellAugmentSkill chaosBarrierDoubleBoost = _ChaosBarrierDoubleBoost();

const DamageSpell hazyMoonBarrier = _HazyMoonBarrier();

const UniqueSkill relativePsychology = _RelativePsychologyKnowledge();

const UniqueSkill boundaryManipulation = _BoundaryManipulation();

const UniqueSkill boundaryAnchoring = _BoundaryAnchoring();

const UniqueSkill abilitySeeBarriers = _AbilitySeeBarriers();
const SkillAugmentSkill abilityUnderstandBoundaries =
    _AbilityUnderstandBoundaries();

const UniqueSkill relativePsychologySecrets = _RelativePsychologySecrets();
const SkillAugmentSkill relativePsychologyMastery =
    _RelativePsychologyMastery();

const UniqueSkill renkosEyes = _RenkoEyes();
const SkillAugmentSkill renkosPartner = _RenkosPartner();

class _HazyBarrierDefense
    with UniqueSkill, SpellSkill
    implements DefenseBuffer, MindBuffer, DamageReceivedBuffer {
  const _HazyBarrierDefense();

  @override
  String get prettyName => 'Hazy Barrier Defense';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];

  @override
  int get mpCost => 8;

  @override
  int get delay => 8000;

  @override
  List<Element> get elements => const <Element>[Element.drk];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.singleAlly;

  @override
  int get defBuff => 20;

  @override
  int get mndBuff => 20;

  @override
  double get dmgReceivedBuff => 20;

  @override
  int get dmgReceivedBuffDuration => 1;
}

abstract class _MaribelSpell
    with UniqueSkill
    implements DamageSpell, NaturallyAugmentedSkill {
  const _MaribelSpell();

  @override
  List<NaturalAugment> get naturalAugments => <NaturalAugment>[
    if (this != abilityUnbridled) _AllGuardPierce(this),
  ];
}

abstract class _HazyAttackSpell extends _MaribelSpell
    with UniqueSkill
    implements DamageSpell, NaturallyAugmentedSkill {
  const _HazyAttackSpell();

  @override
  List<NaturalAugment> get naturalAugments => <NaturalAugment>[
    ...super.naturalAugments,
    _HazyBarrierAttackAbsorption(this),
    _HazyBarrierAttackAbsorption.focused(this),
  ];
}

abstract class _NonHazyAttackSpell extends _MaribelSpell
    with UniqueSkill
    implements DamageSpell, NaturallyAugmentedSkill {
  const _NonHazyAttackSpell();

  @override
  List<NaturalAugment> get naturalAugments => <NaturalAugment>[
    ...super.naturalAugments,
    _HazyBarrierAttackAbsorption.nonHazy(this),
    _HazyBarrierAttackAbsorption.focused(this),
  ];
}

class _HazyBarrierAttack extends _HazyAttackSpell implements MagicSpell {
  const _HazyBarrierAttack();

  @override
  String get prettyName => 'Hazy Barrier Attack';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];

  @override
  int get mpCost => 10;

  @override
  int get delay => 6000;

  @override
  List<Element> get elements => const <Element>[Element.drk];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.singleEnemy;

  @override
  int get accModifier => 12;

  @override
  double get multiplier => 133;

  @override
  double get defGuard => 0;

  @override
  double get mndGuard => 50;

  @override
  double get magFactor => 110;
}

class _HazyBarrierAttackLucidification
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, PowAugment, MultiplierAugment {
  const _HazyBarrierAttackLucidification();

  @override
  String get prettyName => 'Hazy Barrier Attack: Barrier Lucidification';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[hazyBarrierAttack];

  @override
  DamageSpell get baseSkill => hazyBarrierAttack;

  @override
  double get pow => 16;

  @override
  double get multiplier => 16;
}

class _HazyBarrierAttackSpi
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, ElementAugment {
  const _HazyBarrierAttackSpi();

  @override
  String get prettyName => 'Hazy Barrier Attack: SPI Augment';

  @override
  int get cost => 4;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[
    disorderlyBarrierThirdLayer,
    hazyBarrierAttackLucidification,
  ];

  @override
  DamageSpell get baseSkill => hazyBarrierAttack;

  @override
  List<Element> get elements => const <Element>[Element.spi];
}

class _HazyBarrierAttackAbsorption
    implements NaturalAugment, AllBuffAmplifyAugment {
  @override
  final DamageSpell baseSkill;

  @override
  final List<EffectRequirement> effectRequirements;

  @override
  final String description;

  const _HazyBarrierAttackAbsorption(this.baseSkill) :
    description = 'Hazy Buff Absorption',
    effectRequirements = const <EffectRequirement>[
      LearnedSkillRequirement(PassiveSkill.hazyBuffAbsorption),
      RandomNumberRequirement(66),
    ];

  const _HazyBarrierAttackAbsorption.nonHazy(this.baseSkill) :
    description = 'Hazy Buff Absorption (Non-Hazy Spell)',
    effectRequirements = const <EffectRequirement>[
      LearnedSkillRequirement(PassiveSkill.maryMagician),
      RandomNumberRequirement(33),
    ];

  const _HazyBarrierAttackAbsorption.focused(this.baseSkill) :
    description = 'Hazy Buff Absorption (Focused)',
    effectRequirements = const <EffectRequirement>[
      LearnedSkillRequirement(PassiveSkill.maryMagician),
      SelfWithCondition('Focused effect'),
    ];

  @override
  BuffAmplificationRange get amplificationRange =>
      BuffAmplificationRange.fromTargetMode(baseSkill.targetMode);

  @override
  double get atkBuffMultiplier => -0.2;

  @override
  double get defBuffMultiplier => -0.2;

  @override
  double get magBuffMultiplier => -0.2;

  @override
  double get mndBuffMultiplier => -0.2;

  @override
  double get spdBuffMultiplier => -0.2;

  @override
  double get accBuffMultiplier => -0.2;

  @override
  double get evaBuffMultiplier => -0.2;
}

class _AllGuardPierce implements NaturalAugment, GuardAugment {
  @override
  final DamageSpell baseSkill;

  const _AllGuardPierce(this.baseSkill);

  @override
  String get description => PassiveSkill.allEncompassingGuardPierce.prettyName;

  @override
  List<EffectRequirement> get effectRequirements => const <EffectRequirement>[
    LearnedSkillRequirement(PassiveSkill.allEncompassingGuardPierce),
  ];

  @override
  double get defGuard => 0;

  @override
  double get mndGuard => -10;
}

class _NoviceHandmadeBarrier
    with UniqueSkill
    implements
        SpellSkill,
        CooldownSpell,
        DamageDealtBuffer,
        TurnCountResetSkill {
  const _NoviceHandmadeBarrier();

  @override
  String get prettyName => 'Novice Handmade Barrier';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[hazyBarrierDefense];

  @override
  int get mpCost => 20;

  @override
  int get delay => 3000;

  @override
  int get cooldown => 3;

  @override
  List<Element> get elements => const <Element>[Element.drk];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.allAllies;

  @override
  double get dmgDealtBuff => 20;

  @override
  int get dmgDealtBuffDuration => 1;
}

class _NoviceBarrierRecovery
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, PercentHealAugment {
  static const double recoveryValue = 20;

  const _NoviceBarrierRecovery();

  @override
  String get prettyName => 'Novice Handmade Barrier: Recovery Augment';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[noviceBarrier];

  @override
  SpellSkill get baseSkill => noviceBarrier;

  @override
  double get healPercent => recoveryValue;
}

class _NoviceHandmadeBarrier2
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, DamageDealtBuffAugment {
  const _NoviceHandmadeBarrier2();

  @override
  String get prettyName => 'Novice Handmade Barrier: Boost ↑';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[noviceBarrier];

  @override
  SpellSkill get baseSkill => noviceBarrier;

  @override
  double get dmgDealtBuff => 10;

  @override
  int get dmgDealtBuffDuration => 0;
}

class _NoviceBarrierRecovery2
    with
        UniqueSkill,
        SkillAugmentSkill,
        StackBasedEffect,
        StackBasedAugment,
        TurnCountBasedAugment,
        PercentHealPerStackEffect
    implements SpellAugmentChainSkill {
  static const int recoveryCap = 30;

  const _NoviceBarrierRecovery2();

  @override
  String get prettyName => 'Novice Handmade Barrier: Recovery ↑';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[noviceBarrierRecovery];

  @override
  SpellSkill get baseSkill => noviceBarrier;

  @override
  SpellAugmentSkill get baseAugment => noviceBarrierRecovery;

  @override
  double get baseHealPercent => _NoviceBarrierRecovery.recoveryValue;

  @override
  double get healPercent => 5;

  @override
  int? get stackCountCap =>
      (recoveryCap ~/ healPercent) + stackCountRequirement;

  @override
  int get stackCountRequirement => 2;

  @override
  Set<int>? get stacksOverride => <int>{0, 3, 4, 5, 6, 7, 8};
}

class _NoviceHandmadeBarrier3
    with
        UniqueSkill,
        SkillAugmentSkill,
        StackBasedEffect,
        StackBasedAugment,
        TurnCountBasedAugment,
        DamageDealtBuffAugment,
        DamageDealtBuffPerStackEffect
    implements SpellAugmentSkill {
  static const int buffCap = 40;

  const _NoviceHandmadeBarrier3();

  @override
  String get prettyName => 'Novice Handmade Barrier: Boost ↑+';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[noviceBarrier2];

  @override
  SpellSkill get baseSkill => noviceBarrier;

  @override
  double get dmgDealtBuff => 4;

  @override
  int get dmgDealtBuffDuration => 0;

  @override
  int? get stackCountCap => (buffCap ~/ dmgDealtBuff) + stackCountRequirement;

  @override
  int get stackCountRequirement => 2;

  @override
  Set<int>? get stacksOverride => <int>{0, 3, 4, 5, 7, 9, 12};
}

class _NoviceBarrierKnowledge
    with
        UniqueSkill,
        SkillAugmentSkill,
        StackBasedEffect,
        StackBasedAugment,
        TurnCountBasedAugment,
        AtbIncreasePerStackEffect
    implements SpellAugmentSkill, CustomAugmentRange {
  static const int increaseCap = 4000;

  const _NoviceBarrierKnowledge();

  @override
  String get prettyName => "Novice Handmade Barrier: Dr. Latency's Knowledge";

  @override
  int get cost => 5;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[noviceBarrierRecovery2, noviceBarrier3];

  @override
  SpellSkill get baseSkill => noviceBarrier;

  @override
  int? get stackCountCap =>
      stackCountRequirement + (increaseCap ~/ atbIncrease);

  @override
  int get stackCountRequirement => 2;

  @override
  int get atbIncrease => 800;

  @override
  AugmentRange get augmentRange => AugmentRange.frontlineMinusSelf;
}

class _DisorderlyDuplexBarrier extends _NonHazyAttackSpell
    implements
        MagicSpell,
        CooldownSpell,
        ShockInflictor,
        NaturallyAugmentedSkill {
  const _DisorderlyDuplexBarrier();

  @override
  String get prettyName => 'Disorderly Duplex Barrier';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[hazyBarrierAttack];

  @override
  int get mpCost => 16;

  @override
  int get delay => 4000;

  @override
  List<Element> get elements => const <Element>[Element.drk];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.singleEnemy;

  @override
  int get cooldown => 4;

  @override
  int get accModifier => 12;

  @override
  double get multiplier => 150;

  @override
  double get defGuard => 0;

  @override
  double get mndGuard => 50;

  @override
  double get magFactor => 150;

  @override
  double get shkChance => 66;

  @override
  List<NaturalAugment> get naturalAugments => <NaturalAugment>[
    ...super.naturalAugments,
    disorderlyBarrierThirdLayerCooldown,
    disorderlyBarrierFourthLayerCooldown,
  ];
}

class _DisorderlyDuplexBarrierLayer3
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, TerrorAugment {
  const _DisorderlyDuplexBarrierLayer3();

  @override
  String get prettyName => 'Disorderly Duplex Barrier: Third Layer';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[disorderlyBarrier];

  @override
  SpellSkill get baseSkill => disorderlyBarrier;

  @override
  double get trrChance => 55;

  @override
  int get trrDuration => 16000;
}

class _DisorderlyDuplexBarrierLayer3Cooldown
    implements NaturalAugment, CooldownAugment {
  const _DisorderlyDuplexBarrierLayer3Cooldown();

  @override
  SpellSkill get baseSkill => disorderlyBarrier;

  @override
  String get description => 'Diminished cooldown effect';

  @override
  List<EffectRequirement> get effectRequirements => const <EffectRequirement>[
    LearnedSkillRequirement(disorderlyBarrierThirdLayer),
    RandomNumberRequirement(66),
  ];

  @override
  int get cooldown => -1;
}

class _DisorderlyDuplexBarrierLayer4
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, DeathAugment {
  const _DisorderlyDuplexBarrierLayer4();

  @override
  String get prettyName => 'Disorderly Duplex Barrier: Fourth Layer';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[disorderlyBarrierThirdLayer];

  @override
  SpellSkill get baseSkill => disorderlyBarrier;

  @override
  double get dthChance => 44;
}

class _DisorderlyDuplexBarrierLayer4Cooldown
    implements NaturalAugment, CooldownAugment {
  const _DisorderlyDuplexBarrierLayer4Cooldown();

  @override
  SpellSkill get baseSkill => disorderlyBarrier;

  @override
  String get description => 'Diminished cooldown effect';

  @override
  List<EffectRequirement> get effectRequirements => const <EffectRequirement>[
    LearnedSkillRequirement(disorderlyBarrierFourthLayer),
    RandomNumberRequirement(66),
  ];

  @override
  int get cooldown => -1;
}

class _DisorderlyBarrierExpansion
    with UniqueSkill, SkillAugmentSkill
    implements
        SpellAugmentSkill,
        MPCostAugment,
        CustomAugmentRange,
        ConditionedEffect {
  const _DisorderlyBarrierExpansion();

  @override
  String get prettyName => 'Disorderly Duplex Barrier: Expansion';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[disorderlyBarrierFourthLayer];

  @override
  SpellSkill get baseSkill => disorderlyBarrier;

  @override
  int get mpCost => disorderlyBarrier.mpCost; // Doubles cost

  @override
  AugmentRange get augmentRange => AugmentRange.allEnemies;

  @override
  List<EffectRequirement> get effectRequirements => const <EffectRequirement>[
    SelfWithCondition('Focused effect or Damage Dealt buff'),
  ];
}

class _OverflowingAnomalousPower
    with UniqueSkill
    implements
        HpPercentDamageSpell,
        AttackBuffer,
        DefenseBuffer,
        MagicBuffer,
        MindBuffer,
        SpeedBuffer {
  const _OverflowingAnomalousPower();

  @override
  String get prettyName => 'Overflowing Anomalous Power';

  @override
  int get cost => 3;

  @override
  int get mpCost => 16;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[abilitySeeBarriers];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.self;

  @override
  List<Element> get elements => const <Element>[Element.drk];

  @override
  int get delay => 7700;

  @override
  int get atkBuff => 24;

  @override
  int get defBuff => 24;

  @override
  int get magBuff => 24;

  @override
  int get mndBuff => 24;

  @override
  int get spdBuff => 24;

  @override
  double get hpPercentDamage => 12;
}

class _OverflowingAnomalousPowerAnomaly
    with UniqueSkill, SkillAugmentSkill
    implements
        SpellAugmentSkill,
        CooldownAugment,
        HpPercentDamageAugment,
        AttackBuffAugment,
        DefenseBuffAugment,
        MagicBuffAugment,
        MindBuffAugment,
        SpeedBuffAugment {
  const _OverflowingAnomalousPowerAnomaly();

  @override
  String get prettyName => 'Overflowing Anomalous Power: Menacing Anomaly';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[overflowingAnomalousPower];

  @override
  SpellSkill get baseSkill => overflowingAnomalousPower;

  @override
  int get cooldown => 2;

  @override
  double get hpPercentDamage => 6;

  @override
  int get atkBuff => 12;

  @override
  int get defBuff => 12;

  @override
  int get magBuff => 12;

  @override
  int get mndBuff => 12;

  @override
  int get spdBuff => 12;
}

class _OverflowingAnomalousPowerFearsome
    with UniqueSkill, SkillAugmentSkill
    implements
        SpellAugmentSkill,
        CooldownAugment,
        HpPercentDamageAugment,
        AttackBuffAugment,
        DefenseBuffAugment,
        MagicBuffAugment,
        MindBuffAugment,
        SpeedBuffAugment {
  const _OverflowingAnomalousPowerFearsome();

  @override
  String get prettyName =>
      'Overflowing Anomalous Power: Fearsome Anomalous Avatar';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[overflowingAnomalousPowerAnomaly];

  @override
  SpellSkill get baseSkill => overflowingAnomalousPower;

  @override
  int get cooldown => 1;

  @override
  double get hpPercentDamage => 6;

  @override
  int get atkBuff => 12;

  @override
  int get defBuff => 12;

  @override
  int get magBuff => 12;

  @override
  int get mndBuff => 12;

  @override
  int get spdBuff => 12;
}

class _OverflowingAnomalousPowerBudding
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, TurnCountIncreaseAugment {
  const _OverflowingAnomalousPowerBudding();

  @override
  String get prettyName =>
      'Overflowing Anomalous Power: Budding of Latent Power';

  @override
  int get cost => 4;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[overflowingAnomalousPowerAnomaly];

  @override
  SpellSkill get baseSkill => overflowingAnomalousPower;

  @override
  int get turnCountIncrease => 1;
}

class _AbilityUnbridled extends _NonHazyAttackSpell
    implements MagicSpell, TurnCountResetSkill {
  const _AbilityUnbridled();

  @override
  String get prettyName => 'Ability Unbridled';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];

  @override
  int get mpCost => 32;

  @override
  int get delay => 4000;

  @override
  List<Element> get elements => const <Element>[Element.voi];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.allEnemies;

  @override
  int get accModifier => 24;

  @override
  double get multiplier => 200;

  @override
  double get defGuard => 0;

  @override
  double get mndGuard => 50;

  @override
  double get magFactor => 120;
}

class _AbilityUnbridledGuardPierce
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, GuardAugment {
  const _AbilityUnbridledGuardPierce();

  @override
  String get prettyName => 'Ability Unbridled: Guard Pierce';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[abilityUnbridled];

  @override
  DamageSpell get baseSkill => abilityUnbridled;

  @override
  double get defGuard => 0;

  @override
  double get mndGuard => -15;
}

class _AbilityUnbridledPowerControl
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, MultiplierAugment {
  const _AbilityUnbridledPowerControl();

  @override
  String get prettyName => 'Ability Unbridled: Power Control';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[abilityUnbridled];

  @override
  DamageSpell get baseSkill => abilityUnbridled;

  @override
  double get multiplier => 80;
}

class _AbilityUnbridledGuardPierce2
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, GuardAugment {
  const _AbilityUnbridledGuardPierce2();

  @override
  String get prettyName => 'Ability Unbridled: Guard Pierce+';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[abilityUnbridledGuardPierce];

  @override
  DamageSpell get baseSkill => abilityUnbridled;

  @override
  double get defGuard => 0;

  @override
  double get mndGuard => -10;
}

class _AbilityUnbridledPowerDevelopment
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, MultiplierAugment {
  const _AbilityUnbridledPowerDevelopment();

  @override
  String get prettyName => 'Ability Unbridled: Power Development';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[abilityUnbridledPowerControl];

  @override
  DamageSpell get baseSkill => abilityUnbridled;

  @override
  double get multiplier => 80;
}

class _AbilityUnbridledPowerAwakening
    with
        UniqueSkill,
        SkillAugmentSkill,
        StackBasedEffect,
        StackBasedAugment,
        PowMultiplyPerStackAugment
    implements SpellAugmentSkill {
  static const double maxIncrease = 0.5; // 50% multiplier

  const _AbilityUnbridledPowerAwakening();

  @override
  String get prettyName => 'Ability Unbridled: Power Awakening';

  @override
  int get cost => 4;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[abilityUnbridledPowerDevelopment];

  @override
  DamageSpell get baseSkill => abilityUnbridled;

  @override
  StackType get stackType => StackType.missingHp;

  @override
  int get stackCountRequirement => 0;

  @override
  int? get stackCountCap => 99;

  @override
  double get pow => maxIncrease / stackCountCap!;
}

class _ChaosBarrier extends _NonHazyAttackSpell
    implements MagicSpell, NaturallyAugmentedSkill {
  const _ChaosBarrier();

  @override
  String get prettyName => 'Chaos Barrier';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[noviceBarrier2, disorderlyBarrierThirdLayer];

  @override
  List<NaturalAugment> get naturalAugments => <NaturalAugment>[
    ...super.naturalAugments,
    chaosBarrierEnemyBuff,
  ];

  @override
  int get mpCost => 12;

  @override
  int get delay => 5000;

  @override
  List<Element> get elements => const <Element>[Element.drk];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.singleEnemy;

  @override
  int get accModifier => 0;

  @override
  double get multiplier => 140;

  @override
  double get defGuard => 0;

  @override
  double get mndGuard => 50;

  @override
  double get magFactor => 120;
}

class _ChaosBarrierEnemyBuff
    with StackBasedEffect, StackBasedAugment, PowMultiplyPerStackAugment
    implements NaturalAugment {
  static const int fraction = 5; // 1/5 of buff potency

  const _ChaosBarrierEnemyBuff();

  @override
  DamageSpell get baseSkill => chaosBarrier;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[TargetWithCondition('buffs')];

  @override
  String get description => 'Extra POW for buffs';

  @override
  int? get stackCountCap => 700; // 100 for each stat

  @override
  int get stackCountRequirement => 0;

  @override
  StackType get stackType => StackType.targetBuffs;

  @override
  double get pow => 0.01 / fraction; // 0.01 normalizes 1% per buff count
}

class _ChaosBarrierBoundary
    with
        UniqueSkill,
        SkillAugmentSkill,
        StackBasedEffect,
        StackBasedAugment,
        PowMultiplyPerStackAugment
    implements SpellAugmentSkill {
  static const int fraction = 4; // 1/4 of debuff potency

  const _ChaosBarrierBoundary();

  @override
  String get prettyName => 'Chaos Barrier: Boundary Between Chaos and Order';

  @override
  int get cost => 4;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[chaosBarrier];

  @override
  DamageSpell get baseSkill => chaosBarrier;

  @override
  int get stackCountRequirement => 0;

  @override
  int? get stackCountCap => 700; // 100 for each stat

  @override
  StackType get stackType => StackType.targetDebuffs;

  @override
  double get pow => 0.01 / fraction; // 0.01 normalizes 1% per buff count
}

class _ChaosBarrierDoubleBoost
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, DamageDealtAmplifyAugment {
  const _ChaosBarrierDoubleBoost();

  @override
  String get prettyName => 'Chaos Barrier: Double Boost';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[chaosBarrier];

  @override
  DamageSpell get baseSkill => chaosBarrier;

  @override
  double get dmgDealtAmplification => 2;
}

class _HazyMoonBarrier extends _HazyAttackSpell implements MagicSpell {
  const _HazyMoonBarrier();

  @override
  String get prettyName => 'Hazy Moon Barrier';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[hazyBarrierAttackSpi];

  @override
  int get mpCost => 32;

  @override
  int get delay => 5000;

  @override
  List<Element> get elements => const <Element>[Element.mys];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.singleEnemy;

  @override
  int get accModifier => -12;

  @override
  double get multiplier => 160;

  @override
  double get defGuard => 0;

  @override
  double get mndGuard => 50;

  @override
  double get magFactor => 160;
}

class _RelativePsychologyKnowledge
    with UniqueSkill
    implements
        TerrorResIncreaser,
        SilenceResIncreaser,
        DeathResIncreaser,
        DebuffResIncreaser {
  const _RelativePsychologyKnowledge();

  @override
  String get prettyName => 'Relative Psychology Knowledge';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];

  @override
  int get trrIncrease => 12;

  @override
  int get silIncrease => 12;

  @override
  int get dthIncrease => 12;

  @override
  int get dbfIncrease => 12;
}

class _BoundaryManipulation
    with UniqueSkill
    implements ConditionedEffect, MindDebuffAmplifier {
  const _BoundaryManipulation();

  @override
  String get prettyName => 'Boundary Manipulation';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[relativePsychology];

  @override
  double get mndDebuffMultiplier => 1.16;

  @override
  DebuffAmplificationRange get amplificationRange =>
      DebuffAmplificationRange.allEnemies;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[SelfTurnStartRequirement()];
}

class _BoundaryAnchoring
    with UniqueSkill
    implements ConditionedEffect, CustomRangeEffect, PermanentMindDebuffer {
  const _BoundaryAnchoring();

  @override
  String get prettyName => 'Boundary Anchoring';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[boundaryManipulation];

  @override
  int get permMndDebuff => 1;

  @override
  double get permMndDebuffCap => 12;

  @override
  List<EffectRequirement> get effectRequirements => const <EffectRequirement>[
    SelfTurnStartRequirement(),
    TargetWithCondition('MND debuff'),
  ];

  @override
  SkillRange get effectRange => SkillRange.allEnemies;
}

class _AbilitySeeBarriers
    with UniqueSkill, ConditionalMultiplierEnhancer
    implements ConditionedEffect, PercentDamageReducer {
  const _AbilitySeeBarriers();

  @override
  String get prettyName => 'Ability to See Barriers';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[relativePsychology];

  @override
  double get dmgReducedPercent => 10;

  @override
  double get multiplierMultiply => 1.1;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[OpponentWithBuffsRequirement()];

  @override
  bool checkValidReport(SkillReport report) => report.baseSkill is DamageSpell;
}

class _AbilityUnderstandBoundaries
    with
        UniqueSkill,
        SkillAugmentSkill,
        ConditionalDamageEnhancerAugment,
        ConditionalMultiplierEnhancerAugment
    implements PercentDamageReduceAugment {
  const _AbilityUnderstandBoundaries();

  @override
  String get prettyName => 'Ability to Understand Boundaries';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[PassiveSkill.abilityFiddleBarriers];

  @override
  UniqueSkill get baseSkill => abilitySeeBarriers;

  @override
  double get dmgReducedPercent => 6;

  @override
  double get multiplierMultiply => 0.06;
}

class _RelativePsychologySecrets
    with UniqueSkill
    implements
        SilenceDurationAmplifier,
        TerrorDurationAmplifier,
        AllDebuffAmplifier,
        ConditionedEffect,
        AttackBuffer,
        DefenseBuffer,
        MagicBuffer,
        MindBuffer,
        SpeedBuffer {
  const _RelativePsychologySecrets();

  @override
  String get prettyName => 'Relative Psychology Secrets';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[relativePsychology];

  @override
  SkillRange get ailmentAmplificationRange => SkillRange.frontline;

  @override
  double get silDurationMultiplier => 0.75;

  @override
  double get trrDurationMultiplier => 0.75;

  @override
  DebuffAmplificationRange get amplificationRange =>
      DebuffAmplificationRange.frontline;

  @override
  double get atkDebuffMultiplier => 0.75;

  @override
  double get defDebuffMultiplier => 0.75;

  @override
  double get magDebuffMultiplier => 0.75;

  @override
  double get mndDebuffMultiplier => 0.75;

  @override
  double get spdDebuffMultiplier => 0.75;

  @override
  double get accDebuffMultiplier => 0.75;

  @override
  double get evaDebuffMultiplier => 0.75;

  @override
  List<EffectRequirement> get effectRequirements => const <EffectRequirement>[
    SelfTurnStartRequirement(),
    LogicalOrRequirement(
      <EffectRequirement>[
        FrontlineWithCondition('TRR'),
        FrontlineWithCondition('SIL'),
        FrontlineWithCondition('debuffs'),
      ],
    ),
  ];

  @override
  int get atkBuff => 8;

  @override
  int get defBuff => 8;

  @override
  int get magBuff => 8;

  @override
  int get mndBuff => 8;

  @override
  int get spdBuff => 8;
}

class _RelativePsychologyMastery
    with UniqueSkill, SkillAugmentSkill
    implements
        AttackBuffAugment,
        DefenseBuffAugment,
        MagicBuffAugment,
        MindBuffAugment,
        SpeedBuffAugment,
        PermanentAttackBuffAugment,
        PermanentDefenseBuffAugment,
        PermanentMagicBuffAugment,
        PermanentMindBuffAugment,
        PermanentSpeedBuffAugment {
  const _RelativePsychologyMastery();

  @override
  String get prettyName => 'Relative Psychology Mastery';

  @override
  int get cost => 5;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[relativePsychologySecrets];

  @override
  UniqueSkill get baseSkill => relativePsychologySecrets;

  @override
  int get atkBuff => -8;

  @override
  int get defBuff => -8;

  @override
  int get magBuff => -8;

  @override
  int get mndBuff => -8;

  @override
  int get spdBuff => -8;

  @override
  int get permAtkBuff => 2;

  @override
  double get permAtkBuffCap => 10;

  @override
  int get permDefBuff => 2;

  @override
  double get permDefBuffCap => 10;

  @override
  int get permMagBuff => 2;

  @override
  double get permMagBuffCap => 10;

  @override
  int get permMndBuff => 2;

  @override
  double get permMndBuffCap => 10;

  @override
  int get permSpdBuff => 2;

  @override
  double get permSpdBuffCap => 10;
}

class _RenkoEyes
    with UniqueSkill
    implements ConditionedEffect, AllIncreaser, ConditionalMultiplierEnhancer {
  const _RenkoEyes();

  @override
  String get prettyName => "Renko's Eyes";

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];

  @override
  List<EffectRequirement> get effectRequirements => const <EffectRequirement>[
    FrontlineSelfRequirement(),
    FrontlineCharacterRequirement(Character.renko),
  ];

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

  @override
  double get multiplierMultiply => 1.16;

  @override
  bool checkValidReport(SkillReport report) => report.baseSkill is DamageSpell;
}

class _RenkosPartner
    with UniqueSkill, SkillAugmentSkill, ConditionalDamageEnhancerAugment
    implements AllIncreaseAugment, ConditionalMultiplierEnhancerAugment {
  const _RenkosPartner();

  @override
  String get prettyName => "Renko's Partner";

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[renkosEyes];

  @override
  UniqueSkill get baseSkill => renkosEyes;

  @override
  int get atkIncrease => 5;

  @override
  int get defIncrease => 5;

  @override
  int get magIncrease => 5;

  @override
  int get mndIncrease => 5;

  @override
  int get spdIncrease => 5;

  @override
  int get accIncrease => 5;

  @override
  int get evaIncrease => 5;

  @override
  double get multiplierMultiply => 0.08;
}
