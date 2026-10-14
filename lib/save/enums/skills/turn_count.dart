import 'dart:math';

import 'package:thlaby3_save_editor/save/enums/skills/skill_augment.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell_augment.dart';

/// An interface that signals that an augment's effect is somehow conditioned on
/// the character's turn count
abstract interface class TurnCountBasedAugment implements SkillAugment {
  /// Cap the effects of the turn count to the specified amount of the turn
  /// counter exceeds it. If null, no cap is applied
  int? get turnCountCap;

  /// Limit the effects of augment until the turn count exceeds this value
  int get turnCountRequirement;
}

/// A mixin that signals that an augment's effect includes resetting the
/// character's turn count to zero
mixin TurnCountResetAugment on SkillAugment {}

int _capTurns(int turns, int penalty, int? cap) =>
    cap == null ? (turns - penalty) : min(cap, turns - penalty);

/// A mixin that combines [TurnCountBasedAugment] with
/// [MultiplierMultiplyAugment] to amplify the effect based on turn count
mixin MultiplierMultiplyPerTurnAugment
    implements TurnCountBasedAugment, MultiplierMultiplyAugment {
  /// The final multiplier after [turns] have passed
  double multiplierForTurns(int turns) =>
      1 + (multiplier * _capTurns(turns, turnCountRequirement, turnCountCap));
}

/// A mixin that combines [TurnCountBasedAugment] with [AttackBuffAugment] to
/// amplify the attack buff
mixin AttackBuffPerTurnAugment
    implements TurnCountBasedAugment, AttackBuffAugment {
  /// The final buff after [turns] have passed
  int atkBuffForTurns(int turns) =>
      atkBuff * _capTurns(turns, turnCountRequirement, turnCountCap);
}

/// A mixin that combines [TurnCountBasedAugment] with [DefenseBuffAugment] to
/// amplify the defense buff
mixin DefenseBuffPerTurnAugment
    implements TurnCountBasedAugment, DefenseBuffAugment {
  /// The final buff after [turns] have passed
  int defBuffForTurns(int turns) =>
      defBuff * _capTurns(turns, turnCountRequirement, turnCountCap);
}

/// A mixin that combines [TurnCountBasedAugment] with [MagicBuffAugment] to
/// amplify the magic buff
mixin MagicBuffPerTurnAugment
    implements TurnCountBasedAugment, MagicBuffAugment {
  /// The final buff after [turns] have passed
  int magBuffForTurns(int turns) =>
      magBuff * _capTurns(turns, turnCountRequirement, turnCountCap);
}

/// A mixin that combines [TurnCountBasedAugment] with [MindBuffAugment] to
/// amplify the defense buff
mixin MindBuffPerTurnAugment implements TurnCountBasedAugment, MindBuffAugment {
  /// The final buff after [turns] have passed
  int mndBuffForTurns(int turns) =>
      mndBuff * _capTurns(turns, turnCountRequirement, turnCountCap);
}

/// A mixin that combines [TurnCountBasedAugment] with [SpeedBuffAugment] to
/// amplify the speed buff
mixin SpeedBuffPerTurnAugment
    implements TurnCountBasedAugment, SpeedBuffAugment {
  /// The final buff after [turns] have passed
  int spdBuffForTurns(int turns) =>
      spdBuff * _capTurns(turns, turnCountRequirement, turnCountCap);
}
