import 'package:thlaby3_save_editor/save/enums/character.dart';
import 'package:thlaby3_save_editor/save/enums/element.dart';
import 'package:thlaby3_save_editor/save/enums/skills/ailment.dart';
import 'package:thlaby3_save_editor/save/enums/skills/buff.dart';
import 'package:thlaby3_save_editor/save/enums/skills/conditional_damage.dart';
import 'package:thlaby3_save_editor/save/enums/skills/debuff.dart';
import 'package:thlaby3_save_editor/save/enums/skills/race.dart';
import 'package:thlaby3_save_editor/save/enums/skills/requirement.dart';
import 'package:thlaby3_save_editor/save/enums/skills/skill.dart';
import 'package:thlaby3_save_editor/save/enums/skills/skill_augment.dart';
import 'package:thlaby3_save_editor/save/enums/skills/stack_count.dart';
import 'package:thlaby3_save_editor/save/enums/skills/stat.dart';
import 'package:thlaby3_save_editor/save/enums/skills/unique.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell_augment.dart';
import 'package:thlaby3_save_editor/spell_analyze.dart';

const SpellSkill manipulatePuppet = _ManipulatePuppet();
const SpellAugmentSkill manipulatePuppet2 = _ManipulatePuppet2();

const DamageSpell puppeteeringFollowUp = _PuppeteeringFollowUp();

const DamageSpell artfulSacrifice = _ArtfulSacrifice();
const SpellAugmentSkill artfulSacrificeAcc = _ArtfulSacrificeAcc();
const SpellAugmentSkill artfulSacrificeGunpowder = _ArtfulSacrificeGunpowder();

const DamageSpell shanghaiDolls = _ShanghaiDolls();
const SpellAugmentSkill shanghaiDollsHvy = _ShanghaiDollsHvy();

const DamageSpell hangedHouraiDolls = _HangedHouraiDolls();

const DamageSpell tripwire = _Tripwire();
const SpellAugmentSkill tripwireWireArt = _TripwireWireArt();
const SpellAugmentSkill tripwire2 = _Tripwire2();
const SpellAugmentSkill tripwireAilmentBoost = _TripwireAilmentBoost();

const DamageSpell littleLegion = _LittleLegion();

const SpellSkill soldierOfCross = _SoldierOfCross();

const RaceSlayerSkill inorganicExpert = _InorganicExpert();
const SkillAugmentSkill inorganicExpert2 = _InorganicExpert2();
const RaceSlayReactioner inorganicExpertDamageTaken =
    _InorganicExpertDamageTaken();

const UniqueSkill mercilessPursuit = _MercilessPursuit();
const SkillAugmentSkill mercilessPursuit2 = _MercilessPursuit2();

const UniqueSkill dollGuard = _DollGuard();

const UniqueSkill mAliceCannonAlice = _MAliceCannonAlice();

const UniqueSkill dollCrusader = _DollCrusader();

abstract class _AliceSpell
    with UniqueSkill
    implements SpellSkill, NaturallyAugmentedSkill {
  const _AliceSpell();

  @override
  List<NaturalAugment> get naturalAugments =>
      <NaturalAugment>[_EfficientPuppeteering(this)];
}

abstract class _DollSpell extends _AliceSpell {
  const _DollSpell();

  @override
  List<NaturalAugment> get naturalAugments =>
      <NaturalAugment>[...super.naturalAugments, _SuicideSquadCharge(this)];
}

abstract class _SuicideSpell extends _AliceSpell implements DamageSpell {
  const _SuicideSpell();

  @override
  List<NaturalAugment> get naturalAugments => <NaturalAugment>[
    ...super.naturalAugments,
    _SuicideSquadConsume(this),
    _SuicideSquadBoost(this),
  ];
}

class _ManipulatePuppet extends _AliceSpell implements FollowUpTriggererSpell {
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

class _ManipulatePuppet2
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, PowAugment {
  const _ManipulatePuppet2();

  @override
  String get prettyName => 'Manipulate Puppet: POW ↑';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[manipulatePuppet];

  @override
  DamageSpell get baseSkill => puppeteeringFollowUp;

  @override
  double get pow => 20;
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

class _ArtfulSacrifice extends _SuicideSpell implements MagicSpell {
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

class _ArtfulSacrificeAcc
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, AccuracyAugment {
  const _ArtfulSacrificeAcc();

  @override
  String get prettyName => 'Artful Sacrifice: ACC Modifier ↑';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[artfulSacrifice];

  @override
  DamageSpell get baseSkill => artfulSacrifice;

  @override
  int get accModifier => 16;
}

class _ArtfulSacrificeGunpowder
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, GuardAugment {
  const _ArtfulSacrificeGunpowder();

  @override
  String get prettyName => 'Artful Sacrifice: Gunpowder-Lobbing Witch';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[artfulSacrifice];

  @override
  DamageSpell get baseSkill => artfulSacrifice;

  @override
  double get defGuard => 50;

  @override
  double get mndGuard => -50;
}

class _ShanghaiDolls extends _DollSpell implements MagicSpell {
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

class _ShanghaiDollsHvy
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, HeavyAugment {
  const _ShanghaiDollsHvy();

  @override
  String get prettyName => 'Magically Luminous Shanghai Dolls: HVY Affix';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[shanghaiDolls];

  @override
  DamageSpell get baseSkill => shanghaiDolls;

  @override
  double get hvyChance => 50;

  @override
  int get hvyDuration => 20000;
}

class _HangedHouraiDolls extends _DollSpell implements MagicSpell {
  const _HangedHouraiDolls();

  @override
  String get prettyName => 'Malediction "Hanged Hourai Dolls"';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[shanghaiDolls];

  @override
  int get mpCost => 14;

  @override
  int get delay => 6000;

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
  double get magFactor => 112;

  @override
  double get multiplier => 158;
}

class _Tripwire extends _DollSpell
    implements MagicSpell, ParalysisInflictor, HeavyInflictor, SpeedDebuffer {
  const _Tripwire();

  @override
  String get prettyName => 'Focus Power "Tripwire"';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];

  @override
  int get mpCost => 17;

  @override
  int get delay => 7000;

  @override
  List<Element> get elements => const <Element>[Element.phy];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.allEnemies;

  @override
  int get accModifier => 0;

  @override
  double get defGuard => 0;

  @override
  double get mndGuard => 50;

  @override
  double get magFactor => 80;

  @override
  double get multiplier => 240;

  @override
  double get parChance => 30;

  @override
  int get parDuration => 16000;

  @override
  double get hvyChance => 60;

  @override
  int get hvyDuration => 16000;

  @override
  int get spdDebuff => 9;

  @override
  double get spdDebuffChance => 90;
}

class _TripwireWireArt
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, PowMultiplyAugment, ConditionedEffect {
  const _TripwireWireArt();

  @override
  String get prettyName => 'Tripwire: Wire Art';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[tripwire];

  @override
  DamageSpell get baseSkill => tripwire;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[TargetWithCondition('PAR, HVY, or SPD debuff')];

  @override
  double get pow => 1.2;
}

class _Tripwire2
    with UniqueSkill, SkillAugmentSkill
    implements SpellAugmentSkill, MultiplierAugment {
  const _Tripwire2();

  @override
  String get prettyName => 'Tripwire: Damage Multiplier ↑';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[tripwire];

  @override
  DamageSpell get baseSkill => tripwire;

  @override
  double get multiplier => 20;
}

class _TripwireAilmentBoost
    with UniqueSkill, SkillAugmentSkill
    implements
        SpellAugmentSkill,
        ParalysisAugment,
        HeavyAugment,
        ParalysisMultiplierAugment,
        HeavyMultiplierAugment {
  const _TripwireAilmentBoost();

  @override
  String get prettyName => 'Tripwire: Ailment Boost';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[tripwire2];

  @override
  DamageSpell get baseSkill => tripwire;

  @override
  double get hvyChance => 6;

  @override
  int get hvyDuration => 0;

  @override
  double get parChance => 6;

  @override
  int get parDuration => 0;

  @override
  double get hvyChanceMult => 1;

  @override
  double get hvyDurationMult => 1.2;

  @override
  double get parChanceMult => 1;

  @override
  double get parDurationMult => 1.2;
}

class _LittleLegion extends _AliceSpell implements MagicSpell {
  const _LittleLegion();

  @override
  String get prettyName => 'War Sign "Little Legion"';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[tripwire2];

  @override
  int get mpCost => 18;

  @override
  int get delay => 4000;

  @override
  List<Element> get elements => const <Element>[Element.phy];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.allEnemies;

  @override
  int get accModifier => 0;

  @override
  double get defGuard => 50;

  @override
  double get mndGuard => 0;

  @override
  double get magFactor => 120;

  @override
  double get multiplier => 166;
}

class _SoldierOfCross extends _AliceSpell
    implements SpellSkill, DamageReceivedBuffer {
  const _SoldierOfCross();

  @override
  String get prettyName => 'Sword Sign "Soldier of Cross"';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[inorganicExpert2];

  @override
  int get mpCost => 7;

  @override
  int get delay => 8000;

  @override
  List<Element> get elements => const <Element>[Element.phy];

  @override
  SpellTargetMode get targetMode => SpellTargetMode.singleAlly;

  @override
  double get dmgReceivedBuff => 20;

  @override
  int get dmgReceivedBuffDuration => 1;
}

class _InorganicExpert
    with UniqueSkill
    implements RaceSlayerSkill, ConditionedEffect {
  const _InorganicExpert();

  @override
  String get prettyName => 'Inorganic Expert';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[FrontlineSelfRequirement()];

  @override
  List<EnemyRace> get races => const <EnemyRace>[EnemyRace.inorganic];

  @override
  double get slayBonus => 12;
}

class _InorganicExpert2
    with UniqueSkill, SkillAugmentSkill
    implements RaceSlayAugment {
  const _InorganicExpert2();

  @override
  String get prettyName => 'Inorganic Expert+';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[inorganicExpert];

  @override
  RaceSlayerSkill get baseSkill => inorganicExpert;

  @override
  List<EnemyRace> get races => baseSkill.races;

  @override
  double get slayBonus => 8;
}

class _InorganicExpertDamageTaken
    with UniqueSkill
    implements RaceSlayReactioner, DamageReceivedBuffer {
  const _InorganicExpertDamageTaken();

  @override
  String get prettyName => 'Inorganic Expert: Damage Taken ↓ Augment';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[inorganicExpert2];

  @override
  RaceSlayerSkill get baseSkill => inorganicExpert;

  @override
  double get dmgReceivedBuff => 10;

  @override
  int get dmgReceivedBuffDuration => 1;
}

class _MercilessPursuit
    with UniqueSkill
    implements ConditionedEffect, ConditionalMultiplierEnhancer {
  const _MercilessPursuit();

  @override
  String get prettyName => 'Merciless Pursuit';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[manipulatePuppet];

  @override
  bool checkValidReport(SkillReport report) => report.baseSkill is DamageSpell;

  @override
  double get multiplierMultiply => 1.16;

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[TargetWithCondition('status ailment')];
}

class _MercilessPursuit2
    with UniqueSkill, SkillAugmentSkill, ConditionalDamageEnhancerAugment
    implements ConditionalMultiplierEnhancerAugment {
  const _MercilessPursuit2();

  @override
  String get prettyName => 'Merciless Pursuit+';

  @override
  int get cost => 2;

  @override
  List<UniqueSkill> get requirements =>
      const <UniqueSkill>[mercilessPursuit, tripwireWireArt];

  @override
  UniqueSkill get baseSkill => mercilessPursuit;

  @override
  double get multiplierMultiply => 0.08;
}

class _DollGuard with UniqueSkill implements EvasionIncreaser, FlatIncreaser {
  const _DollGuard();

  @override
  String get prettyName => 'Doll Guard';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];

  @override
  int get evaIncrease => 24;
}

class _MAliceCannonAlice
    with UniqueSkill
    implements MagicIncreaser, ConditionedEffect {
  const _MAliceCannonAlice();

  @override
  String get prettyName => 'Malice Cannon (Alice)';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];

  @override
  List<EffectRequirement> get effectRequirements =>
      const <EffectRequirement>[BacklineCharacterRequirement(Character.marisa)];

  @override
  int get magIncrease => 10;
}

class _EfficientPuppeteering implements NaturalAugment, DelayAugment {
  @override
  final SpellSkill baseSkill;

  const _EfficientPuppeteering(this.baseSkill);

  @override
  List<EffectRequirement> get effectRequirements => const <EffectRequirement>[
    LearnedSkillRequirement(PassiveSkill.efficientPuppeteering),
  ];

  @override
  String get description => PassiveSkill.efficientPuppeteering.prettyName;

  @override
  int get delay => 500;
}

class _SuicideSquadCharge implements NaturalAugment, StackCountIncreaseAugment {
  @override
  final SpellSkill baseSkill;

  const _SuicideSquadCharge(this.baseSkill);

  @override
  List<EffectRequirement> get effectRequirements => const <EffectRequirement>[
    LearnedSkillRequirement(PassiveSkill.suicideSquad),
  ];

  @override
  String get description => PassiveSkill.suicideSquad.prettyName;

  @override
  int get stackCountIncrease => 1;

  @override
  StackType get stackType => StackType.suicideSquad;
}

class _SuicideSquadConsume
    implements NaturalAugment, StackCountIncreaseAugment {
  @override
  final DamageSpell baseSkill;

  const _SuicideSquadConsume(this.baseSkill);

  @override
  List<EffectRequirement> get effectRequirements => const <EffectRequirement>[
    LearnedSkillRequirement(PassiveSkill.suicideSquad),
  ];

  @override
  String get description => PassiveSkill.suicideSquad.prettyName;

  @override
  int get stackCountIncrease => -10;

  @override
  StackType get stackType => StackType.suicideSquad;
}

class _SuicideSquadBoost
    with StackBasedEffect, StackBasedAugment, PowMultiplyPerStackAugment
    implements NaturalAugment {
  @override
  final DamageSpell baseSkill;

  const _SuicideSquadBoost(this.baseSkill);

  @override
  List<EffectRequirement> get effectRequirements => const <EffectRequirement>[
    LearnedSkillRequirement(PassiveSkill.suicideSquad),
  ];

  @override
  String get description => PassiveSkill.suicideSquad.prettyName;

  @override
  StackType get stackType => StackType.suicideSquad;

  @override
  double get pow => 0.08;

  @override
  int? get stackCountCap => stackType.inherentCap;

  @override
  int get stackCountRequirement => 0;
}

class _DollCrusader
    with
        UniqueSkill,
        StackBasedEffect,
        StackBasedSkill,
        DefenseIncreasePerStackEffect {
  const _DollCrusader();

  @override
  String get prettyName => 'Doll Crusader';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[dollGuard];

  @override
  StackType get stackType => StackType.suicideSquad;

  @override
  int? get stackCountCap => stackType.inherentCap;

  @override
  int get stackCountRequirement => 0;

  @override
  int get defIncrease => 3;
}
