import 'dart:math' show max, min;

import 'package:thlaby3_save_editor/save/enums/skills/skill_augment.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell_augment.dart';

/// An enumeration of the types of stacks spells use to compute effects
enum StackType {
  turns('T', subtractsRequirementOnEffect: true),
  missingHp('H'),
  targetBuffs('B'),
  targetDebuffs('D');

  final String reportChar;

  final bool subtractsRequirementOnEffect;

  const StackType(this.reportChar, {this.subtractsRequirementOnEffect = false});

  Iterable<int> get hardcodedStackSamples => switch (this) {
    StackType.turns => <int>[1],
    StackType.missingHp => <int>[],
    StackType.targetBuffs => <int>[],
    StackType.targetDebuffs => <int>[],
  };

  Iterable<int> get samplesForNoCap => switch (this) {
    StackType.turns => <int>[5, 10, 15, 20],
    StackType.missingHp => <int>[25, 50, 75, 99],
    StackType.targetBuffs => <int>[100, 200, 300, 400, 500],
    StackType.targetDebuffs => <int>[100, 200, 300, 400, 500],
  };

  Iterable<int> samplesForGap(int gap) => switch (this) {
    StackType.turns => <int>[gap ~/ 4, gap ~/ 2, 3 * gap ~/ 4, gap],
    StackType.missingHp => <int>[gap ~/ 4, gap ~/ 2, 3 * gap ~/ 4, gap],
    StackType.targetDebuffs =>
      List<int>.generate(gap ~/ 100, (int i) => (i + 1) * 100),
    StackType.targetBuffs =>
      List<int>.generate(gap ~/ 100, (int i) => (i + 1) * 100),
  };
}

/// An interface that signals that an augment's effect is somehow conditioned on
/// a character's stackable properyu
mixin StackBasedAugment implements SkillAugment {
  /// The type of stackable entity this augment is based on
  StackType get stackType;

  /// Cap the effects of the stack count to the specified amount if the stack
  /// counter exceeds it. If null, no cap is applied
  int? get stackCountCap;

  /// Limit the effects of augment until the stack count exceeds this value
  int get stackCountRequirement;

  /// Returns the provided stack count, capped to the cap, if not null
  int applyCap(int stacks) =>
      stackCountCap == null ? stacks : min(stackCountCap!, stacks);

  /// Applies the cap and requirement to manipulate the given stack count for
  /// the final effect calculation
  int effectForStacks(int stacks) => max(
    0,
    applyCap(stacks) -
        (stackType.subtractsRequirementOnEffect ? stackCountRequirement : 0),
  );
}

/// A mixin that combines [StackBasedAugment] with [PowAugment] to amplify the
/// effect based on stack count additively
mixin PowIncreasePerStackAugment on StackBasedAugment implements PowAugment {
  /// The final pow increase with [stacks] present
  double powForStacks(int stacks) => pow * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedAugment] with [PowAugment] to amplify the
/// effect based on stack count multiplicatively
mixin PowMultiplyPerStackAugment on StackBasedAugment implements PowAugment {
  /// The final pow multiplier with [stacks] present
  double powForStacks(int stacks) => 1 + (pow * effectForStacks(stacks));
}

/// A mixin that combines [StackBasedAugment] with [MultiplierMultiplyAugment]
/// to amplify the effect based on stack count
mixin MultiplierMultiplyPerStackAugment on StackBasedAugment
    implements MultiplierMultiplyAugment {
  /// The final multiplier with [stacks] present
  double multiplierForStacks(int stacks) =>
      1 + (multiplier * effectForStacks(stacks));
}

/// A mixin that combines [StackBasedAugment] with [AttackBuffAugment] to
/// amplify the attack buff
mixin AttackBuffPerStackAugment on StackBasedAugment
    implements AttackBuffAugment {
  /// The final buff with [stacks] present
  int atkBuffForStacks(int stacks) => atkBuff * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedAugment] with [DefenseBuffAugment] to
/// amplify the defense buff
mixin DefenseBuffPerStackAugment on StackBasedAugment
    implements DefenseBuffAugment {
  /// The final buff with [stacks] present
  int defBuffForStacks(int stacks) => defBuff * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedAugment] with [MagicBuffAugment] to
/// amplify the magic buff
mixin MagicBuffPerStackAugment on StackBasedAugment
    implements MagicBuffAugment {
  /// The final buff with [stacks] present
  int magBuffForStacks(int stacks) => magBuff * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedAugment] with [MindBuffAugment] to
/// amplify the defense buff
mixin MindBuffPerStackAugment on StackBasedAugment implements MindBuffAugment {
  /// The final buff with [stacks] present
  int mndBuffForStacks(int stacks) => mndBuff * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedAugment] with [SpeedBuffAugment] to
/// amplify the speed buff
mixin SpeedBuffPerStackAugment on StackBasedAugment
    implements SpeedBuffAugment {
  /// The final buff with [stacks] present
  int spdBuffForStacks(int stacks) => spdBuff * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedAugment] with [ParalysisAugment] to
/// amplify the paralysis ailment
mixin ParalysisPerStackAugment on StackBasedAugment
    implements ParalysisAugment {
  /// The final duration with [stacks] present
  int parDurationForStacks(int stacks) => parDuration * effectForStacks(stacks);

  /// The final chance with [stacks] present
  double parChanceForStacks(int stacks) => parChance * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedAugment] with [SilenceAugment] to
/// amplify the silence ailment
mixin SilencePerStackAugment on StackBasedAugment implements SilenceAugment {
  /// The final duration with [stacks] present
  int silDurationForStacks(int stacks) => silDuration * effectForStacks(stacks);

  /// The final chance with [stacks] present
  double silChanceForStacks(int stacks) => silChance * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedAugment] with [ShockAugment] to
/// amplify the shock ailment
mixin ShockPerStackAugment on StackBasedAugment implements ShockAugment {
  /// The final chance with [stacks] present
  double shkChanceForStacks(int stacks) => shkChance * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedAugment] with
/// [ParalysisMultiplierAugment] to amplify the paralysis ailment
mixin ParalysisMultiplierPerStackAugment on StackBasedAugment
    implements ParalysisMultiplierAugment {
  /// The final duration multiplier with [stacks] present
  double parDurationMultForStacks(int stacks) =>
      1 + (parDurationMult * effectForStacks(stacks));

  /// The final chance multiplier with [stacks] present
  double parChanceMultForStacks(int stacks) =>
      1 + (parChanceMult * effectForStacks(stacks));
}

/// A mixin that combines [StackBasedAugment] with
/// [SilenceMultiplierAugment] to amplify the Silence ailment
mixin SilenceMultiplierPerStackAugment on StackBasedAugment
    implements SilenceMultiplierAugment {
  /// The final duration multiplier with [stacks] present
  double silDurationMultForStacks(int stacks) =>
      1 + (silDurationMult * effectForStacks(stacks));

  /// The final chance multiplier with [stacks] present
  double silChanceMultForStacks(int stacks) =>
      1 + (silChanceMult * effectForStacks(stacks));
}

/// A mixin that combines [StackBasedAugment] with [PercentHealAugment] to
/// amplify the percent heal augment
mixin PercentHealPerStackAugment on StackBasedAugment
    implements PercentHealAugment {
  /// The base healPercent to add, regardless of how many turns have passed
  double get baseHealPercent;

  /// The final percent heal increase with [stacks] present
  double healPercentForStacks(int stacks) =>
      baseHealPercent + (healPercent * effectForStacks(stacks));
}

/// A mixin that combines [StackBasedAugment] with [DamageDealtBuffAugment]
mixin DamageDealtBuffPerStackAugment on StackBasedAugment
    implements DamageDealtBuffAugment {
  /// The final damage dealt buff intensity increase with [stacks] present
  double dmgDealtBuffForStacks(int stacks) =>
      dmgDealtBuff * effectForStacks(stacks);

  /// The final damage dealt buff duration increase with [stacks] present
  int dmgDealtBuffDurationForStacks(int stacks) =>
      dmgDealtBuffDuration * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedAugment] with [AtbIncreaseAugment]
mixin AtbIncreasePerStackAugment on StackBasedAugment
    implements AtbIncreaseAugment {
  /// The final atb increase with [stacks] present
  int atbIncreaseForStacks(int stacks) => atbIncrease * effectForStacks(stacks);
}
