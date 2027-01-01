# Running the matcher

**Audience:** Operators of an installation.

This page explains when the matcher runs, how to start it by hand and what happens to decisions when an import is processed
again. The rules for a link are in [Matching](matching.md).

## When the matcher runs

The matcher runs in the background:

- after an import of ED visits or allocations,
- after such an import was deleted or processed again.

Each run covers only the affected days. It fills gaps, but never moves an existing link to another partner. Open proposals
are calculated again on every run, except those marked ["previously confirmed"](#carry-over-on-reprocess). If a visit would
fit better elsewhere, the review can suggest a [swap](match-review.md#swap-proposals), and a person decides.

**Run it by hand**, for example for past months after a new snapshot was activated or a threshold was changed:

```bash
php bin/console app:encounter:match --hospital=<id> --from=2026-10-01 --to=2026-10-31 --apply
```

Without `--apply` the command only shows what it would cover. Without `--to` it runs up to yesterday. It prints counts, no
cases.

## Test other rules

Before you change a threshold or activate a snapshot, you can calculate the effect without changing anything:

```bash
php bin/console app:encounter:evaluate-matcher --hospital=<id> --from=2026-10-01 --to=2026-10-31
```

The command matches the period again as if there were no links yet, writes nothing and prints counts only. It compares the
result with the verdicts of the [match validation](match-validation.md) and shows the effect of the plausibility bonus.

| Option | Changes |
|---|---|
| `--auto-accept`, `--proposal` | the thresholds |
| `--points=time.near=1` | the points of one feature, can be repeated |
| `--no-match-points` | the weight of "no match" |
| `--weights=1.0.0` | the matcher version to start from |
| `--snapshot=<id>` or `--snapshot=none` | the plausibility snapshot, also a draft |
| `--truth=<file>` | compares with the known result of generated test data instead of the verdicts |

Thresholds can then be changed in the [configuration](configuration.md). New points need a new matcher version in the code.

## Matcher versions

The points form a version, and every pair stores the version that scored it. The current version is `1.2.0`. Older versions
stay in the code, so that old links can be explained and results can be compared:

| Version | Difference |
|---|---|
| `1.0.0` | First set of points, set by judgement |
| `1.1.0` | Time slightly off: +3 instead of +2. Different gender: −2 instead of −4 |
| `1.2.0` | Ambulance with an announced physician: +1 instead of −1. New: plausibility bonus in pass 2 |

A new version or a new snapshot does not change existing links or decisions. Open proposals and cases without a link get
the new rules with the next run that covers them. The measurements behind the changes are in
[ADR 001](decisions/001-encounter-allocation-matching.md#matcher-versions).

## Carry-over on reprocess

When an import is processed again, its old data is replaced. The decisions of the reviewers are kept, as
[ADR 004](decisions/004-carry-over-of-match-decisions-on-reprocess.md) explains. Only deleting an import removes them.

**Allocations.** Before the old allocations are removed, the plugin saves the confirmed and rejected pairs and the entries of
the match validation. After a successful run it gives them to the new allocation with the same content: hospital, case
number (as a hash), times, age, gender, urgency, speciality, department, assignment, dispatch area and indication. Person,
time, score and matcher version of a decision stay as they were. Automatic links are not saved, the matcher creates them
again. The same happens when the application removes duplicate allocations.

Each saved entry has one of three results:

- **restored**
- **dropped:** the allocation or visit no longer exists, or one side was linked or decided differently in the meantime
- **ambiguous:** several allocations or saved links fit

If the run fails, the saved decisions wait for the next successful one, by default for 90 days.

**ED visits.** A visit can change so much that it counts as a new one, for example when its admission time is added later. If it
is clearly the same case, a confirmed link becomes a proposal marked "previously confirmed". It keeps the person and the
time of the decision. The allocation and the visit stay reserved until a person decides again, but the pair does not count
as linked. Rejected pairs are dropped.

The detail page of the import shows the counts to everybody who may review the matches of the hospital.
