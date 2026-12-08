import 'dart:math' show max, min;

import 'package:thlaby3_save_editor/save/enums/skills/ailment.dart';
import 'package:thlaby3_save_editor/save/enums/skills/buff.dart';
import 'package:thlaby3_save_editor/save/enums/skills/heal.dart';
import 'package:thlaby3_save_editor/save/enums/skills/skill_augment.dart';
import 'package:thlaby3_save_editor/save/enums/skills/stat.dart';
import 'package:thlaby3_save_editor/save/enums/skills/unique.dart';
import 'package:thlaby3_save_editor/save/enums/spells/spell_augment.dart';

/// An enumeration of the types of stacks spells use to compute effects
enum StackType implements Comparable<StackType> {
  turns('T', subtractsRequirementOnEffect: true),
  missingHp('H'),
  targetBuffs('B'),
  targetDebuffs('D'),
  synergyCount('C'),
  qigong('Qi', inherentCap: 10),
  jiQigong('JiQi', inherentCap: 1),
  suicideSquad('SSq', inherentCap: 10);

  /// The string used in reports to indicate the stack's count
  final String reportChar;

  /// Whether the effect subtracts the requirement when computing magnitude
  final bool subtractsRequirementOnEffect;

  /// An inherent integer cap to the stack stype
  final int? inherentCap;

  const StackType(
    this.reportChar, {
    this.subtractsRequirementOnEffect = false,
    this.inherentCap,
  });

  Iterable<int> get hardcodedStackSamples => switch (this) {
    StackType.turns => <int>[1],
    StackType.missingHp => <int>[],
    StackType.targetBuffs => <int>[],
    StackType.targetDebuffs => <int>[],
    StackType.synergyCount => <int>[],
    StackType.qigong => <int>[1],
    StackType.jiQigong => <int>[1],
    StackType.suicideSquad => <int>[1],
  };

  Iterable<int> get samplesForNoCap => switch (this) {
    StackType.turns => <int>[5, 10, 15, 20],
    StackType.missingHp => <int>[25, 50, 75, 99],
    StackType.targetBuffs => <int>[100, 200, 300, 400, 500],
    StackType.targetDebuffs => <int>[100, 200, 300, 400, 500],
    StackType.synergyCount => <int>[],
    StackType.qigong => <int>[],
    StackType.jiQigong => <int>[],
    StackType.suicideSquad => <int>[],
  };

  Iterable<int> samplesForGap(int gap) => switch (this) {
    StackType.turns => <int>[gap ~/ 4, gap ~/ 2, 3 * gap ~/ 4, gap],
    StackType.missingHp => <int>[gap ~/ 4, gap ~/ 2, 3 * gap ~/ 4, gap],
    StackType.targetDebuffs =>
      List<int>.generate(gap ~/ 50, (int i) => (i + 1) * 50),
    StackType.targetBuffs =>
      List<int>.generate(gap ~/ 50, (int i) => (i + 1) * 50),
    StackType.synergyCount => List<int>.generate(gap, (int i) => i + 1),
    StackType.qigong => <int>[gap ~/ 3, gap ~/ 2, gap],
    StackType.jiQigong => <int>[],
    StackType.suicideSquad => <int>[gap ~/ 3, gap ~/ 2, gap],
  };

  @override
  int compareTo(StackType other) => name.compareTo(other.name);
}

/// An interface for skills that increase a stack type's counter
abstract interface class StackCountIncreaser {
  /// The type of stackable entity this effect is based on
  StackType get stackType;

  /// How much the stack count is increased by
  int get stackCountIncrease;
}

/// A mixin that signals the stack count increase occurs as an initiative effect
mixin StackCountInitiativeIncreaser implements StackCountIncreaser {}

/// An interface that signals that an effect is somehow conditioned on a
/// character's stackable property
mixin StackBasedEffect {
  /// The type of stackable entity this effect is based on
  StackType get stackType;

  /// Cap the effects of the stack count to the specified amount if the stack
  /// counter exceeds it. If null, no cap is applied
  int? get stackCountCap;

  /// Limit the effects of augment until the stack count exceeds this value
  int get stackCountRequirement;

  /// The set of stack counts to use when making reports
  Set<int>? get stacksOverride => null;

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

/// An application of [StackBasedEffect] on a [UniqueSkill] context
mixin StackBasedSkill on StackBasedEffect implements UniqueSkill {}

/// An application of [StackBasedEffect] on a [SkillAugment] context
mixin StackBasedAugment on StackBasedEffect implements SkillAugment {}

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

/// A mixin that combines [StackBasedEffect] with [AttackBuffer] to amplify the
/// attack buff
mixin AttackBuffPerStackEffect on StackBasedEffect implements AttackBuffer {
  /// The final buff with [stacks] present
  int atkBuffForStacks(int stacks) => atkBuff * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedEffect] with [DefenseBuffer] to amplify the
/// defense buff
mixin DefenseBuffPerStackEffect on StackBasedEffect implements DefenseBuffer {
  /// The final buff with [stacks] present
  int defBuffForStacks(int stacks) => defBuff * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedEffect] with [MagicBuffer] to amplify the
/// magic buff
mixin MagicBuffPerStackEffect on StackBasedEffect implements MagicBuffer {
  /// The final buff with [stacks] present
  int magBuffForStacks(int stacks) => magBuff * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedEffect] with [MindBuffer] to amplify the
/// mind buff
mixin MindBuffPerStackEffect on StackBasedEffect implements MindBuffer {
  /// The final buff with [stacks] present
  int mndBuffForStacks(int stacks) => mndBuff * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedEffect] with [SpeedBuffer] to amplify the
/// speed buff
mixin SpeedBuffPerStackEffect on StackBasedEffect implements SpeedBuffer {
  /// The final buff with [stacks] present
  int spdBuffForStacks(int stacks) => spdBuff * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedEffect] with [ParalysisInflictor] to
/// amplify the paralysis ailment
mixin ParalysisPerStackEffect on StackBasedEffect
    implements ParalysisInflictor {
  /// The final duration with [stacks] present
  int parDurationForStacks(int stacks) => parDuration * effectForStacks(stacks);

  /// The final chance with [stacks] present
  double parChanceForStacks(int stacks) => parChance * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedEffect] with [SilenceInflictor] to amplify
/// the silence ailment
mixin SilencePerStackEffect on StackBasedEffect implements SilenceInflictor {
  /// The final duration with [stacks] present
  int silDurationForStacks(int stacks) => silDuration * effectForStacks(stacks);

  /// The final chance with [stacks] present
  double silChanceForStacks(int stacks) => silChance * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedEffect] with [ShockInflictor] to amplify
/// the shock ailment
mixin ShockPerStackEffect on StackBasedEffect implements ShockInflictor {
  /// The final chance with [stacks] present
  double shkChanceForStacks(int stacks) => shkChance * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedAugment] with [ParalysisMultiplierAugment]
/// to amplify the paralysis ailment
mixin ParalysisMultiplierPerStackAugment on StackBasedAugment
    implements ParalysisMultiplierAugment {
  /// The final duration multiplier with [stacks] present
  double parDurationMultForStacks(int stacks) =>
      1 + (parDurationMult * effectForStacks(stacks));

  /// The final chance multiplier with [stacks] present
  double parChanceMultForStacks(int stacks) =>
      1 + (parChanceMult * effectForStacks(stacks));
}

/// A mixin that combines [StackBasedAugment] with [SilenceMultiplierAugment] to
/// amplify the Silence ailment
mixin SilenceMultiplierPerStackAugment on StackBasedAugment
    implements SilenceMultiplierAugment {
  /// The final duration multiplier with [stacks] present
  double silDurationMultForStacks(int stacks) =>
      1 + (silDurationMult * effectForStacks(stacks));

  /// The final chance multiplier with [stacks] present
  double silChanceMultForStacks(int stacks) =>
      1 + (silChanceMult * effectForStacks(stacks));
}

/// A mixin that combines [StackBasedEffect] with [PercentHealer] to amplify the
/// percent heal augment
mixin PercentHealPerStackEffect on StackBasedEffect implements PercentHealer {
  /// The base healPercent to add, regardless of how many turns have passed
  double get baseHealPercent;

  /// The final percent heal increase with [stacks] present
  double healPercentForStacks(int stacks) =>
      baseHealPercent + (healPercent * effectForStacks(stacks));
}

/// A mixin that combines [StackBasedEffect] with [DamageDealtBuffer]
mixin DamageDealtBuffPerStackEffect on StackBasedEffect
    implements DamageDealtBuffer {
  /// The final damage dealt buff intensity increase with [stacks] present
  double dmgDealtBuffForStacks(int stacks) =>
      dmgDealtBuff * effectForStacks(stacks);

  /// The final damage dealt buff duration increase with [stacks] present
  int dmgDealtBuffDurationForStacks(int stacks) =>
      dmgDealtBuffDuration * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedEffect] with [AtbIncreaser]
mixin AtbIncreasePerStackEffect on StackBasedEffect implements AtbIncreaser {
  /// The final atb increase with [stacks] present
  int atbIncreaseForStacks(int stacks) => atbIncrease * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedEffect] with [AttackIncreaser]
mixin AttackIncreasePerStackEffect on StackBasedEffect
    implements AttackIncreaser {
  /// The final attack increase with [stacks] present
  int atkIncreaseForStacks(int stacks) => atkIncrease * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedEffect] with [DefenseIncreaser]
mixin DefenseIncreasePerStackEffect on StackBasedEffect
    implements DefenseIncreaser {
  /// The final defense increase with [stacks] present
  int defIncreaseForStacks(int stacks) => defIncrease * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedEffect] with [MagicIncreaser]
mixin MagicIncreasePerStackEffect on StackBasedEffect
    implements MagicIncreaser {
  /// The final magic increase with [stacks] present
  int magIncreaseForStacks(int stacks) => magIncrease * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedEffect] with [MindIncreaser]
mixin MindIncreasePerStackEffect on StackBasedEffect implements MindIncreaser {
  /// The final mind increase with [stacks] present
  int mndIncreaseForStacks(int stacks) => mndIncrease * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedEffect] with [SpeedIncreaser]
mixin SpeedIncreasePerStackEffect on StackBasedEffect
    implements SpeedIncreaser {
  /// The final speed increase with [stacks] present
  int spdIncreaseForStacks(int stacks) => spdIncrease * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedEffect] with [AccuracyIncreaser]
mixin AccuracyIncreasePerStackEffect on StackBasedEffect
    implements AccuracyIncreaser {
  /// The final accuracy increase with [stacks] present
  int accIncreaseForStacks(int stacks) => accIncrease * effectForStacks(stacks);
}

/// A mixin that combines [StackBasedEffect] with [EvasionIncreaser]
mixin EvasionIncreasePerStackEffect on StackBasedEffect
    implements EvasionIncreaser {
  /// The final evasion increase with [stacks] present
  int evaIncreaseForStacks(int stacks) => evaIncrease * effectForStacks(stacks);
}
