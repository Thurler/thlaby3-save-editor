import 'package:thlaby3_save_editor/save/enums/element.dart';
import 'package:thlaby3_save_editor/save/enums/skills/ailment.dart';
import 'package:thlaby3_save_editor/save/enums/skills/buff.dart';
import 'package:thlaby3_save_editor/save/enums/skills/debuff.dart';
import 'package:thlaby3_save_editor/save/enums/skills/requirement.dart';
import 'package:thlaby3_save_editor/save/enums/skills/skill.dart';
import 'package:thlaby3_save_editor/save/enums/skills/skill_augment.dart';
import 'package:thlaby3_save_editor/save/enums/skills/stat.dart';
import 'package:thlaby3_save_editor/save/enums/skills/turn_count.dart';
import 'package:thlaby3_save_editor/save/enums/skills/unique.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell_augment.dart';

const SpellSkill hazyBarrierDefense = _HazyBarrierDefense();

const DamageSpell hazyBarrierAttack = _HazyBarrierAttack();
const SpellAugmentSkill hazyBarrierAttackLucidification =
    _HazyBarrierAttackLucidification();

const SpellSkill noviceBarrier = _NoviceHandmadeBarrier();

const DamageSpell disorderlyBarrier = _DisorderlyDuplexBarrier();

const UniqueSkill relativePsychology = _RelativePsychologyKnowledge();

const UniqueSkill boundaryManipulation = _BoundaryManipulation();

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

class _DisorderlyDuplexBarrier
    with UniqueSkill
    implements MagicSpell, CooldownSpell, ShockInflictor {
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
