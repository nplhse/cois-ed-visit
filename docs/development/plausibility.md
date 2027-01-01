# Plausibility for developers

What the table does is described in [Plausibility table](../plausibility.md), the calculation in
[Learning the plausibility table](../plausibility-learning.md).

| Part | Where |
|---|---|
| Lookup for the matcher | `PlausibilityLookup`, `PlausibilityTable` |
| Editing areas, building the draft | `PlausibilityCuration`, `PlausibilitySnapshotBuilder` |
| Activating, retiring, deleting | `PlausibilitySnapshots` |
| Learning | `PlausibilityLearner`, `PlausibilityLearningQuery`, `PlausibilityEstimator` |
| Report of a learned draft | `PlausibilityLearningReport` |

**Access.** The pages under `/tools/encounter-plausibility` need `ROLE_ENCOUNTER_CATALOG_REVIEWER` and `ROLE_ENCOUNTER_BETA`.

**Lookup.** A merged or alias diagram code is first resolved to its current code. Then the entry of the exact PZC applies if it
has enough observations, otherwise the entry of the problem area, otherwise 0.

## Tables

| Table | Content |
|---|---|
| `encounter_plausibility_area` | Problem areas with German and English name |
| `encounter_plausibility_area_code` | PZC codes of an area, each PZC only once |
| `encounter_plausibility_area_diagram` | Diagrams of an area with 0 to 3 points |
| `encounter_plausibility_snapshot` | Snapshots with status, origin (`seed` or `learned`), and period, parameters and report of a learned one |
| `encounter_plausibility_snapshot_code` | PZC codes of the areas as they were when the snapshot was built |
| `encounter_plausibility_cell` | Points and counts per PZC or area and diagram, with their source (`curated` or `learned`) |

The first three tables are edited in the app, the others are built from them. A snapshot has its own copy of the areas, so
editing an area never changes an active snapshot. Active and retired snapshots cannot be changed or deleted. A partial
unique index allows one active snapshot. The column for an MTS indicator is reserved and not used yet.

## Good to know

- Saving an area and building the draft again happen in one transaction.
- A provisional diagram that is used by a problem area cannot be merged into another one.
- Audit intents: `encounter.plausibility.area_*`, `encounter.plausibility.snapshot_*` and, for the learning job,
  `encounter.plausibility.snapshot_learned`.
- Loading the development fixtures keeps the problem areas, deletes all snapshots and builds a new draft. No snapshot is
  active afterwards.
