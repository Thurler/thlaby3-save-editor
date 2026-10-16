/// An enumeration of debuff amplification range values
enum DebuffAmplificationRange {
  allEnemies,
}

/// An interface for skills that amplify existing debuffs on a target
abstract interface class DebuffAmplifier {
  /// The amplification effect's range
  DebuffAmplificationRange get amplificationRange;
}

/// An interface for skills that amplify atk debuffs on a target
abstract interface class AttackDebuffAmplifier implements DebuffAmplifier {
  /// How much an existing atk debuff is multiplied by
  double get atkDebuffMultiplier;
}

/// An interface for skills that amplify def debuffs on a target
abstract interface class DefenseDebuffAmplifier implements DebuffAmplifier {
  /// How much an existing def debuff is multiplied by
  double get defDebuffMultiplier;
}

/// An interface for skills that amplify mag debuffs on a target
abstract interface class MagicDebuffAmplifier implements DebuffAmplifier {
  /// How much an existing mag debuff is multiplied by
  double get magDebuffMultiplier;
}

/// An interface for skills that amplify mnd debuffs on a target
abstract interface class MindDebuffAmplifier implements DebuffAmplifier {
  /// How much an existing mnd debuff is multiplied by
  double get mndDebuffMultiplier;
}

/// An interface for skills that amplify spd debuffs on a target
abstract interface class SpeedDebuffAmplifier implements DebuffAmplifier {
  /// How much an existing spd debuff is multiplied by
  double get spdDebuffMultiplier;
}

/// An interface for skills that amplify acc debuffs on a target
abstract interface class AccuracyDebuffAmplifier implements DebuffAmplifier {
  /// How much an existing acc debuff is multiplied by
  double get accDebuffMultiplier;
}

/// An interface for skills that amplify eva debuffs on a target
abstract interface class EvasionDebuffAmplifier implements DebuffAmplifier {
  /// How much an existing eva debuff is multiplied by
  double get evaDebuffMultiplier;
}

/// An interface for skills that completely cleanse attack debuffs from the
/// target
abstract interface class AttackDebuffCleanser {}

/// An interface for skills that completely cleanse defense debuffs from the
/// target
abstract interface class DefenseDebuffCleanser {}

/// An interface for skills that completely cleanse magic debuffs from the
/// target
abstract interface class MagicDebuffCleanser {}

/// An interface for skills that completely cleanse mind debuffs from the
/// target
abstract interface class MindDebuffCleanser {}

/// An interface for skills that completely cleanse speed debuffs from the
/// target
abstract interface class SpeedDebuffCleanser {}

/// An interface for skills that completely cleanse accuracy debuffs from the
/// target
abstract interface class AccuracyDebuffCleanser {}

/// An interface for skills that completely cleanse evasion debuffs from the
/// target
abstract interface class EvasionDebuffCleanser {}

/// An interface for skills that completely cleanse all stat debuffs from the
/// target
abstract interface class AllDebuffCleanser
    implements
        AttackDebuffCleanser,
        DefenseDebuffCleanser,
        MagicDebuffCleanser,
        MindDebuffCleanser,
        SpeedDebuffCleanser,
        AccuracyDebuffCleanser,
        EvasionDebuffCleanser {}

/// An interface for skills that provide a percent reduction to the ATB bar
abstract interface class PercentAtbDecreaser {
  /// The amount ATB is multiplied by (defaults to 1)
  double get atbDecreaseFactor;
}

/// An interface for skills that offer passive enhancements when applying
/// debuffs
abstract interface class DebuffMultiplierEnhancer {
  /// How much debuff duration will be multiplied by
  double get debuffDurationIncrease;

  /// How much debuff chance will be multiplied by
  double get debuffChanceIncrease;
}
