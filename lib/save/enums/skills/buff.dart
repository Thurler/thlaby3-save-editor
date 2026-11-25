import 'package:thlaby3_save_editor/save/enums/spells/spell.dart';

/// An interface for skills that provide an attack buff
abstract interface class AttackBuffer {
  /// The buff intensity
  int get atkBuff;
}

/// An interface for skills that provide a defense buff
abstract interface class DefenseBuffer {
  /// The buff intensity
  int get defBuff;
}

/// An interface for skills that provide a magic buff
abstract interface class MagicBuffer {
  /// The buff intensity
  int get magBuff;
}

/// An interface for skills that provide a mind buff
abstract interface class MindBuffer {
  /// The buff intensity
  int get mndBuff;
}

/// An interface for skills that provide a speed buff
abstract interface class SpeedBuffer {
  /// The buff intensity
  int get spdBuff;
}

/// An interface for skills that provide an accuracy buff
abstract interface class AccuracyBuffer {
  /// The buff intensity
  int get accBuff;
}

/// An interface for skills that provide an evasion buff
abstract interface class EvasionBuffer {
  /// The buff intensity
  int get evaBuff;
}

/// An interface for skills that provide a buff for every stat
abstract interface class AllBuffer
    implements
        AttackBuffer,
        DefenseBuffer,
        MagicBuffer,
        MindBuffer,
        SpeedBuffer,
        AccuracyBuffer,
        EvasionBuffer {}

/// An interface for skills that provide a permanent attack buff
abstract interface class PermanentAttackBuffer {
  /// The buff intensity
  int get permAtkBuff;

  /// The buff cap
  double get permAtkBuffCap;
}

/// An interface for skills that provide a permanent defense buff
abstract interface class PermanentDefenseBuffer {
  /// The buff intensity
  int get permDefBuff;

  /// The buff cap
  double get permDefBuffCap;
}

/// An interface for skills that provide a permanent magic buff
abstract interface class PermanentMagicBuffer {
  /// The buff intensity
  int get permMagBuff;

  /// The buff cap
  double get permMagBuffCap;
}

/// An interface for skills that provide a permanent mind buff
abstract interface class PermanentMindBuffer {
  /// The buff intensity
  int get permMndBuff;

  /// The buff cap
  double get permMndBuffCap;
}

/// An interface for skills that provide a permanent speed buff
abstract interface class PermanentSpeedBuffer {
  /// The buff intensity
  int get permSpdBuff;

  /// The buff cap
  double get permSpdBuffCap;
}

/// An interface for skills that provide a permanent accuracy buff
abstract interface class PermanentAccuracyBuffer {
  /// The buff intensity
  int get permAccBuff;

  /// The buff cap
  double get permAccBuffCap;
}

/// An interface for skills that provide a permanent evasion buff
abstract interface class PermanentEvasionBuffer {
  /// The buff intensity
  int get permEvaBuff;

  /// The buff cap
  double get permEvaBuffCap;
}

/// An interface for skills that provide a permanent buff for every stat
abstract interface class PermanentAllBuffer
    implements
        PermanentAttackBuffer,
        PermanentDefenseBuffer,
        PermanentMagicBuffer,
        PermanentMindBuffer,
        PermanentSpeedBuffer,
        PermanentAccuracyBuffer,
        PermanentEvasionBuffer {}

/// An enumeration of buff amplification range values
enum BuffAmplificationRange {
  self,
  counter,
  followUp,
  singleAlly,
  frontline,
  singleEnemy,
  rowEnemy,
  allEnemies;

  factory BuffAmplificationRange.fromTargetMode(SpellTargetMode mode) =>
      switch (mode) {
    SpellTargetMode.self => BuffAmplificationRange.self,
    SpellTargetMode.counter => BuffAmplificationRange.counter,
    SpellTargetMode.followUp => BuffAmplificationRange.followUp,
    SpellTargetMode.singleEnemy => BuffAmplificationRange.singleEnemy,
    SpellTargetMode.rowEnemyDiminished => BuffAmplificationRange.rowEnemy,
    SpellTargetMode.rowEnemy => BuffAmplificationRange.rowEnemy,
    SpellTargetMode.allEnemies => BuffAmplificationRange.allEnemies,
    SpellTargetMode.singleAlly => BuffAmplificationRange.singleAlly,
    SpellTargetMode.allAlliesDiminished => BuffAmplificationRange.frontline,
    SpellTargetMode.allAllies => BuffAmplificationRange.frontline,
  };
}

/// An interface for skills that amplify existing buffs on a target
abstract interface class BuffAmplifier {
  /// The amplification effect's range
  BuffAmplificationRange get amplificationRange;
}

/// An interface for skills that amplify atk buffs on a target
abstract interface class AttackBuffAmplifier implements BuffAmplifier {
  /// How much an existing atk buff is multiplied by
  double get atkBuffMultiplier;
}

/// An interface for skills that amplify def buffs on a target
abstract interface class DefenseBuffAmplifier implements BuffAmplifier {
  /// How much an existing def buff is multiplied by
  double get defBuffMultiplier;
}

/// An interface for skills that amplify mag buffs on a target
abstract interface class MagicBuffAmplifier implements BuffAmplifier {
  /// How much an existing mag buff is multiplied by
  double get magBuffMultiplier;
}

/// An interface for skills that amplify mnd buffs on a target
abstract interface class MindBuffAmplifier implements BuffAmplifier {
  /// How much an existing mnd buff is multiplied by
  double get mndBuffMultiplier;
}

/// An interface for skills that amplify spd buffs on a target
abstract interface class SpeedBuffAmplifier implements BuffAmplifier {
  /// How much an existing spd buff is multiplied by
  double get spdBuffMultiplier;
}

/// An interface for skills that amplify acc buffs on a target
abstract interface class AccuracyBuffAmplifier implements BuffAmplifier {
  /// How much an existing acc buff is multiplied by
  double get accBuffMultiplier;
}

/// An interface for skills that amplify eva buffs on a target
abstract interface class EvasionBuffAmplifier implements BuffAmplifier {
  /// How much an existing eva buff is multiplied by
  double get evaBuffMultiplier;
}

/// An interface for skills that amplify all buffs on a target
mixin AllBuffAmplifier
    implements
        AttackBuffAmplifier,
        DefenseBuffAmplifier,
        MagicBuffAmplifier,
        MindBuffAmplifier,
        SpeedBuffAmplifier,
        AccuracyBuffAmplifier,
        EvasionBuffAmplifier {}

/// An interface for skills that provide a HP regen buff
abstract interface class HpRegenBuffer {
  /// The buff intensity
  double get hpRegen;

  /// How many turns the buff stays up for
  int get hpRegenDuration;
}

/// An interface for skills that provide a damage dealt buff
abstract interface class DamageDealtBuffer {
  /// The buff intensity
  double get dmgDealtBuff;

  /// For how many attacks the buff stays up for
  int get dmgDealtBuffDuration;
}

/// An interface for skills that provide a damage received buff
abstract interface class DamageReceivedBuffer {
  /// The buff intensity
  double get dmgReceivedBuff;

  /// For how many attacks the buff stays up for
  int get dmgReceivedBuffDuration;
}

/// An interface for skills that provide a bonus to the ATB bar
abstract interface class AtbIncreaser {
  /// The amount ATB is increased by
  int get atbIncrease;
}

enum InitiativeRange {
  self,
  frontline;
}

/// An interface for skills that provide a bonus to the ATB bar at the start of
/// battle
abstract interface class AtbInitiativeIncreaser implements AtbIncreaser {
  /// The range applied to the initiative effect
  InitiativeRange get initiativeRange;
}

/// An interface for skills that offer passive enhancements when applying buffs
abstract interface class BuffMultiplierEnhancer {
  /// How much buff duration will be multiplied by
  double get buffDurationIncrease;
}
