/// An enumeration of debuff amplification range values
enum DebuffAmplificationRange {
  frontline,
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

/// An interface for skills that amplify all debuffs on a target
mixin AllDebuffAmplifier
    implements
        AttackDebuffAmplifier,
        DefenseDebuffAmplifier,
        MagicDebuffAmplifier,
        MindDebuffAmplifier,
        SpeedDebuffAmplifier,
        AccuracyDebuffAmplifier,
        EvasionDebuffAmplifier {}

/// An interface for skills that provide a attack debuff
abstract interface class AttackDebuffer {
  /// The debuff intensity
  int get atkDebuff;

  /// The debuff infliction chance
  double get atkDebuffChance;
}

/// An interface for skills that provide a defense debuff
abstract interface class DefenseDebuffer {
  /// The debuff intensity
  int get defDebuff;

  /// The debuff infliction chance
  double get defDebuffChance;
}

/// An interface for skills that provide a magic debuff
abstract interface class MagicDebuffer {
  /// The debuff intensity
  int get magDebuff;

  /// The debuff infliction chance
  double get magDebuffChance;
}

/// An interface for skills that provide a mind debuff
abstract interface class MindDebuffer {
  /// The debuff intensity
  int get mndDebuff;

  /// The debuff infliction chance
  double get mndDebuffChance;
}

/// An interface for skills that provide a speed debuff
abstract interface class SpeedDebuffer {
  /// The debuff intensity
  int get spdDebuff;

  /// The debuff infliction chance
  double get spdDebuffChance;
}

/// An interface for skills that provide a accuracy debuff
abstract interface class AccuracyDebuffer {
  /// The debuff intensity
  int get accDebuff;

  /// The debuff infliction chance
  double get accDebuffChance;
}

/// An interface for skills that provide a evasion debuff
abstract interface class EvasionDebuffer {
  /// The debuff intensity
  int get evaDebuff;

  /// The debuff infliction chance
  double get evaDebuffChance;
}

/// An interface for skills that provide a permanent attack debuff
abstract interface class PermanentAttackDebuffer {
  /// The debuff intensity
  int get permAtkDebuff;

  /// The debuff cap
  double get permAtkDebuffCap;
}

/// An interface for skills that provide a permanent defense debuff
abstract interface class PermanentDefenseDebuffer {
  /// The debuff intensity
  int get permDefDebuff;

  /// The debuff cap
  double get permDefDebuffCap;
}

/// An interface for skills that provide a permanent magic debuff
abstract interface class PermanentMagicDebuffer {
  /// The debuff intensity
  int get permMagDebuff;

  /// The debuff cap
  double get permMagDebuffCap;
}

/// An interface for skills that provide a permanent mind debuff
abstract interface class PermanentMindDebuffer {
  /// The debuff intensity
  int get permMndDebuff;

  /// The debuff cap
  double get permMndDebuffCap;
}

/// An interface for skills that provide a permanent speed debuff
abstract interface class PermanentSpeedDebuffer {
  /// The debuff intensity
  int get permSpdDebuff;

  /// The debuff cap
  double get permSpdDebuffCap;
}

/// An interface for skills that provide a permanent accuracy debuff
abstract interface class PermanentAccuracyDebuffer {
  /// The debuff intensity
  int get permAccDebuff;

  /// The debuff cap
  double get permAccDebuffCap;
}

/// An interface for skills that provide a permanent evasion debuff
abstract interface class PermanentEvasionDebuffer {
  /// The debuff intensity
  int get permEvaDebuff;

  /// The debuff cap
  double get permEvaDebuffCap;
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
