# 30. Contracts on domain rules, checked by pur (advisory)

Status: accepted

## Context

Some of Visado's rules depend on an order or a mapping that a test checks only for the cases someone wrote down: `AccessStatus` is declared easiest first and `isReachable` has to agree with that order, `group` must never leave `home` in the counts, and comparing stays by `approximateDays` only works if every period unit is longer than the one before. [pur](https://pub.dev/packages/pur) reads `/// @ensures` lines above a Dart declaration and checks every possible input, with no runtime code. It is new (first release December 23, 2026, one publisher) and covers a small part of Dart: `int`, `bool` and same-file enums, switches over them, comparisons and `+`/`-`. It does not read the `.index` of a named value, an enum declared in another file, fields of freezed classes, strings, doubles, dates or loops. The Flutter template adopted it the same way (template ADR 0028).

## Decision

pur 0.20.0 is a dev dependency, pinned to the exact version. Contracts go on small rules in `lib/features/*/domain`:

- `AccessStatus.group` never returns `home`, and returns every other status unchanged.
- `AccessStatus.isReachable` is true exactly for the statuses before `embassy` (index 5).
- `PeriodUnit.approximateDays` is at least 1 and strictly increasing from days to years (`@increasing`). `CalendarPeriod.approximateDays` multiplies by it instead of repeating the numbers.

The `contracts` job in `ci.yml` runs `tool/check_contracts.sh`, which runs `dart run pur --require-contracts lib/features`, prints the report, copies it to the job summary and turns each finding into a warning on its line. The step never fails. pur's build_runner builder, which would fail code generation on a broken contract, is turned off in `build.yaml`. No external solver (Z3, cvc5) is installed.

## Consequences

Reordering `AccessStatus`, adding a status in the wrong place or changing a unit's length shows up as a warning with a counterexample, without blocking anything if pur is wrong. `VisaType.status` maps to an enum in another file, so pur cannot check that a data rule never yields `home`, `covered`, `noData` or `notSet`; tests cover it. The services under `visa_map/domain/services` work on lists, maps and dates and stay covered by tests only. To make contracts blocking later: drop `continue-on-error`, exit with pur's status, commit `pur.lock` and add `--check-lock`.
