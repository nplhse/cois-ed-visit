# Matching for developers

The rules are in [Matching](../matching.md), the runs in [Running the matcher](../matching-runs.md).

| Part | Where |
|---|---|
| Points and versions | `MatchWeights`, `FeatureScorer` |
| Passes, competition, conflicts | `MatchPlanner` (no database access) |
| Run with lock and transaction | `EncounterMatcher` |
| Bonus | `PlausibilityLookup` |
| Carry-over | `MatchDecisionSnapshot`, `MatchDecisionRestorer` |

**Runs.** A run holds the lock of the hospital that review and import use too, and writes everything in one transaction. An
automatic link is also written as the assignment of the encounter. Times are compared as local time, to the minute.

`MatchEncountersMessage` starts a run on the queue `low`:

| Trigger | Days covered |
|---|---|
| Import of new visits | days of the visits, plus one day before and after |
| Import of allocations, if the hospital has encounter data | arrival days of the allocations |
| Deletion of an import, or reprocess of an import of visits | arrival days of its allocations and days around its visits; starts after 30 seconds, when the deletion is committed |
| Restored decisions | arrival days of the allocations concerned, after the restore |

**Table `encounter_match`.** One row per pair, with status, score, points per feature, pass, matcher version, time difference,
snapshot, and person and time of a manual decision. Unique indexes allow one effective link per allocation and per
visit. The row is deleted with its allocation, visit or hospital. What happens to the person when an account is removed is
described in [Personal data](../personal-data.md).

**Tables `encounter_match_carry_over…`.** They hold the saved decisions, one row per import with its items. Each restore is
written to the audit log as `encounter.match.carried_over`.
