import 'package:thlaby3_save_editor/save/enums/element.dart';
import 'package:thlaby3_save_editor/save/enums/skills/buff.dart';
import 'package:thlaby3_save_editor/save/enums/skills/stat.dart';
import 'package:thlaby3_save_editor/save/enums/skills/unique.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell.dart';

const SpellSkill hazyBarrierDefense = _HazyBarrierDefense();

const DamageSpell hazyBarrierAttack = _HazyBarrierAttack();

const UniqueSkill relativePsychology = _RelativePsychologyKnowledge();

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
