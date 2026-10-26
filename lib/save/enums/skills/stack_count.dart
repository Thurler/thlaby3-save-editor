import 'dart:math';

import 'package:thlaby3_save_editor/save/enums/skills/skill_augment.dart';

/// An enumeration of the types of stacks spells use to compute effects
enum StackType {
  turns('T'),
  targetBuffs('B');

  final String reportChar;

  const StackType(this.reportChar);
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
}
