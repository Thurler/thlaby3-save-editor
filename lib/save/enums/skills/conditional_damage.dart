import 'package:thlaby3_save_editor/save/enums/skills/unique.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell.dart';
import 'package:thlaby3_save_editor/spell_analyze.dart';

/// An interface that conditionally enhances damage dealt
mixin ConditionalDamageEnhancer on UniqueSkill {
  /// A function that checks if this skill can be bound to a report, applying
  /// the damage increase
  bool checkValidReport(SkillReport report);
}

/// A specialization of [ConditionalDamageEnhancer] that usea a basic attack
/// check
mixin BasicAtackConditionalDamageEnhancer on ConditionalDamageEnhancer {
  @override
  bool checkValidReport(SkillReport report) => report.baseSkill is BasicAttack;
}

/// A mixin that adds [ConditionalDamageEnhancer] functionality to a
/// [UniqueSkill], by enhancing the damage POW
mixin ConditionalPowEnhancer on UniqueSkill
    implements ConditionalDamageEnhancer {
  /// The multiplicand for the pow increase
  double get powMultiply;
}

/// A mixin that adds [ConditionalDamageEnhancer] functionality to a
/// [UniqueSkill], by enhancing the damage multiplier
mixin ConditionalMultiplierEnhancer on UniqueSkill
    implements ConditionalDamageEnhancer {
  /// The multiplicand for the multiplier increase
  double get multiplierMultiply;
}

/// A mixin for skills that offer passive enhancements when using direct spells
mixin DirectPowEnhancer on UniqueSkill implements ConditionalPowEnhancer {
  @override
  bool checkValidReport(SkillReport report) => report.baseSkill is DirectSpell;
}

/// A mixin for skills that offer passive enhancements when using magic spells
mixin MagicPowEnhancer on UniqueSkill implements ConditionalPowEnhancer {
  @override
  bool checkValidReport(SkillReport report) => report.baseSkill is MagicSpell;
}
