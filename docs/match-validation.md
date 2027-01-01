# Match validation

The validation answers one question: how often are the links right? A person judges a random sample of cases, and the report
calculates the share of correct ones. It belongs to the [match review](match-review.md) and needs the same permissions.

## Draw a sample

Choose a period of at most 92 days. From each group the plugin draws up to 20 cases at random. The number can be changed for
each sample, its default is in the [configuration](configuration.md).

| Group | Drawn from | Divided by score |
|---|---|---|
| Automatic link | pairs the matcher linked | yes |
| Proposal | open proposals | yes |
| Allocation without link | allocations without link and proposal | no |
| Visit without link | visits by EMS or unknown route without link and proposal | no |

Self-presenters are left out of the last group, because a missing link is expected for them. The score bands are 0.50, 0.70,
0.90 and 0.99 by default.

Drawing a sample changes no link. The same seed on the same data gives the same sample.

## Judge a case

Each page shows one case with the comparison and all candidates.

| Case | Possible verdicts |
|---|---|
| Automatic link or proposal | correct, wrong because another visit fits ("link instead"), wrong without a matching visit, unclear |
| Allocation or visit without link | a partner was missed ("link this visit" or "link this allocation"), no partner, unclear |

"Unclear" is a verdict: a person looked at the case and cannot decide. "Skip" records nothing and leaves the case open.

**Verdicts change links**, unlike the drawing:

- "Correct" confirms the pair.
- "Wrong" rejects it. An automatic link then no longer counts.
- "Link instead" and "link this …" confirm the chosen pair. A link of another case is never moved silently. If a swap is
  possible, the page offers it, otherwise it refers to the review of the other allocation.

A verdict can be changed later. The links stay as they are then and can be changed in the review.

## Read the report

For each group and score band the report shows how many cases exist, how many were drawn and judged, and the verdicts. The
share of correct cases comes with a 95 % confidence interval (Wilson). Unclear and open cases do not count for the share.

- **Wrong, another visit fits:** the matcher mixed up two candidates. This points to the weights for time and age.
- **Wrong, no matching visit:** the link should not exist. This points to the thresholds.

**Estimate for all pairs.** Every band has its own share and its own size, so the estimate weights the shares by the size of
the bands. Example: 100 cases in the band 0.99 to 1.00 with 3 of 4 correct, and 20 cases in the band 0.90 to 0.99 with 2 of
2 correct, give (100 × 0.75 + 20 × 1.0) / 120 = 0.79. The estimate is missing while a band with cases has no clear verdict.

**All samples together.** The overview adds up the verdicts by matcher version, without an estimate, because samples can
overlap.

**By plausibility snapshot.** A second table shows whether links that only exist because of the
[plausibility bonus](matching.md#plausibility-bonus) are worse than the others. If their share of correct cases is clearly
lower, the bonus causes wrong links. With few such pairs the interval is wide. The page of a case does not show whether the
bonus was decisive, so that it does not influence the verdict.

The results are observations of one hospital. They do not turn the score into a probability, and the pages therefore call it
"agreement".

To try other points or thresholds before changing them, see [Test other rules](matching-runs.md#test-other-rules).
