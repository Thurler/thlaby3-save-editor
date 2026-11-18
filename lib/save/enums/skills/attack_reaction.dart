import 'package:thlaby3_save_editor/save/enums/skills/requirement.dart';
import 'package:thlaby3_save_editor/save/enums/skills/unique.dart';

/// An interface for skills that trigger upon a character dealing damage
abstract interface class AttackReactioner {}

/// A specialization of [AttackReactioner] that conditions the reaction on a set
/// of requirements being met
abstract interface class ConditionedAttackReactioner
    implements AttackReactioner {
  /// The requirements that must be met to make the reaction effect trigger
  List<EffectRequirement> get reactionRequirements;
}

/// A mixin that merges [AttackReactioner] functionality to a [UniqueSkill]
mixin AttackReactionerSkill on UniqueSkill implements AttackReactioner {}
