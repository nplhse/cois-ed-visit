# Matching

An allocation tells which patient was announced to the hospital. An ED visit tells what happened there. Both come from
different systems and share no common number, so the plugin compares their features and links the pairs that belong
together. This page explains the rules. Terms such as allocation, PZC and encounter are explained in the
[list of terms](decisions/README.md#terms), the reasons for the rules in
[ADR 001](decisions/001-encounter-allocation-matching.md).

How to run the matcher, and what happens when an import is processed again: [Running the matcher](matching-runs.md). Classes
and tables: [Matching for developers](development/matching.md).

## At a glance

- Only visits and allocations of the same hospital are compared.
- Every possible pair gets a score between 0 and 1. It describes how well the two agree. It is a ranking, not a
  probability.
- The score decides what happens:

| Score | Status | Meaning |
|---|---|---|
| 0.90 or more | `auto_accepted` | Linked automatically. The link stays recognisable as automatic |
| 0.50 to below 0.90 | `proposed` | Waits for a person in the [match review](match-review.md) |
| below 0.50 | not stored | No link |

- A person can confirm or reject a pair (`confirmed`, `rejected`). The matcher never changes such a decision.
- One allocation has at most one linked visit, and one visit at most one linked allocation.

## How a link is found

The matcher works in two passes. The second one only looks at what the first one left open.

| | Pass 1 | Pass 2 |
|---|---|---|
| Visits | Arrival by emergency medical services (EMS) | All arrival routes |
| Time of the visit compared with the expected arrival | 20 minutes before to 45 minutes after | 30 minutes before to 90 minutes after |
| Age difference | up to 2 years | up to 5 years |
| [Plausibility bonus](#plausibility-bonus) | no | yes |

The time of the visit is the documented admission to the ED. If it is missing, the first contact of the initial
assessment is used instead, and the pair is marked accordingly.

**Score.** All visits that fit an allocation compete with each other and with the option "no match". A visit with *p*
points has the weight 2<sup>p</sup>, "no match" has the weight 2<sup>4</sup>. The score of a visit is its share of the
total weight. Two visits that fit equally well therefore both get a low score.

**Conflict.** If two allocations reach 0.90 for the same visit in the same pass, neither is linked. Both become proposals
marked as a conflict, and a person decides.

The thresholds, time windows and age limits above are the defaults, see [Configuration](configuration.md).

## Points

| Feature | Points |
|---|---|
| Time of the visit minus expected arrival | −5 to +15 min: +4<br>−20 to −6 or +16 to +30 min: +3<br>+31 to +45 min: 0<br>otherwise: −2 |
| Gender | equal: +2<br>male and female: −2<br>diverse or unknown on one side: 0 |
| Age difference | none: +2<br>1 year: +1<br>2 years: 0<br>more: −2 |
| Arrival route of the visit | EMS: +1<br>unknown: 0<br>self-presenter: −2 |
| Physician announced in the allocation | arrival with the physician vehicle: +2<br>arrival by ambulance: +1<br>arrival by patient transport: −1 |
| No physician announced | arrival with the physician vehicle: −1<br>otherwise: 0 |
| Work accident | on both sides: +2<br>on one side only: −1<br>on neither: 0 |
| [Plausibility bonus](#plausibility-bonus), pass 2 only | 0 to +3 |

An ambulance with an announced physician counts as agreement, because the physician often comes in a separate vehicle.

The triage category, the triage indicator and the admitting department are not used. They are compared with the
allocation in the analyses, and using them for the link would distort that comparison. Whether the points work well is
measured with the [match validation](match-validation.md).

## Plausibility bonus

In pass 2 a pair gets up to 3 extra points when the reason for the transport (PZC) and the triage diagram of the Manchester
Triage System (MTS) fit together clinically. The values come from the active version of the
[plausibility table](plausibility.md), called a snapshot. A combination that does not fit costs no points.

There is no bonus when the PZC, the diagram or a matching entry is missing, or when no snapshot is active. The last case
applies to a new installation until a person activates a snapshot.

The bonus influences which pairs are linked. Every pair of pass 2 therefore stores the snapshot and whether the bonus was
**decisive**: without it, the pair would not have reached its status. Analyses that compare PZC and diagram
[leave these links out or show them apart](statistics.md#comparing-pzc-and-mts).

The bonus of a competing visit can also lower the score of a pair. Nothing marks such a pair, but
[`app:encounter:evaluate-matcher`](matching-runs.md#test-other-rules) counts the affected allocations ("worse with the bonus").

## Examples

The expected arrival is 10:00, and the patient came by ambulance without a physician. Age is equal and there is no work
accident.

| Case | Points | Score | Result |
|---|---|---|---|
| Admission 10:07, same gender, only candidate | 4 + 2 + 2 + 1 = 9 | 512 / (512 + 16) = 0.97 | linked |
| The same, with a second visit at 10:06 that fits equally well | 9 and 9 | 512 / (512 + 512 + 16) = 0.49 each | nothing stored |
| Admission 10:20, same gender | 3 + 2 + 2 + 1 = 8 | 256 / (256 + 16) = 0.94 | linked |
| Admission 10:07, male and female | 4 − 2 + 2 + 1 = 5 | 32 / (32 + 16) = 0.67 | proposal |
| The previous case with a bonus of 3 in pass 2 | 5 + 3 = 8 | 256 / (256 + 16) = 0.94 | linked, the bonus was decisive |
