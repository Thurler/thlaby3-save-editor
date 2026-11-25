// ignore_for_file: avoid_print, unreachable_from_main

import 'dart:math';

import 'package:thlaby3_save_editor/save/enums/character.dart';
import 'package:thlaby3_save_editor/save/enums/element.dart';
import 'package:thlaby3_save_editor/save/enums/skills/skill_augment.dart';
import 'package:thlaby3_save_editor/save/enums/skills/stack_count.dart';
import 'package:thlaby3_save_editor/save/enums/skills/unique.dart';
import 'package:thlaby3_save_editor/spell_analyze.dart';

void main() {
  int level = 1;
  int maxLevel = 1000;
  Character character = Character.meiling;
  AttackerStats attacker = AttackerStats.fromCharacter(
    character,
    level,
  ).withBonuses(
    levelbonus: const AttackerStats.zero(),
    library: const AttackerStats.zero(),
    equip1: const AttackerStats.zero(),
    equip2: const AttackerStats.zero(),
    equip3: const AttackerStats.zero(),
  );
  attacker = attacker.withMultipliers(
    <AttackerStats>[
      // Character buffs
      const AttackerStats(
        atk: Stat(0),
        def: Stat(0),
        mag: Stat(0),
        mnd: Stat(0),
        spd: Stat(0),
        acc: Stat(0),
      ),
    ],
  );
  DefenderStats defender = const DefenderStats(
    // atk: 109
    def: 99,
    // mag: 59
    mnd: 9,
    // acc: 99
    eva: 0,
    fir: 59,
    cld: 339,
    wnd: 169,
    ntr: 169,
    mys: 139,
    spi: 139,
    drk: 69,
    phy: 79,
    voi: 100,
  );
  Map<String, double> damageBuffIncreases = <String, double>{};
  Map<UniqueSkill, List<SkillReport>> reportsBySkill = makeReports(
    character,
    applyDamageDealtBuffs: false,
    userDamageBuffIncreases: damageBuffIncreases,
    level: maxLevel,
    userStackCaps: <StackType, int>{
      StackType.turns: 3,
      StackType.synergyCount: 0,
      StackType.targetBuffs: 100,
      StackType.targetDebuffs: 50,
      StackType.missingHp: 50,
    },
  );
  Map<UniqueSkill, DamageSpellData> damageReportBySkill =
      <UniqueSkill, DamageSpellData>{};
  for (UniqueSkill skill in reportsBySkill.keys) {
    List<SkillReport> reports = reportsBySkill[skill]!;
    DamageSpellData data = DamageSpellData(reports);
    if (data.reports.isNotEmpty) {
      damageReportBySkill[skill] = data;
    }
  }
  printSkills(damageReportBySkill, attacker, defender, showCompleteData: true);
  printSkills(damageReportBySkill, attacker, defender);
  for (MapEntry<String, double> increase in damageBuffIncreases.entries) {
    print('+ ${increase.key}: ${increase.value}\n');
    //printSkills(
    //  damageReportBySkill,
    //  attacker,
    //  defender,
    //  damageIncrease: increase,
    //);
  }
}

void printSkills(
  Map<UniqueSkill, DamageSpellData> damageReportBySkill,
  AttackerStats attacker,
  DefenderStats defender, {
  MapEntry<String, double>? damageIncrease,
  bool showCompleteData = false,
}) {
  for (UniqueSkill skill in damageReportBySkill.keys) {
    print('> ${skill.prettyName}');
    DamageSpellData data = damageReportBySkill[skill]!;
    if (damageIncrease != null) {
      data =
          data.withDamageBuffIncrease(damageIncrease.key, damageIncrease.value);
    }
    List<DamageAnalysis> outcomes = data.analyzeDamage(attacker, defender);
    outcomes.sort();
    if (showCompleteData) {
      printOutcomes(outcomes);
    } else {
      print('${outcomes.last.damage} ~ ${outcomes.first.damage}');
    }
    print('');
  }
}

void printOutcomes(
  List<DamageAnalysis> outcomes, {
  bool includeRequirements = true,
}) {
  DamageAnalysis? previous;
  for (DamageAnalysis outcome in outcomes) {
    if (previous != null && previous.compareTo(outcome) == 0) {
      continue;
    }
    previous = outcome;
    print(
      '${outcome.damage} '
      '(${outcome.hitChancePercent.toStringAsFixed(1)}%) | '
      '${outcome.printStackCounts}'
      '${includeRequirements ? outcome.printAugmentsAndRequirements() : ''}',
    );
  }
}

class Stat {
  final int value;

  const Stat(this.value);

  Stat.fromLevel(double base, int level) :
    value = ((level + 4) * base + 4).floor();

  Stat withBonuses(
    Stat levelbonus,
    Stat library,
    Stat equip1,
    Stat equip2,
    Stat equip3,
  ) {
    Stat multiplier =
        equip1 + equip2 + equip3 + (levelbonus * 2) + (library * 2);
    return this * (1 + (multiplier / 100));
  }

  Stat operator +(Stat other) => Stat(value + other.value);

  Stat operator *(dynamic other) {
    num otherValue = switch (other) {
      Stat() => other.value,
      num() => other,
      _ => 0,
    };
    return Stat((value * otherValue).floor());
  }

  double operator /(int other) => value / other;
}

class SpdStat extends Stat {
  const SpdStat(super.value);

  SpdStat.fromLevel(double base, int level) :
    super(((level + 10) * 10 * base / 32).floor());
}

class AttackerStats {
  final Stat atk;
  final Stat def;
  final Stat mag;
  final Stat mnd;
  final Stat spd;
  final Stat acc;

  const AttackerStats({
    required this.atk,
    required this.def,
    required this.mag,
    required this.mnd,
    required this.spd,
    required this.acc,
  });

  const AttackerStats.zero() :
    atk = const Stat(0),
    def = const Stat(0),
    mag = const Stat(0),
    mnd = const Stat(0),
    spd = const Stat(0),
    acc = const Stat(0);

  AttackerStats.fromCharacter(Character character, int level) :
    atk = Stat.fromLevel(character.baseStats.atk, level),
    def = Stat.fromLevel(character.baseStats.def, level),
    mag = Stat.fromLevel(character.baseStats.mag, level),
    mnd = Stat.fromLevel(character.baseStats.mnd, level),
    spd = SpdStat.fromLevel(character.baseStats.spd, level),
    acc = Stat(character.baseStats.acc);

  AttackerStats withBonuses({
    required AttackerStats levelbonus,
    required AttackerStats library,
    required AttackerStats equip1,
    required AttackerStats equip2,
    required AttackerStats equip3,
  }) {
    return AttackerStats(
      atk: atk.withBonuses(
        levelbonus.atk,
        library.atk,
        equip1.atk,
        equip2.atk,
        equip3.atk,
      ),
      def: def.withBonuses(
        levelbonus.def,
        library.def,
        equip1.def,
        equip2.def,
        equip3.def,
      ),
      mag: mag.withBonuses(
        levelbonus.mag,
        library.mag,
        equip1.mag,
        equip2.mag,
        equip3.mag,
      ),
      mnd: mnd.withBonuses(
        levelbonus.mnd,
        library.mnd,
        equip1.mnd,
        equip2.mnd,
        equip3.mnd,
      ),
      spd: spd.withBonuses(
        levelbonus.spd,
        library.spd,
        equip1.spd,
        equip2.spd,
        equip3.spd,
      ),
      acc: acc.withBonuses(
        levelbonus.acc,
        library.acc,
        equip1.acc,
        equip2.acc,
        equip3.acc,
      ),
    );
  }

  AttackerStats withMultiplier(AttackerStats multiplier) => AttackerStats(
    atk: atk * (1 + multiplier.atk / 100),
    def: def * (1 + multiplier.def / 100),
    mag: mag * (1 + multiplier.mag / 100),
    mnd: mnd * (1 + multiplier.mnd / 100),
    spd: spd * (1 + multiplier.spd / 100),
    acc: acc * (1 + multiplier.acc / 100),
  );

  AttackerStats withMultipliers(List<AttackerStats> multipliers) =>
      multipliers.fold(
    this,
    (AttackerStats result, AttackerStats multiplier) =>
        result.withMultiplier(multiplier),
  );
}

class DefenderStats {
  final int def;
  final int mnd;
  final int eva;
  final int fir;
  final int cld;
  final int wnd;
  final int ntr;
  final int mys;
  final int spi;
  final int drk;
  final int phy;
  final int voi;

  const DefenderStats({
    required this.def,
    required this.mnd,
    required this.eva,
    required this.fir,
    required this.cld,
    required this.wnd,
    required this.ntr,
    required this.mys,
    required this.spi,
    required this.drk,
    required this.phy,
    required this.voi,
  });
}

class DamageAnalysis implements Comparable<DamageAnalysis> {
  late final int damage;

  late final double hitChancePercent;

  final List<SkillAugment> augments;

  final List<String> requirements;

  final Iterable<MapEntry<StackType, int>> stackCounts;

  DamageAnalysis(
    SkillReport report,
    AttackerStats attacker,
    DefenderStats defender,
  ) :
    augments = report.augments,
    requirements = report.requirements,
    stackCounts = report.nonZeroStackCounts {
    int hit = attacker.acc.value + report.accModifier;
    int dodge = defender.eva;
    hitChancePercent = min(100, (hit * 100) / (dodge + 100));
    if (hitChancePercent <= 0) {
      damage = 0;
      return;
    }
    double offense = attacker.atk.value * (report.damage.atkFactor / 100);
    offense += attacker.mag.value * (report.damage.magFactor / 100);
    offense += attacker.def.value * (report.damage.defFactor / 100);
    offense += attacker.mnd.value * (report.damage.mndFactor / 100);
    offense += attacker.spd.value * (report.damage.spdFactor / 100);
    double defense = defender.def * (report.damage.defGuard / 100);
    defense += defender.mnd * (report.damage.mndGuard / 100);
    double raw = offense - defense;
    if (raw <= 0) {
      damage = 0;
      return;
    }
    double base = raw * (report.damage.multiplier / 100);
    int affinity = 100;
    for (Element element in report.elements) {
      int elementValue = switch (element) {
        Element.fir => defender.fir,
        Element.cld => defender.cld,
        Element.wnd => defender.wnd,
        Element.ntr => defender.ntr,
        Element.mys => defender.mys,
        Element.spi => defender.spi,
        Element.drk => defender.drk,
        Element.phy => defender.phy,
        Element.voi => defender.voi,
      };
      if (elementValue < affinity) {
        affinity = elementValue;
      }
    }
    damage = (base * (100 / affinity)).floor();
  }

  @override
  int compareTo(DamageAnalysis other) {
    int damageComp = damage.compareTo(other.damage);
    if (damageComp != 0) {
      return -damageComp;
    }
    return -hitChancePercent.compareTo(other.hitChancePercent);
  }

  String _augmentsToString() => augments.isEmpty
    ? ''
    : '\n  - AUGMENTS:\n${augments.map(
        (SkillAugment a) => '    - ${a.description}',
      ).toSet().join('\n')}';

  String _requirementsToString() => requirements.isEmpty
    ? ''
    : '\n  - REQUIREMENTS / SIDE EFFECTS:\n${requirements.map(
        (String requirement) => '    - $requirement',
      ).toSet().join('\n')}';

  String printAugmentsAndRequirements() =>
      '${_augmentsToString()}${_requirementsToString()}';

  String _stackString(MapEntry<StackType, int> entry) =>
      '${entry.key.reportChar}: ${entry.value.toString().padLeft(2, '0')}';

  String get printStackCounts =>
      stackCounts.isNotEmpty ? stackCounts.map(_stackString).join(' ') : '----';
}

class DamageSpellData {
  final List<SkillReport> reports;

  DamageSpellData(List<SkillReport> allReports) :
    reports = allReports.where(
      (SkillReport report) =>
          report.damage.power > 0 &&
          report.hasValidStackAssociation(report.damage),
    ).toList();

  List<DamageAnalysis> analyzeDamage(
    AttackerStats attacker,
    DefenderStats defender,
  ) {
    return reports.map(
      (SkillReport report) => DamageAnalysis(report, attacker, defender),
    ).toList();
  }

  DamageSpellData withDamageBuffIncrease(String description, double value) {
    return DamageSpellData(
      reports.map(
        (SkillReport report) =>
            report.augmentForDamageDealt(value, description),
      ).nonNulls.toList(),
    );
  }
}
