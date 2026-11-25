import 'package:thlaby3_save_editor/save/enums/skills/unique.dart';

enum EnemyRace {
  youkai,
  inorganic,
  other;
}

/// An interface for skills that offer passive protection against elements
abstract interface class RaceSlayer {
  /// The races that will take extra damage
  List<EnemyRace> get races;

  /// How much damage will be increased by
  double get slayBonus;
}

/// A mixin that merges [RaceSlayer] functionality to a [UniqueSkill]
mixin RaceSlayerSkill on UniqueSkill implements RaceSlayer {}

/// A mixin for skills that augment an [RaceSlayer] skill with a reaction effect
mixin RaceSlayReactioner on UniqueSkill {
  /// The skill that must proc in order to activate the reaction effect
  RaceSlayerSkill get baseSkill;
}
