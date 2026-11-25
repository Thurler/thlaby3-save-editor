import 'package:thlaby3_save_editor/save/enums/element.dart';
import 'package:thlaby3_save_editor/save/enums/skills/requirement.dart';
import 'package:thlaby3_save_editor/save/enums/skills/unique.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell.dart';

const SpellSkill manipulatePuppet = _ManipulatePuppet();

const DamageSpell puppeteeringFollowUp = _PuppeteeringFollowUp();

const DamageSpell artfulSacrifice = _ArtfulSacrifice();

const DamageSpell shanghaiDolls = _ShanghaiDolls();

class _ManipulatePuppet with UniqueSkill implements FollowUpTriggererSpell {
  const _ManipulatePuppet();

  @override
  String get prettyName => 'Puppeteer Sign "Manipulate Puppet"';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];

  @override
  int get mpCost => 12;

  @override
  int get delay => 6600;

  @override
  List<Element> get elements => const <Element>[Element.phy];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.self;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[SelfWithCondition('Puppeteering buff')];

  @override
  SpellSkill get followUpSpell => puppeteeringFollowUp;
}

class _PuppeteeringFollowUp extends BasicAttack implements MagicSpell {
  const _PuppeteeringFollowUp();

  @override
  String get prettyName => 'Follow-Up Danmaku Attack';

  @override
  List<Element> get elements => const <Element>[Element.mys];

  @override
  double get defGuard => 0;

  @override
  double get mndGuard => 50;

  @override
  double get magFactor => 100;

  @override
  int get delay => -1;

  @override
  SpellTargetMode get targetMode => SpellTargetMode.followUp;
}

class _ArtfulSacrifice with UniqueSkill implements MagicSpell {
  const _ArtfulSacrifice();

  @override
  String get prettyName => 'Magic Sign "Artful Sacrifice"';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];

  @override
  int get mpCost => 12;

  @override
  int get delay => 5660;

  @override
  List<Element> get elements => const <Element>[Element.fir];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.singleEnemy;

  @override
  int get accModifier => 0;

  @override
  double get defGuard => 0;

  @override
  double get mndGuard => 50;

  @override
  double get magFactor => 128;

  @override
  double get multiplier => 120;
}

class _ShanghaiDolls with UniqueSkill implements MagicSpell {
  const _ShanghaiDolls();

  @override
  String get prettyName => 'Malediction "Magically Luminous Shanghai Dolls"';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];

  @override
  int get mpCost => 7;

  @override
  int get delay => 7500;

  @override
  List<Element> get elements => const <Element>[Element.mys];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.rowEnemy;

  @override
  int get accModifier => 0;

  @override
  double get defGuard => 0;

  @override
  double get mndGuard => 50;

  @override
  double get magFactor => 100;

  @override
  double get multiplier => 128;
}
