import 'package:thlaby3_save_editor/save/enums/skills/skill.dart';

/// An interface for skills that cause paralysis to be inflicted
abstract interface class ParalysisInflictor {
  /// The ailment duration
  int get parDuration;

  /// The ailment chance
  double get parChance;
}

/// An interface for skills that cause heavy to be inflicted
abstract interface class HeavyInflictor {
  /// The ailment duration
  int get hvyDuration;

  /// The ailment chance
  double get hvyChance;
}

/// An interface for skills that cause terror to be inflicted
abstract interface class TerrorInflictor {
  /// The ailment duration
  int get trrDuration;

  /// The ailment chance
  double get trrChance;
}

/// An interface for skills that cause silence to be inflicted
abstract interface class SilenceInflictor {
  /// The ailment duration
  int get silDuration;

  /// The ailment chance
  double get silChance;
}

/// An interface for skills that cause shock to be inflicted
abstract interface class ShockInflictor {
  /// The ailment chance
  double get shkChance;
}

/// An interface for skills that cause death to be inflicted
abstract interface class DeathInflictor {
  /// The ailment chance
  double get dthChance;
}

/// An interface for skills that completely cleanse poison from the target
abstract interface class PoisonCleanser {}

/// An interface for skills that completely cleanse paralysis from the target
abstract interface class ParalysisCleanser {}

/// An interface for skills that completely cleanse heavy from the target
abstract interface class HeavyCleanser {}

/// An interface for skills that completely cleanse silence from the target
abstract interface class SilenceCleanser {}

/// An interface for skills that completely cleanse terror from the target
abstract interface class TerrorCleanser {}

/// Target range shared by the skill's ailment duration multipliers.
abstract interface class AilmentDurationAmplifier {
  SkillRange get ailmentAmplificationRange;
}

abstract interface class PoisonDurationAmplifier
    implements AilmentDurationAmplifier {
  /// Multiplier for remaining poison duration.
  double get psnDurationMultiplier;
}

abstract interface class ParalysisDurationAmplifier
    implements AilmentDurationAmplifier {
  /// Multiplier for remaining paralysis duration.
  double get parDurationMultiplier;
}

abstract interface class HeavyDurationAmplifier
    implements AilmentDurationAmplifier {
  /// Multiplier for remaining heavy duration.
  double get hvyDurationMultiplier;
}

abstract interface class SilenceDurationAmplifier
    implements AilmentDurationAmplifier {
  /// Multiplier for remaining silence duration.
  double get silDurationMultiplier;
}

abstract interface class TerrorDurationAmplifier
    implements AilmentDurationAmplifier {
  /// Multiplier for remaining terror duration.
  double get trrDurationMultiplier;
}

/// An interface for skills that offer passive enhancements when applying
/// ailments
abstract interface class AilmentMultiplierEnhancer {
  /// How much ailment duration will be multiplied by
  double get durationIncrease;

  /// How much ailment chance will be multiplied by
  double get chanceIncrease;
}
