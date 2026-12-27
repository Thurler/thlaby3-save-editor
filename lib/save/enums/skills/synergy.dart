import 'dart:math';

import 'package:thlaby3_save_editor/save/enums/skills/skill_augment.dart';
import 'package:thlaby3_save_editor/save/enums/skills/stack_count.dart';
import 'package:thlaby3_save_editor/save/enums/skills/unique.dart';

const BaseSynergySkill bondsScarletDevilMansion = _BondsScarletDevilMansion();
const SyngerySkillAugment bondsScarletDevilMansion2 =
    _BondsScarletDevilMansion2();
const SyngerySkillAugmentChain bondsScarletDevilMansion3 =
    _BondsScarletDevilMansion3();

const BaseSynergySkill yakumoHousehold = _YakumoHousehold();
const SyngerySkillAugment yakumoHousehold2 =
    _YakumoHousehold2();
const SyngerySkillAugmentChain yakumoHousehold3 =
    _YakumoHousehold3();

/// An enumeration of the synergy types
enum SyngergyClass {
  scarletDevilMansion(5, 6, <int>[3, 6]),
  yakumoHousehold(3, 8, <int>[4, 8]);

  /// How many characters have access to this syngery class
  final int numberOfCharacters;

  /// How much stats are increased by, per other character with the synergy
  final int baseIncrease;

  /// How much each augment of the base skill increases the increase by
  final List<int> levelIncreases;

  const SyngergyClass(
    this.numberOfCharacters,
    this.baseIncrease,
    this.levelIncreases,
  );
}

/// The class that applies the syngery skill data to a [UniqueSkill], being the
/// base for future augments
abstract class BaseSynergySkill
    with
        UniqueSkill,
        StackBasedEffect,
        StackBasedSkill,
        AttackIncreasePerStackEffect,
        DefenseIncreasePerStackEffect,
        MagicIncreasePerStackEffect,
        MindIncreasePerStackEffect,
        SpeedIncreasePerStackEffect,
        AccuracyIncreasePerStackEffect,
        EvasionIncreasePerStackEffect {
  static const List<BaseSynergySkill> values = <BaseSynergySkill>[
    bondsScarletDevilMansion,
    yakumoHousehold,
  ];

  /// The type of syngery this skill represents
  final SyngergyClass synergyClass;

  const BaseSynergySkill(this.synergyClass);

  @override
  int get atkIncrease => synergyClass.baseIncrease;

  @override
  int get defIncrease => synergyClass.baseIncrease;

  @override
  int get magIncrease => synergyClass.baseIncrease;

  @override
  int get mndIncrease => synergyClass.baseIncrease;

  @override
  int get spdIncrease => synergyClass.baseIncrease;

  @override
  int get accIncrease => synergyClass.baseIncrease;

  @override
  int get evaIncrease => synergyClass.baseIncrease;

  @override
  StackType get stackType => StackType.synergyCount;

  @override
  int? get stackCountCap => min(3, synergyClass.numberOfCharacters - 1);

  @override
  int get stackCountRequirement => 0;
}

abstract class SyngerySkillAugment
    with
        UniqueSkill,
        SkillAugmentSkill,
        StackBasedEffect,
        StackBasedAugment,
        AttackIncreasePerStackEffect,
        DefenseIncreasePerStackEffect,
        MagicIncreasePerStackEffect,
        MindIncreasePerStackEffect,
        SpeedIncreasePerStackEffect,
        AccuracyIncreasePerStackEffect,
        EvasionIncreasePerStackEffect {
  static const List<SyngerySkillAugment> values = <SyngerySkillAugment>[
    bondsScarletDevilMansion2,
    yakumoHousehold2,
  ];

  @override
  final BaseSynergySkill baseSkill;

  const SyngerySkillAugment(this.baseSkill);

  @override
  String get prettyName => '${baseSkill.prettyName}+';

  @override
  List<UniqueSkill> get requirements => <UniqueSkill>[baseSkill];

  @override
  StackType get stackType => baseSkill.stackType;

  @override
  int? get stackCountCap => baseSkill.stackCountCap;

  @override
  int get stackCountRequirement => baseSkill.stackCountRequirement;

  @override
  int get atkIncrease => baseSkill.synergyClass.levelIncreases.first;

  @override
  int get defIncrease => baseSkill.synergyClass.levelIncreases.first;

  @override
  int get magIncrease => baseSkill.synergyClass.levelIncreases.first;

  @override
  int get mndIncrease => baseSkill.synergyClass.levelIncreases.first;

  @override
  int get spdIncrease => baseSkill.synergyClass.levelIncreases.first;

  @override
  int get accIncrease => baseSkill.synergyClass.levelIncreases.first;

  @override
  int get evaIncrease => baseSkill.synergyClass.levelIncreases.first;
}

abstract class SyngerySkillAugmentChain
    with
        UniqueSkill,
        SkillAugmentSkill,
        StackBasedEffect,
        StackBasedAugment,
        AttackIncreasePerStackEffect,
        DefenseIncreasePerStackEffect,
        MagicIncreasePerStackEffect,
        MindIncreasePerStackEffect,
        SpeedIncreasePerStackEffect,
        AccuracyIncreasePerStackEffect,
        EvasionIncreasePerStackEffect
    implements SkillAugmentChainSkill {
  static const List<SyngerySkillAugmentChain> values =
      <SyngerySkillAugmentChain>[
    bondsScarletDevilMansion3,
    yakumoHousehold3,
  ];

  @override
  final SyngerySkillAugment baseAugment;

  const SyngerySkillAugmentChain(this.baseAugment);

  @override
  BaseSynergySkill get baseSkill => baseAugment.baseSkill;

  @override
  String get prettyName => '${baseSkill.prettyName}++';

  @override
  List<UniqueSkill> get requirements => <UniqueSkill>[baseAugment];

  @override
  StackType get stackType => baseSkill.stackType;

  @override
  int? get stackCountCap => baseSkill.stackCountCap;

  @override
  int get stackCountRequirement => baseSkill.stackCountRequirement;

  @override
  int get atkIncrease => baseSkill.synergyClass.levelIncreases.last;

  @override
  int get defIncrease => baseSkill.synergyClass.levelIncreases.last;

  @override
  int get magIncrease => baseSkill.synergyClass.levelIncreases.last;

  @override
  int get mndIncrease => baseSkill.synergyClass.levelIncreases.last;

  @override
  int get spdIncrease => baseSkill.synergyClass.levelIncreases.last;

  @override
  int get accIncrease => baseSkill.synergyClass.levelIncreases.last;

  @override
  int get evaIncrease => baseSkill.synergyClass.levelIncreases.last;
}

class _BondsScarletDevilMansion extends BaseSynergySkill {
  @override
  const _BondsScarletDevilMansion() :
    super(SyngergyClass.scarletDevilMansion);

  @override
  String get prettyName => 'Bonds of the Scarlet Devil Mansion';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];
}

class _BondsScarletDevilMansion2 extends SyngerySkillAugment {
  const _BondsScarletDevilMansion2() : super(bondsScarletDevilMansion);

  @override
  int get cost => 2;
}

class _BondsScarletDevilMansion3 extends SyngerySkillAugmentChain {
  const _BondsScarletDevilMansion3() : super(bondsScarletDevilMansion2);

  @override
  int get cost => 2;
}

class _YakumoHousehold extends BaseSynergySkill {
  const _YakumoHousehold() : super(SyngergyClass.yakumoHousehold);

  @override
  String get prettyName => 'Yakumo Household';

  @override
  int get cost => 3;

  @override
  List<UniqueSkill> get requirements => const <UniqueSkill>[];
}

class _YakumoHousehold2 extends SyngerySkillAugment {
  const _YakumoHousehold2() : super(yakumoHousehold);

  @override
  int get cost => 2;
}

class _YakumoHousehold3 extends SyngerySkillAugmentChain {
  const _YakumoHousehold3() : super(yakumoHousehold2);

  @override
  int get cost => 2;
}
