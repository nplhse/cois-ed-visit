# Review and validation for developers

What the pages do is described in [Match review](../match-review.md) and [Match validation](../match-validation.md).

## Routes and access

| Path | Page |
|---|---|
| `/tools/encounter-review` | Start page. `?mode=validation` shows the samples instead |
| `/tools/encounter-review/{hospital}` | Worklist |
| `/tools/encounter-review/{hospital}/overview` | Counts |
| `/tools/encounter-review/{hospital}/visits` | Unlinked visits |
| `/tools/encounter-review/{hospital}/allocations/{allocation}` | Allocation page |
| `/tools/encounter-review/{hospital}/validation` | Samples and reports |
| `/tools/encounter-review/{hospital}/validation/new` | Draw a sample |

Access is `EncounterAttribute::REVIEW` on the hospital or `ROLE_ADMIN`. Another hospital answers 403, an allocation of another
hospital 404. The button "View allocation" needs access to the case file as well (`AllocationVoter`), which the review itself
does not.

## Review

| Part | Where |
|---|---|
| Lists and counts | `MatchReviewQuery`, `OpenReviewItems` |
| Order of the cases, state in the URL | `MatchReviewNavigator`, `ReviewContext` |
| Time window of the candidates | `MatchingSettings::reviewWindow()` |
| Colour of the total | `MatchPlanner::agreementAlone()` |
| Decisions | `MatchDecider`, `MatchReviewDecisionType` |
| Swaps | `SwapPlanner` (no database access), `MatchSwapFinder` |
| Comparison in the browser | Stimulus controller `encounter-match-review`. The server checks every decision again |

- A decision runs in one transaction under the lock the matcher uses. It sets `decided_by` and `decided_at`.
- If a person confirms a pair the matcher had not stored, the pair is created with the score of the review and an empty
  `pass`.
- Audit intents: `encounter.match.decided` and `encounter.match.swapped`. A swap that no longer fits the current links is
  refused.
- Per allocation the best swap is kept, a chain before a replacement, then by gain in points. Overlapping swaps are dropped.

## Validation

| Part | Where |
|---|---|
| Populations | `ValidationSampleQuery` |
| Drawing and verdicts | `MatchValidator`, `ValidationLinkPlanner` |
| Reports | `ValidationReport`, `PlausibilityValidationReport` (no database access) |

- **Sample:** within each group and score band the cases are ordered by `md5(seed, stratum, id)`, and the first ones are
  drawn.
- **Tables:** `encounter_validation_sample` stores period, seed, size, bands, matcher version and the size of every group.
  `encounter_validation_item` stores the pair as it was drawn and the verdict. Samples are deleted with their hospital, items
  with their sample, allocation or visit.
- **Verdict and links** are written in one transaction through the decider of the review. Audit intents:
  `encounter.validation.sample_drawn` and `encounter.validation.verdict_recorded`.
- **Estimate:** Σ(size of the band × share) / Σ(size of the band).
