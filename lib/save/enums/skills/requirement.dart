import 'package:tfields/extensions.dart';
import 'package:thlaby3_save_editor/save/enums/character.dart';
import 'package:thlaby3_save_editor/save/enums/skills/stack_count.dart';
import 'package:thlaby3_save_editor/save/enums/skills/unique.dart';

/// An interface to unify behavior and attributes of a skill's activation
/// requirements
abstract interface class EffectRequirement {}

/// A requirement that performa a logical or of the child requirements
class LogicalOrRequirement implements EffectRequirement {
  /// The children of the logical OR statement
  final List<EffectRequirement> children;

  const LogicalOrRequirement(this.children);

  @override
  String toString() => children.join(', OR ');
}

/// A requirement that checks a random number to decide if the effect triggers
class RandomNumberRequirement implements EffectRequirement {
  /// The percent chance used to determine if the effect will trigger
  final double chance;

  const RandomNumberRequirement(this.chance);

  const RandomNumberRequirement.always() : chance = 100;

  @override
  String toString() => '${chance.toStringAsFixed(1)}% chance';
}

/// A requirement that checks if an unrelated skill is learned to determine if
/// the effect triggers. This is different from a skill augmenting another
/// directly, usually for when an augment applies to several skills
class LearnedSkillRequirement implements EffectRequirement {
  /// The skill that must be learned for the effect to trigger
  final UniqueSkill skill;

  const LearnedSkillRequirement(this.skill);

  @override
  String toString() => skill.prettyName;
}

/// A requirement that checks if the current MP count is below a percent of the
/// character's max MP
class BelowMpPercentRequirement implements EffectRequirement {
  /// The percent of max MP used to trigger
  final int mpPercent;

  const BelowMpPercentRequirement(this.mpPercent);

  @override
  String toString() => 'Below $mpPercent% MP';
}

/// A requirement that checks if the character has at least [tpCount] TP
/// available
class TpCountRequirement implements EffectRequirement {
  /// The TP count needed to trigger the effect
  final int tpCount;

  const TpCountRequirement(this.tpCount);

  @override
  String toString() => 'Needs $tpCount TP';
}

/// A requirement that checks if the current turn count is at least a specific
/// value
class TurnCountRequirement implements EffectRequirement {
  /// The number the turn counter must be at or above
  final int turnCount;

  const TurnCountRequirement(this.turnCount);

  @override
  String toString() => 'Turn at $turnCount or above';
}

/// A requirement that checks if the current turn count is a multiple of a
/// specific value
class TurnMultipleRequirement implements EffectRequirement {
  /// The number the turn counter must be a multiple of
  final int multipleOf;

  const TurnMultipleRequirement(this.multipleOf);

  @override
  String toString() => 'Turn multiple of $multipleOf';
}

/// A requirement that checks if the skill owner is in the frontline
class FrontlineSelfRequirement implements EffectRequirement {
  const FrontlineSelfRequirement();

  @override
  String toString() => 'Self in front';
}

/// A requirement that checks if the specified character is in the frontline
class FrontlineCharacterRequirement implements EffectRequirement {
  /// The character that must be in the frontline
  final Character character;

  const FrontlineCharacterRequirement(this.character);

  @override
  String toString() => '${character.name.upperCaseFirstChar()} in front';
}

/// A requirement that checks if the specified character is in the backline
class BacklineCharacterRequirement implements EffectRequirement {
  /// The character that must be in the backline
  final Character character;

  const BacklineCharacterRequirement(this.character);

  @override
  String toString() => '${character.name.upperCaseFirstChar()} in back';
}

/// A requirement that checks if the current character is the one starting a
/// turn
class SelfTurnStartRequirement implements EffectRequirement {
  const SelfTurnStartRequirement();

  @override
  String toString() => 'Self turn start';
}

/// A requirement that checks if the attacker has buffs tied to them
class AttackerWithBuffsRequirement implements EffectRequirement {
  const AttackerWithBuffsRequirement();

  @override
  String toString() => 'Attacker has buffs';
}

/// A requirement that checks if the target has a condition tied to them
class TargetWithCondition implements EffectRequirement {
  final String condition;

  const TargetWithCondition(this.condition);

  @override
  String toString() => 'Target with $condition';
}

/// A requirement that checks if the owner has a condition tied to them
class SelfWithCondition implements EffectRequirement {
  final String condition;

  const SelfWithCondition(this.condition);

  @override
  String toString() => 'Self with $condition';
}

/// A requirement that checks if any frontliner is afflicted with the specified
/// ailment
class FrontlineWithCondition implements EffectRequirement {
  final String condition;

  const FrontlineWithCondition(this.condition);

  @override
  String toString() => 'Any frontliner with $condition';
}

/// A requirement that checks if the user has at least [stackCount] stacks of
/// the specified [stackType]
class StackCountRequirement implements EffectRequirement {
  /// The number the stack counter must be at or above
  final int stackCount;

  /// The stack resource that is checked
  final StackType stackType;

  const StackCountRequirement(this.stackType, this.stackCount);

  @override
  String toString() =>
      '${stackType.name.upperCaseFirstChar()} stacks at $stackCount or above';
}
