import 'package:thlaby3_save_editor/save/enums/skills/ailment.dart';
import 'package:thlaby3_save_editor/save/enums/skills/buff.dart';
import 'package:thlaby3_save_editor/save/enums/skills/conditional_damage.dart';
import 'package:thlaby3_save_editor/save/enums/skills/debuff.dart';
import 'package:thlaby3_save_editor/save/enums/skills/element.dart';
import 'package:thlaby3_save_editor/save/enums/skills/focus_reaction.dart';
import 'package:thlaby3_save_editor/save/enums/skills/heal.dart';
import 'package:thlaby3_save_editor/save/enums/skills/ko_reaction.dart';
import 'package:thlaby3_save_editor/save/enums/skills/race.dart';
import 'package:thlaby3_save_editor/save/enums/skills/skill.dart';
import 'package:thlaby3_save_editor/save/enums/skills/stack_count.dart';
import 'package:thlaby3_save_editor/save/enums/skills/stat.dart';
import 'package:thlaby3_save_editor/save/enums/skills/turn_count.dart';
import 'package:thlaby3_save_editor/save/enums/skills/unique.dart';
import 'package:thlaby3_save_editor/save/enums/spells/alice.dart';
import 'package:thlaby3_save_editor/save/enums/spells/maribel.dart';
import 'package:thlaby3_save_editor/save/enums/spells/meiling.dart';
import 'package:thlaby3_save_editor/save/enums/spells/reimu.dart';
import 'package:thlaby3_save_editor/save/enums/spells/renko.dart';
import 'package:thlaby3_save_editor/spell_analyze.dart';

enum AugmentRange {
  self,
  frontline,
  frontlineMinusSelf,
  allEnemies;
}

/// A common interface for entities that augment a skill's effect, be they other
/// skills or natural augments
abstract interface class SkillAugment {
  /// The skill the augment acts on
  UniqueSkill get baseSkill;

  /// The description of the augment
  String get description;
}

/// A mixin for augments that are inherent to a given skill, meaning they are
/// not a separate, learnable entity, and are only activated based on specific
/// requirements
mixin NaturalAugment implements SkillAugment, ConditionedEffect {}

/// A mixin for augments that are inherent to another natural augment, meaning
/// they are also not a separate, learnable entity, and are activated based on
/// requirements on top of the base augment's requirements
mixin NaturalAugmentChain implements NaturalAugment {
  /// The augment the augment acts on
  List<NaturalAugment> get chainAugments;
}

/// A mixin that provides a skill with a set of natural augment effects that can
/// be triggered without learning any other skills
mixin NaturallyAugmentedSkill on UniqueSkill {
  /// The skill's natural augments that are not tied to a separate learnable
  /// skill. These are always available, and usually have specific requirements
  /// be met to trigger, separate from the skill's main effect
  List<NaturalAugment> get naturalAugments;
}

/// A mixin for augments that require a custom range for their effects
mixin CustomAugmentRange on SkillAugment {
  /// The range to apply to the augment's effects. This overrides the original
  /// skill's range, to make it so for example a single target skill can have a
  /// party-wide augment effect
  AugmentRange get augmentRange;
}

/// A mixin for skills that augment a skill's functionalities
mixin SkillAugmentSkill on UniqueSkill implements SkillAugment {
  static const List<SkillAugmentSkill> values = <SkillAugmentSkill>[
    // Reimu skill augments
    armoredYinYangOrb2,
    youkaiBuster2,
    reimuPrivileges2,
    reimuPrivilegesPerm,
    finalPrayer2,
    // Renko skill augments
    knowledgeStrangeStrings2,
    maryKnight,
    firCldDamage2,
    wndNtrDamage2,
    mysSpiDamage2,
    drkPhyDamage2,
    directDamage2,
    magicDamage2,
    // Maribel skill augments
    abilityUnderstandBoundaries,
    relativePsychologyMastery,
    renkosPartner,
    // Meiling skill augments
    combo2,
    initialQigongGain2,
    initialQigongGain3,
    painToQigong2,
    painToQigong3,
    parSlay2,
    focusedGuard2,
    gatekeepersDuty2,
    jiQigongCulminationTraining,
    // Alice skill augments
    inorganicExpert2,
    mercilessPursuit2,
  ];

  /// The augments that must be already applied when this augment is applied,
  /// usually from skill requirements
  Iterable<SkillAugmentSkill> get requiredAugments =>
      allRequirements.whereType<SkillAugmentSkill>().where(
    (SkillAugmentSkill augment) => augment.baseSkill == baseSkill,
  );

  @override
  String get description => prettyName;
}

/// A mixin for skills that augment another natural augment, effectively
/// replacing it
mixin NaturalAugmentChainSkill on SkillAugmentSkill {
  /// The augment the augment acts on
  NaturalAugment get baseAugment;
}

/// A mixin for skills that augment another augment skill, effectively replacing
/// it
mixin SkillAugmentChainSkill on SkillAugmentSkill {
  /// The augment the augment acts on
  SkillAugmentSkill get baseAugment;
}

/// A mixin for augments that change a spell's attack buff
mixin AttackBuffAugment on SkillAugment implements AttackBuffer {
  /// How much the buff intensity increases by
  @override
  int get atkBuff;
}

/// A mixin for augments that change a spell's defense buff
mixin DefenseBuffAugment on SkillAugment implements DefenseBuffer {
  /// How much the buff intensity increases by
  @override
  int get defBuff;
}

/// A mixin for augments that change a spell's magic buff
mixin MagicBuffAugment on SkillAugment implements MagicBuffer {
  /// How much the buff intensity increases by
  @override
  int get magBuff;
}

/// A mixin for augments that change a spell's mind buff
mixin MindBuffAugment on SkillAugment implements MindBuffer {
  /// How much the buff intensity increases by
  @override
  int get mndBuff;
}

/// A mixin for augments that change a spell's speed buff
mixin SpeedBuffAugment on SkillAugment implements SpeedBuffer {
  /// How much the buff intensity increases by
  @override
  int get spdBuff;
}

/// A mixin for augments that change a spell's accuracy buff
mixin AccuracyBuffAugment on SkillAugment implements AccuracyBuffer {
  /// How much the buff intensity increases by
  @override
  int get accBuff;
}

/// A mixin for augments that change a spell's accuracy buff
mixin EvasionBuffAugment on SkillAugment implements EvasionBuffer {
  /// How much the buff intensity increases by
  @override
  int get evaBuff;
}

/// A mixin for augments that change a spell's permanent attack buff
mixin PermanentAttackBuffAugment on SkillAugment
    implements PermanentAttackBuffer {
  /// How much the buff intensity increases by
  @override
  int get permAtkBuff;

  /// How much the buff cap increases by
  @override
  double get permAtkBuffCap;
}

/// A mixin for augments that change a spell's permanent defense buff
mixin PermanentDefenseBuffAugment on SkillAugment
    implements PermanentDefenseBuffer {
  /// How much the buff intensity increases by
  @override
  int get permDefBuff;

  /// How much the buff cap increases by
  @override
  double get permDefBuffCap;
}

/// A mixin for augments that change a spell's permanent magic buff
mixin PermanentMagicBuffAugment on SkillAugment
    implements PermanentMagicBuffer {
  /// How much the buff intensity increases by
  @override
  int get permMagBuff;

  /// How much the buff cap increases by
  @override
  double get permMagBuffCap;
}

/// A mixin for augments that change a spell's permanent mind buff
mixin PermanentMindBuffAugment on SkillAugment implements PermanentMindBuffer {
  /// How much the buff intensity increases by
  @override
  int get permMndBuff;

  /// How much the buff cap increases by
  @override
  double get permMndBuffCap;
}

/// A mixin for augments that change a spell's permanent speed buff
mixin PermanentSpeedBuffAugment on SkillAugment
    implements PermanentSpeedBuffer {
  /// How much the buff intensity increases by
  @override
  int get permSpdBuff;

  /// How much the buff cap increases by
  @override
  double get permSpdBuffCap;
}

/// A mixin for augments that change a spell's permanent accuracy buff
mixin PermanentAccuracyBuffAugment on SkillAugment
    implements PermanentAccuracyBuffer {
  /// How much the buff intensity increases by
  @override
  int get permAccBuff;

  /// How much the buff cap increases by
  @override
  double get permAccBuffCap;
}

/// A mixin for augments that change a spell's permanent accuracy buff
mixin PermanentEvasionBuffAugment on SkillAugment
    implements PermanentEvasionBuffer {
  /// How much the buff intensity increases by
  @override
  int get permEvaBuff;

  /// How much the buff cap increases by
  @override
  double get permEvaBuffCap;
}

/// A mixin for augments that change a spell's atk buff aimplification
mixin AttackBuffAmplifyAugment on SkillAugment implements AttackBuffAmplifier {
  /// How much an existing atk buff amplification is increased by
  @override
  double get atkBuffMultiplier;
}

/// A mixin for augments that change a spell's def buff aimplification
mixin DefenseBuffAmplifyAugment on SkillAugment
    implements DefenseBuffAmplifier {
  /// How much an existing def buff amplification is increased by
  @override
  double get defBuffMultiplier;
}

/// A mixin for augments that change a spell's mag buff aimplification
mixin MagicBuffAmplifyAugment on SkillAugment implements MagicBuffAmplifier {
  /// How much an existing mag buff amplification is increased by
  @override
  double get magBuffMultiplier;
}

/// A mixin for augments that change a spell's mnd buff aimplification
mixin MindBuffAmplifyAugment on SkillAugment implements MindBuffAmplifier {
  /// How much an existing mnd buff amplification is increased by
  @override
  double get mndBuffMultiplier;
}

/// A mixin for augments that change a spell's spd buff aimplification
mixin SpeedBuffAmplifyAugment on SkillAugment implements SpeedBuffAmplifier {
  /// How much an existing spd buff amplification is increased by
  @override
  double get spdBuffMultiplier;
}

/// A mixin for augments that change a spell's acc buff aimplification
mixin AccuracyBuffAmplifyAugment on SkillAugment
    implements AccuracyBuffAmplifier {
  /// How much an existing acc buff amplification is increased by
  @override
  double get accBuffMultiplier;
}

/// A mixin for augments that change a spell's eva buff aimplification
mixin EvasionBuffAmplifyAugment on SkillAugment
    implements EvasionBuffAmplifier {
  /// How much an existing eva buff amplification is increased by
  @override
  double get evaBuffMultiplier;
}

/// A mixin for augments that change a spell's all buff aimplification
mixin AllBuffAmplifyAugment
    implements
        AttackBuffAmplifyAugment,
        DefenseBuffAmplifyAugment,
        MagicBuffAmplifyAugment,
        MindBuffAmplifyAugment,
        SpeedBuffAmplifyAugment,
        AccuracyBuffAmplifyAugment,
        EvasionBuffAmplifyAugment {}

/// A mixin for augments that change a spell's HP regen buff
mixin HpRegenBuffAugment on SkillAugment implements HpRegenBuffer {
  /// How much the buff intensity increases by
  @override
  double get hpRegen;

  /// How many turns duration increases by
  @override
  int get hpRegenDuration;
}

/// A mixin for augments that change a spell's damage dealt buff
mixin DamageDealtBuffAugment on SkillAugment implements DamageDealtBuffer {
  /// How much the buff intensity increases by
  @override
  double get dmgDealtBuff;

  /// For how many more attacks the buff stays up for
  @override
  int get dmgDealtBuffDuration;
}

/// A mixin for augments that change a spell's damage received buff
mixin DamageReceivedBuffAugment on SkillAugment
    implements DamageReceivedBuffer {
  /// How much the buff intensity increases by
  @override
  double get dmgReceivedBuff;

  /// For how many more attacks the buff stays up for
  @override
  int get dmgReceivedBuffDuration;
}

/// A mixin for augments that change a spell's atb increase buff
mixin AtbIncreaseAugment on SkillAugment implements AtbIncreaser {
  /// The amount ATB is further increased by
  @override
  int get atbIncrease;
}

/// A mixin for augments that change a spell's atb percent decrease effect
mixin PercentAtbDecreaseAugment on SkillAugment implements PercentAtbDecreaser {
  /// The amount ATB multilicand is increased by (base multiplicand is 1)
  @override
  double get atbDecreaseFactor;
}

/// A mixin for augments that change a skill's paralysis infliction
mixin ParalysisAugment on SkillAugment implements ParalysisInflictor {
  /// How much the ailment duration increases by
  @override
  int get parDuration;

  /// How much the ailment chance increases by
  @override
  double get parChance;
}

/// A mixin for augments that change a skill's heavy infliction
mixin HeavyAugment on SkillAugment implements HeavyInflictor {
  /// How much the ailment duration increases by
  @override
  int get hvyDuration;

  /// How much the ailment chance increases by
  @override
  double get hvyChance;
}

/// A mixin for augments that change a skill's silence infliction
mixin SilenceAugment on SkillAugment implements SilenceInflictor {
  /// How much the ailment duration increases by
  @override
  int get silDuration;

  /// How much the ailment chance increases by
  @override
  double get silChance;
}

/// A mixin for augments that change a skill's terror infliction
mixin TerrorAugment on SkillAugment implements TerrorInflictor {
  /// How much the ailment duration increases by
  @override
  int get trrDuration;

  /// How much the ailment chance increases by
  @override
  double get trrChance;
}

/// A mixin for augments that change a skill's shock infliction
mixin ShockAugment on SkillAugment implements ShockInflictor {
  /// How much the ailment chance increases by
  @override
  double get shkChance;
}

/// A mixin for augments that change a skill's death infliction
mixin DeathAugment on SkillAugment implements DeathInflictor {
  /// How much the ailment chance increases by
  @override
  double get dthChance;
}

/// A mixin for augments that change a skill's paralysis infliction
/// multiplicatively
mixin ParalysisMultiplierAugment on SkillAugment {
  /// How much the ailment duration is multiplied by
  double get parDurationMult;

  /// How much the ailment chance is multiplied by
  double get parChanceMult;
}

/// A mixin for augments that change a skill's heavy infliction
/// multiplicatively
mixin HeavyMultiplierAugment on SkillAugment {
  /// How much the ailment duration is multiplied by
  double get hvyDurationMult;

  /// How much the ailment chance is multiplied by
  double get hvyChanceMult;
}

/// A mixin for augments that change a skill's silence infliction
/// multiplicatively
mixin SilenceMultiplierAugment on SkillAugment {
  /// How much the ailment duration is multiplied by
  double get silDurationMult;

  /// How much the ailment chance is multiplied by
  double get silChanceMult;
}

/// A mixin for augments that change a skill's shock infliction
/// multiplicatively
mixin ShockMultiplierAugment on SkillAugment {
  /// How much the ailment chance is multiplied by
  double get shkChanceMult;
}

/// A mixin for augments that add a poison cleansing effect to a skill
mixin PoisonCleanserAugment on SkillAugment implements PoisonCleanser {}

/// A mixin for augments that add a paralysis cleansing effect to a skill
mixin ParalysisCleanserAugment on SkillAugment implements ParalysisCleanser {}

/// A mixin for augments that add a heavy cleansing effect to a skill
mixin HeavyCleanserAugment on SkillAugment implements HeavyCleanser {}

/// A mixin for augments that add a silence cleansing effect to a skill
mixin SilenceCleanserAugment on SkillAugment implements SilenceCleanser {}

/// A mixin for augments that add a terror cleansing effect to a skill
mixin TerrorCleanserAugment on SkillAugment implements TerrorCleanser {}

/// A mixin for augments that add an attack debuff cleansing effect to a skill
mixin AttackDebuffCleanserAugment on SkillAugment
    implements AttackDebuffCleanser {}

/// A mixin for augments that add a defense debuff cleansing effect to a skill
mixin DefenseDebuffCleanserAugment on SkillAugment
    implements DefenseDebuffCleanser {}

/// A mixin for augments that add a magic debuff cleansing effect to a skill
mixin MagicDebuffCleanserAugment on SkillAugment
    implements MagicDebuffCleanser {}

/// A mixin for augments that add a mind debuff cleansing effect to a skill
mixin MindDebuffCleanserAugment on SkillAugment implements MindDebuffCleanser {}

/// A mixin for augments that add a speed debuff cleansing effect to a skill
mixin SpeedDebuffCleanserAugment on SkillAugment
    implements SpeedDebuffCleanser {}

/// A mixin for augments that add an accuracy debuff cleansing effect to a skill
mixin AccuracyDebuffCleanserAugment on SkillAugment
    implements AccuracyDebuffCleanser {}

/// A mixin for augments that add an evasion debuff cleansing effect to a skill
mixin EvasionDebuffCleanserAugment on SkillAugment
    implements EvasionDebuffCleanser {}

/// A mixin for augments that add an all debuff cleansing effect to a skill
mixin AllDebuffCleanserAugment on SkillAugment
    implements
        AttackDebuffCleanserAugment,
        DefenseDebuffCleanserAugment,
        MagicDebuffCleanserAugment,
        MindDebuffCleanserAugment,
        SpeedDebuffCleanserAugment,
        AccuracyDebuffCleanserAugment,
        EvasionDebuffCleanserAugment,
        AllDebuffCleanser {}

mixin ConditionalDamageEnhancerAugment on SkillAugment
    implements ConditionalDamageEnhancer {
  bool _baseValidReport(SkillReport report) =>
      baseSkill is! ConditionalDamageEnhancer ||
      (baseSkill as ConditionalDamageEnhancer).checkValidReport(report);

  @override
  bool checkValidReport(SkillReport report) =>
      !report.requirements.contains(baseSkill.prettyName) &&
      _baseValidReport(report);
}

/// A mixin for augments that change a element multiplier enhancer's
/// multiplicand
mixin ConditionalPowEnhancerAugment
    on SkillAugment, ConditionalDamageEnhancerAugment
    implements ConditionalPowEnhancer {
  /// How much the pow multiplicand is increased by
  @override
  double get powMultiply;
}

/// A mixin for augments that change a element multiplier enhancer's
/// multiplicand
mixin ConditionalMultiplierEnhancerAugment
    on SkillAugment, ConditionalDamageEnhancerAugment
    implements ConditionalMultiplierEnhancer {
  /// How much the multiplier multiplicand is increased by
  @override
  double get multiplierMultiply;
}

/// A mixin for augments that change an element protector's protection
mixin ElementProtectionAugment on SkillAugment implements ElementProtector {
  @override
  ElementProtectorSkill get baseSkill;

  /// How much damage reduction will be increased by
  @override
  double get protection;
}

/// A mixin for augments that change a race slay's damage boost
mixin RaceSlayAugment on SkillAugment implements RaceSlayer {
  @override
  RaceSlayerSkill get baseSkill;

  /// How much damage boost will be increased by
  @override
  double get slayBonus;
}

/// A mixin for augments that change a ko reaction's effect
mixin KoReactionAugment on SkillAugment implements KoReactioner {
  @override
  KoReactionerSkill get baseSkill;
}

/// A mixin for augments that change a focus reaction's effect
mixin FocusReactionAugment on SkillAugment implements FocusReactioner {
  @override
  FocusReactionerSkill get baseSkill;
}

/// A mixin for augments that change a percent heal skill's potency
mixin PercentHealAugment on SkillAugment implements PercentHealer {
  /// How much the heal percent will be increased by
  @override
  double get healPercent;
}

/// Changes the amount of TP consumed by the base skill.
mixin TpConsumeAugment on SkillAugment implements TpConsumer {
  /// Amount added to the base TP cost.
  @override
  int get tpConsumed;
}

/// A mixin for augments that change a percent MP heal skill's potency
mixin PercentMpHealAugment on SkillAugment implements PercentMpHealer {
  /// How much the heal percent will be increased by
  @override
  double get mpHealPercent;
}

/// A mixin for augents that change a global poison resistance stat increase
mixin PoisonResIncreaseAugment on SkillAugment implements PoisonResIncreaser {
  /// How much the stat increase increases by
  @override
  int get psnIncrease;
}

/// A mixin for augents that change a global paralysis resistance stat increase
mixin ParalysisResIncreaseAugment on SkillAugment
    implements ParalysisResIncreaser {
  /// How much the stat increase increases by
  @override
  int get parIncrease;
}

/// A mixin for augents that change a global heavy resistance stat increase
mixin HeavyResIncreaseAugment on SkillAugment implements HeavyResIncreaser {
  /// How much the stat increase increases by
  @override
  int get hvyIncrease;
}

/// A mixin for augents that change a global shock resistance stat increase
mixin ShockResIncreaseAugment on SkillAugment implements ShockResIncreaser {
  /// How much the stat increase increases by
  @override
  int get shkIncrease;
}

/// A mixin for augents that change a global terror resistance stat increase
mixin TerrorResIncreaseAugment on SkillAugment implements TerrorResIncreaser {
  /// How much the stat increase increases by
  @override
  int get trrIncrease;
}

/// A mixin for augents that change a global silence resistance stat increase
mixin SilenceResIncreaseAugment on SkillAugment implements SilenceResIncreaser {
  /// How much the stat increase increases by
  @override
  int get silIncrease;
}

/// A mixin for augents that change a global death resistance stat increase
mixin DeathResIncreaseAugment on SkillAugment implements DeathResIncreaser {
  /// How much the stat increase increases by
  @override
  int get dthIncrease;
}

/// A mixin for augents that change a global debuff resistance stat increase
mixin DebuffResIncreaseAugment on SkillAugment implements DebuffResIncreaser {
  /// How much the stat increase increases by
  @override
  int get dbfIncrease;
}

/// A mixin for skills that provide a global percent-based damage reduction
mixin PercentDamageReduceAugment on SkillAugment
    implements PercentDamageReducer {
  /// How much more percent of damage to block
  @override
  double get dmgReducedPercent;
}

/// A mixin for skills that provide a global attack stat increase
mixin AttackIncreaseAugment on SkillAugment implements AttackIncreaser {
  /// How much the stat increase is increased by
  @override
  int get atkIncrease;
}

/// A mixin for skills that provide a global defense stat increase
mixin DefenseIncreaseAugment on SkillAugment implements DefenseIncreaser {
  /// How much the stat increase is increased by
  @override
  int get defIncrease;
}

/// A mixin for skills that provide a global magic stat increase
mixin MagicIncreaseAugment on SkillAugment implements MagicIncreaser {
  /// How much the stat increase is increased by
  @override
  int get magIncrease;
}

/// A mixin for skills that provide a global mind stat increase
mixin MindIncreaseAugment on SkillAugment implements MindIncreaser {
  /// How much the stat increase is increased by
  @override
  int get mndIncrease;
}

/// A mixin for skills that provide a global speed stat increase
mixin SpeedIncreaseAugment on SkillAugment implements SpeedIncreaser {
  /// How much the stat increase is increased by
  @override
  int get spdIncrease;
}

/// A mixin for skills that provide a global accuracy stat increase
mixin AccuracyIncreaseAugment on SkillAugment implements AccuracyIncreaser {
  /// How much the stat increase is increased by
  @override
  int get accIncrease;
}

/// A mixin for skills that provide a global evasion stat increase
mixin EvasionIncreaseAugment on SkillAugment implements EvasionIncreaser {
  /// How much the stat increase is increased by
  @override
  int get evaIncrease;
}

/// A mixin for skills that provide a buff for every stat
mixin AllIncreaseAugment on SkillAugment
    implements
        AttackIncreaseAugment,
        DefenseIncreaseAugment,
        MagicIncreaseAugment,
        MindIncreaseAugment,
        SpeedIncreaseAugment,
        AccuracyIncreaseAugment,
        EvasionIncreaseAugment {}

/// A mixin for skills that provide a turn count increase
mixin TurnCountIncreaseAugment on SkillAugment implements TurnCountIncrease {
  /// How much the turn count increase increases by
  @override
  int get turnCountIncrease;
}

mixin StackCountIncreaseAugment on SkillAugment implements StackCountIncreaser {
  /// How much the stack count increase is increased by
  @override
  int get stackCountIncrease;
}
