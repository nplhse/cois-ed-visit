# Match review

The matcher links clear pairs of allocation and ED visit by itself. In the match review a person decides the rest and can
correct automatic links. How the score is made is explained in [Matching](matching.md). To measure how good the automatic
links are, use the [match validation](match-validation.md). Routes, classes and audit entries are in
[Review and validation for developers](development/match-review.md).

## Who can use it

The review is in the tools section as "ED match review". It needs the beta role for encounter data and the encounter grant
"review" for the hospital. Administrators see every hospital with encounter data. Every page shows one hospital.

## Pages

| Page | What it is for |
|---|---|
| Start page | Your hospitals with the linked and open allocations of the month of their latest visit |
| Worklist | The cases of a period in three tabs, and how many are decided |
| Allocation page | Compare one allocation with its candidate visits and decide |
| Overview | The counts of the period, each linked to the matching list |
| Unlinked visits | Visits without a link, by arrival route. Nothing is decided here |

The period covers whole days and at most 92 of them. Without a choice it is the calendar month of the latest visit.
Allocations count by their expected arrival, visits by their admission to the ED or, if it is missing, by the first contact
of the initial assessment.

**Tabs of the worklist:**

| Tab | Contains |
|---|---|
| To review | Allocations without a link but with an open proposal, and [swap proposals](#swap-proposals). Badges mark conflicts, swaps and links that were ["previously confirmed"](matching-runs.md#carry-over-on-reprocess) |
| Without proposal | Allocations without a link and without a proposal |
| Done | Decided pairs: linked automatically, confirmed or rejected |

An allocation counts as decided when it is linked, or when a person rejected a pair and no proposal is left.

## Compare and decide

The allocation page shows the comparison on the left and the candidates on the right. It lists every visit from 30 minutes
before to 90 minutes after the expected arrival, with an age difference of up to 5 years and any arrival route. These limits
follow the widest pass in the [configuration](configuration.md).

For the chosen visit the page shows both values of each feature and what they contribute. The colour of the total says what
the points would mean if this visit were the only candidate:

| Colour | Meaning | Points by default |
|---|---|---|
| green, "fits well" | enough for an automatic link | 8 or more |
| yellow, "fits partly" | enough for a proposal | 4 to 7 |
| red, "hardly fits" | not enough for either | below 4 |

The agreement beside it also takes the other candidates into account. It can therefore be low although the total is green.

The section "Extended information (MTS, IVENA)" shows urgency and indication of the allocation beside the triage of the
visit. It opens by itself for unclear cases. Apart from the plausibility of PZC and MTS diagram these values do not count
for the score, because later analyses compare exactly them.

| Decision | Effect |
|---|---|
| Confirm | The pair is linked. Other open proposals of both sides are removed |
| Change | Another visit is confirmed instead of the linked one. The old pair counts as rejected |
| Reject | The pair is not linked and never proposed again. Only stored pairs can be rejected |
| Leave open | Nothing is saved. The next case opens |

A visit that is linked to another allocation cannot be confirmed. Decisions stay when the matcher runs again. If you reject
a link, both sides are free, and the next run looks for another partner.

## Swap proposals

Sometimes an automatic link is good, but moving it would be better overall. The review then suggests a swap. The matcher
never carries it out by itself. There are two kinds for an automatic link between allocation A and visit W, with an unlinked
visit V that also fits A:

1. **Chain:** an unlinked allocation B fits W. A is linked to V and B to W. That is one link more.
2. **Replacement:** there is no such B, but V has more points with A than W has. A is linked to V, and W becomes free.

Every new pair needs at least enough points for a proposal if it were the only candidate. Links that a person confirmed are
never part of a swap. When you accept a swap, the old pair counts as rejected and the new ones as confirmed.

**Example:** A (10:00) is linked to W (10:10) with 9 points. B (10:05) would reach 7 points with W, and V reaches 6 points
with A. The chain gives two links with 6 + 7 = 13 points instead of one link with 9.

## Counts in the overview

| Count | Rule |
|---|---|
| Allocations in the period | Each allocation once. This is the denominator of the next four rows |
| Linked automatically | The matcher made the link |
| Linked by confirmation | A person confirmed the link |
| Open proposal, not linked | No link and at least one proposal. Conflicts are shown as part of it |
| Not linked, no proposal | Neither link nor proposal |
| Rejected pairs | Counts pairs, not allocations |
| Visits by arrival route | Total, linked and not linked. A self-presenter without a link is not an error |

A conflict is open as long as another allocation also has a conflict proposal for the same visit.
