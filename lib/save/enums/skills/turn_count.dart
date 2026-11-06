import 'package:thlaby3_save_editor/save/enums/skills/skill_augment.dart';
import 'package:thlaby3_save_editor/save/enums/skills/stack_count.dart';
import 'package:thlaby3_save_editor/save/enums/skills/unique.dart';

/// An interface that signals that a skill's effect includes resetting the
/// character's turn count to zero
abstract interface class TurnCountReset {}

/// An interface that signals that an augment's effect is somehow conditioned on
/// the character's turn count
mixin TurnCountBasedAugment on StackBasedAugment {
  @override
  StackType get stackType => StackType.turns;
}

/// A mixin that implements [TurnCountReset] logic into [UniqueSkill]
mixin TurnCountResetSkill on UniqueSkill implements TurnCountReset {}

/// A mixin that implements [TurnCountReset] logic into [SkillAugment]
mixin TurnCountResetAugment on SkillAugment implements TurnCountReset {}

/// An interface for skills that manipulate the turn count
abstract interface class TurnCountIncrease {
  /// How much the turn count increases by
  int get turnCountIncrease;
}
