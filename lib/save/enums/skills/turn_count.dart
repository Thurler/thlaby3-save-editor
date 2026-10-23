import 'dart:math';

import 'package:thlaby3_save_editor/save/enums/skills/skill_augment.dart';
import 'package:thlaby3_save_editor/save/enums/skills/unique.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell_augment.dart';

/// An interface that signals that a skill's effect includes resetting the
/// character's turn count to zero
abstract interface class TurnCountReset {}

/// An interface that signals that an augment's effect is somehow conditioned on
/// the character's turn count
mixin TurnCountBasedAugment implements SkillAugment {
  /// Cap the effects of the turn count to the specified amount if the turn
  /// counter exceeds it. If null, no cap is applied
  int? get turnCountCap;

  /// Limit the effects of augment until the turn count exceeds this value
  int get turnCountRequirement;

  /// Returns the provided turn count, capped to the cap, if not null
  int _capTurns(int turns) =>
      turnCountCap == null ? turns : min(turnCountCap!, turns);

  /// Applies the cap and requirement to manipulate the given turn count for the
  /// final effect calculation
  int _effectTurns(int turns) =>
      max(0, _capTurns(turns) - turnCountRequirement);
}

/// A mixin that implements [TurnCountReset] logic into [UniqueSkill]
mixin TurnCountResetSkill on UniqueSkill implements TurnCountReset {}

/// A mixin that implements [TurnCountReset] logic into [SkillAugment]
mixin TurnCountResetAugment on SkillAugment implements TurnCountReset {}

/// A mixin that combines [TurnCountBasedAugment] with
/// [MultiplierMultiplyAugment] to amplify the effect based on turn count
mixin MultiplierMultiplyPerTurnAugment on TurnCountBasedAugment
    implements MultiplierMultiplyAugment {
  /// The final multiplier after [turns] have passed
  double multiplierForTurns(int turns) =>
      1 + (multiplier * _effectTurns(turns));
}

/// A mixin that combines [TurnCountBasedAugment] with [AttackBuffAugment] to
/// amplify the attack buff
mixin AttackBuffPerTurnAugment on TurnCountBasedAugment
    implements AttackBuffAugment {
  /// The final buff after [turns] have passed
  int atkBuffForTurns(int turns) => atkBuff * _effectTurns(turns);
}

/// A mixin that combines [TurnCountBasedAugment] with [DefenseBuffAugment] to
/// amplify the defense buff
mixin DefenseBuffPerTurnAugment on TurnCountBasedAugment
    implements DefenseBuffAugment {
  /// The final buff after [turns] have passed
  int defBuffForTurns(int turns) => defBuff * _effectTurns(turns);
}

/// A mixin that combines [TurnCountBasedAugment] with [MagicBuffAugment] to
/// amplify the magic buff
mixin MagicBuffPerTurnAugment on TurnCountBasedAugment
    implements MagicBuffAugment {
  /// The final buff after [turns] have passed
  int magBuffForTurns(int turns) => magBuff * _effectTurns(turns);
}

/// A mixin that combines [TurnCountBasedAugment] with [MindBuffAugment] to
/// amplify the defense buff
mixin MindBuffPerTurnAugment on TurnCountBasedAugment
    implements MindBuffAugment {
  /// The final buff after [turns] have passed
  int mndBuffForTurns(int turns) => mndBuff * _effectTurns(turns);
}

/// A mixin that combines [TurnCountBasedAugment] with [SpeedBuffAugment] to
/// amplify the speed buff
mixin SpeedBuffPerTurnAugment on TurnCountBasedAugment
    implements SpeedBuffAugment {
  /// The final buff after [turns] have passed
  int spdBuffForTurns(int turns) => spdBuff * _effectTurns(turns);
}

/// A mixin that combines [TurnCountBasedAugment] with [ParalysisAugment] to
/// amplify the paralysis ailment
mixin ParalysisPerTurnAugment on TurnCountBasedAugment
    implements ParalysisAugment {
  /// The final duration after [turns] have passed
  int parDurationForTurns(int turns) => parDuration * _effectTurns(turns);

  /// The final chance after [turns] have passed
  double parChanceForTurns(int turns) => parChance * _effectTurns(turns);
}

/// A mixin that combines [TurnCountBasedAugment] with [SilenceAugment] to
/// amplify the silence ailment
mixin SilencePerTurnAugment on TurnCountBasedAugment implements SilenceAugment {
  /// The final duration after [turns] have passed
  int silDurationForTurns(int turns) => silDuration * _effectTurns(turns);

  /// The final chance after [turns] have passed
  double silChanceForTurns(int turns) => silChance * _effectTurns(turns);
}

/// A mixin that combines [TurnCountBasedAugment] with [ShockAugment] to
/// amplify the shock ailment
mixin ShockPerTurnAugment on TurnCountBasedAugment implements ShockAugment {
  /// The final chance after [turns] have passed
  double shkChanceForTurns(int turns) => shkChance * _effectTurns(turns);
}

/// A mixin that combines [TurnCountBasedAugment] with
/// [ParalysisMultiplierAugment] to amplify the paralysis ailment
mixin ParalysisMultiplierPerTurnAugment on TurnCountBasedAugment
    implements ParalysisMultiplierAugment {
  /// The final duration multiplier after [turns] have passed
  double parDurationMultForTurns(int turns) =>
      1 + (parDurationMult * _effectTurns(turns));

  /// The final chance multiplier after [turns] have passed
  double parChanceMultForTurns(int turns) =>
      1 + (parChanceMult * _effectTurns(turns));
}

/// A mixin that combines [TurnCountBasedAugment] with
/// [SilenceMultiplierAugment] to amplify the Silence ailment
mixin SilenceMultiplierPerTurnAugment on TurnCountBasedAugment
    implements SilenceMultiplierAugment {
  /// The final duration multiplier after [turns] have passed
  double silDurationMultForTurns(int turns) =>
      1 + (silDurationMult * _effectTurns(turns));

  /// The final chance multiplier after [turns] have passed
  double silChanceMultForTurns(int turns) =>
      1 + (silChanceMult * _effectTurns(turns));
}

/// A mixin that combines [TurnCountBasedAugment] with [PercentHealAugment] to
/// amplify the percent heal augment
mixin PercentHealPerTurnAugment on TurnCountBasedAugment
    implements PercentHealAugment {
  /// The base healPercent to add, regardless of how many turns have passed
  double get baseHealPercent;

  /// The final percent heal increase after [turns] have passed
  double healPercentForTurns(int turns) =>
      baseHealPercent + (healPercent * _effectTurns(turns));
}

/// A mixin that combines [TurnCountBasedAugment] with []
mixin DamageDealtBuffPerTurnAugment on TurnCountBasedAugment
    implements DamageDealtBuffAugment {
  /// The final damage dealt buff intensity increase after [turns] have passed
  double dmgDealtBuffForTurns(int turns) => dmgDealtBuff * _effectTurns(turns);

  /// The final damage dealt buff duration increase after [turns] have passed
  int dmgDealtBuffDurationForTurns(int turns) =>
      dmgDealtBuffDuration * _effectTurns(turns);
}
