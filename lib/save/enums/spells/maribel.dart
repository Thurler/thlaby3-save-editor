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

const DamageSpell disorderlyBarrier = _DisorderlyDuplexBarrier();
const SpellAugmentSkill disorderlyBarrierThirdLayer =
    _DisorderlyDuplexBarrierLayer3();
const NaturalAugment disorderlyBarrierThirdLayerCooldown =
    _DisorderlyDuplexBarrierLayer3Cooldown();

const SpellSkill overflowingAnomalousPower = _OverflowingAnomalousPower();

const DamageSpell abilityUnbridled = _AbilityUnbridled();
const SpellAugmentSkill abilityUnbridledGuardPierce =
    _AbilityUnbridledGuardPierce();

const UniqueSkill relativePsychology = _RelativePsychologyKnowledge();

const UniqueSkill boundaryManipulation = _BoundaryManipulation();

const UniqueSkill boundaryAnchoring = _BoundaryAnchoring();

const UniqueSkill abilitySeeBarriers = _AbilitySeeBarriers();

const UniqueSkill relativePsychologySecrets = _RelativePsychologySecrets();

const UniqueSkill renkosEyes = _RenkoEyes();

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

class _HazyBarrierAttack with UniqueSkill implements MagicSpell {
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

class _NoviceHandmadeBarrier
    with UniqueSkill
    implements DamageDealtBuffer, ConditionedSpellSkill, TurnCountResetSkill {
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
  List<Element> get elements => const <Element>[Element.drk];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.allAllies;

  @override
  List<EffectRequirement> get castRequirements => const <EffectRequirement>[
    TurnMultipleRequirement(2),
  ];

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
        StackBasedAugment,
        TurnCountBasedAugment,
        PercentHealPerTurnAugment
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
      ((recoveryCap - baseHealPercent) ~/ healPercent) + stackCountRequirement;

  @override
  int get stackCountRequirement => 2;
}

class _NoviceHandmadeBarrier3
    with
        UniqueSkill,
        SkillAugmentSkill,
        StackBasedAugment,
        TurnCountBasedAugment,
        DamageDealtBuffPerTurnAugment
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
}

class _DisorderlyDuplexBarrier
    with UniqueSkill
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
  List<NaturalAugment> get naturalAugments =>
      const <NaturalAugment>[disorderlyBarrierThirdLayerCooldown];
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

class _OverflowingAnomalousPower
    with UniqueSkill
    implements
        SpellSkill,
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

class _AbilityUnbridled
    with UniqueSkill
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
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[SelfTurnStartRequirement()];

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
  double get multiplierMultiply => 1.1;

  @override
  bool checkValidReport(SkillReport report) => report.baseSkill is DamageSpell;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[AttackerWithBuffsRequirement()];

  @override
  double get dmgReducedPercent => 10;
}

class _RelativePsychologySecrets
    with UniqueSkill
    implements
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
