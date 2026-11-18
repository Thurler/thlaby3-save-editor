import 'package:thlaby3_save_editor/save/enums/skills/requirement.dart';
import 'package:thlaby3_save_editor/save/enums/skills/unique.dart';

/// An interface for skills that trigger upon a character taking damage
abstract interface class DamageReactioner {}

/// A specialization of [DamageReactioner] that conditions the reaction on a set
/// of requirements being met
abstract interface class ConditionedDamageReactioner
    implements DamageReactioner {
  /// The requirements that must be met to make the reaction effect trigger
  List<EffectRequirement> get reactionRequirements;
}

/// A mixin that merges [DamageReactioner] functionality to a [UniqueSkill]
mixin DamageReactionerSkill on UniqueSkill implements DamageReactioner {}
