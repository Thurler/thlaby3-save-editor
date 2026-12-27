import 'package:thlaby3_save_editor/save/enums/element.dart';
import 'package:thlaby3_save_editor/save/enums/skills/requirement.dart';
import 'package:thlaby3_save_editor/save/enums/skills/skill.dart';
import 'package:thlaby3_save_editor/save/enums/skills/unique.dart';
import 'package:thlaby3_save_editor/save/enums/spells/alice.dart';
import 'package:thlaby3_save_editor/save/enums/spells/maribel.dart';
import 'package:thlaby3_save_editor/save/enums/spells/meiling.dart';
import 'package:thlaby3_save_editor/save/enums/spells/reimu.dart';
import 'package:thlaby3_save_editor/save/enums/spells/renko.dart';

/// The target mode associated with a spell
enum SpellTargetMode {
  self(targetsEnemy: false),
  counter,
  followUp,
  singleEnemy,
  rowEnemyDiminished,
  rowEnemy,
  allEnemies,
  singleAlly(targetsEnemy: false),
  allAlliesDiminished(targetsEnemy: false),
  allAllies(targetsEnemy: false);

  const SpellTargetMode({this.targetsEnemy = true});

  final bool targetsEnemy;
}

const DirectSpell basicDirectAttack = _BasicDirectAttack();
const MagicSpell basicMagicAttack = _BasicMagicAttack();

/// A mixin to unify spell behavior and properties
mixin SpellSkill on UniqueSkill {
  /// How much MP it costs to cast the spell
  int get mpCost;

  /// The post-use delay associated with the spell
  int get delay;

  /// The elements associated with the spell
  List<Element> get elements;

  /// The target mode used by the spell
  SpellTargetMode get targetMode;

  static const List<SpellSkill> values = <SpellSkill>[
    // Generic spells
    basicDirectAttack,
    basicMagicAttack,
    // Reimu spells
    yinYangOrb,
    barrierTalisman,
    recoveryTalisman,
    persuasionNeedle,
    greatHakureiBarrier,
    hakureiTalisman,
    flashExorcismBarrier,
    dreamSeal,
    // Renko spells
    eagerSupport,
    firstAid,
    warningBeacon,
    signalBeacon,
    swiftBeacon,
    targetBeacon,
    assaultBeacon,
    skillfulTreatment,
    celestialStasis,
    // Maribel spells
    hazyBarrierDefense,
    hazyBarrierAttack,
    noviceBarrier,
    disorderlyBarrier,
    abilityUnbridled,
    overflowingAnomalousPower,
    chaosBarrier,
    hazyMoonBarrier,
    // Meiling spells
    blossomingLightOrb,
    qiCrestBlossomingLightOrb,
    qiCrestStarPulseShot,
    masterfulEarthMovingStarPulseShot,
    mountainBreakingCannon,
    qiCrestMountainBreakingCannon,
    masterfulMountainBreakingCannon,
    restorativeQigong,
    colorfulRain,
    directAttackCounter,
    qigongEnvelopment,
    // Alice spells
    manipulatePuppet,
    artfulSacrifice,
    shanghaiDolls,
    hangedHouraiDolls,
    tripwire,
    littleLegion,
    soldierOfCross,
  ];
}

abstract class BasicAttack with UniqueSkill implements DamageSpell {
  const BasicAttack();

  @override
  int get cost => 0;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];

  @override
  int get mpCost => 0;

  @override
  int get delay => 7000;

  @override
  SpellTargetMode get targetMode => SpellTargetMode.singleEnemy;

  @override
  int get accModifier => 0;

  @override
  double get multiplier => 100;
}

class _BasicDirectAttack extends BasicAttack implements DirectSpell {
  const _BasicDirectAttack();

  @override
  String get prettyName => 'Basic Direct Attack';

  @override
  List<Element> get elements => const <Element>[Element.phy];

  @override
  double get defGuard => 50;

  @override
  double get mndGuard => 0;

  @override
  double get atkFactor => 100;
}

class _BasicMagicAttack extends BasicAttack implements MagicSpell {
  const _BasicMagicAttack();

  @override
  String get prettyName => 'Basic Magic Attack';

  @override
  List<Element> get elements => const <Element>[Element.mys];

  @override
  double get defGuard => 0;

  @override
  double get mndGuard => 50;

  @override
  double get magFactor => 100;
}

/// A mixin for spells that have a cooldown associated with it
mixin CooldownSpell on SpellSkill {
  /// The post-use cooldown associated with the spell
  int get cooldown;
}

/// A mixin for spells that require a set of requirements to be met in order to
/// be cast
mixin ConditionedSpellSkill on SpellSkill {
  /// The requirements that must be met to make the spell selectable
  List<EffectRequirement> get castRequirements;
}

/// A mixin for spells that trigger a follow-up spell when certain conditions
/// are met
mixin FollowUpTriggererSpell on SpellSkill implements ConditionedEffect {
  /// The spell that is triggered as a follow-up to this spell
  SpellSkill get followUpSpell;
}

/// A mixin to unify attributes of spells that cause damage
mixin DamageSpell on SpellSkill {
  /// The accuracy modifier to be applied on evasion check
  int get accModifier;

  /// The damage multiplier to use on damage calculation
  double get multiplier;

  /// The defense guard factor to use on damage calculation
  double get defGuard;

  /// The mind guard factor to use on damage calculation
  double get mndGuard;
}

/// A mixin to unify attributes of spells that cause direct damage
mixin DirectSpell on DamageSpell {
  /// The attack factor to use on damage calculation
  double get atkFactor;
}

/// A mixin to unify attributes of spells that cause magical damage
mixin MagicSpell on DamageSpell {
  /// The magic factor to use on damage calculation
  double get magFactor;
}

/// A mixin to unify attributes of spells that cause fixed hp percent damage
mixin HpPercentDamageSpell on SpellSkill {
  /// What percentage of current HP is dealt as damage
  double get hpPercentDamage;
}

/// A mixin to unify attributes of spells that use other stats as attack factors
mixin OtherFactorSpell on DamageSpell {
  /// The defense factor to use on damage calculation
  double get defFactor;

  /// The mind factor to use on damage calculation
  double get mndFactor;

  /// The speed factor to use on damage calculation
  double get spdFactor;
}

/// A mixin to unify attributes of spells that drain HP based on damage dealt
mixin HpDrainSpell on DamageSpell {
  /// The percentage of damage dealt that becomes HP heal
  double get hpDrainPercent;
}

/// A mixin for skills that amplify existing damage dealt buffs
mixin DamageDealtAmplifier on DamageSpell {
  /// How much to amplify the damage dealt buff by
  double get dmgDealtAmplification;
}
