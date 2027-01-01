# ED visits in the statistics

The plugin adds the ED visits to the statistics of the application in three places:

| Place | Shows | Counts |
|---|---|---|
| [Cards on the statistics overview](#cards-on-the-statistics-overview) | A short impression next to the other figures | all visits |
| [Analysis Explorer](#analysis-explorer) | Own analyses with triage, disposition and waiting times | allocations |
| [Hospital overview](hospital-overview.md) | One hospital in detail | all visits |

All figures describe only your own hospitals. You need the beta role for encounter data, an encounter grant and the
permission to see the statistics of the hospital. Nothing is compared across hospitals.

**Why the numbers differ:** the cards and the hospital overview count every stored visit, also patients who came on their
own. The Explorer counts allocations and adds what is known from the linked visit.

## Cards on the statistics overview

The cards appear when the selection contains only your own hospitals. If there is no visit in the period, they are left out.

| Card | Shows |
|---|---|
| Mean time to physician contact | Mean of the minutes from ED admission to the first contact with a physician |
| MTS categories | Urgency from the initial triage |
| Arrival mode | How the patients came |
| Top 10 indicators (MTS) | Most frequent findings that set the urgency |
| First physician contact to discharge | Duration by MTS category, as a box plot with P10, Q1, median, Q3 and P90 |

- **Period:** a visit belongs to the day of its first assessment contact or, if that is missing, of its ED admission.
- **Shares:** visits with the value divided by all visits. "Not documented" is a row of its own and part of the total.
- **Durations** count from 0 to 1440 minutes (24 hours). Others are left out of the mean and the box plot.
- **Several hospitals:** every visit has the same weight, so a hospital with many visits counts more. The cards for MTS
  categories and arrival mode say how many hospitals the visits come from.
- **Codes:** a code that was merged into another one counts for the new code.

## Analysis Explorer

The Explorer is the tool of the application for own analyses. The plugin adds these fields as rows, columns and filters:

| Field | Values | Missing when |
|---|---|---|
| MTS category | Urgency from the initial triage | not documented, or [link decided by the bonus](#comparing-pzc-and-mts) |
| MTS presentation (diagram) | The 40 diagrams that come with the plugin | not documented, not one of the 40, or link decided by the bonus |
| Case status | Outpatient, inpatient and so on | not documented |
| Disposition | What happened after the ED | not documented |
| Care level | Level of the ward. "Unknown" is a value of its own | not documented, or neither admitted nor transferred |
| Admission to physician contact | up to 10, 11–30, 31–60, 61–120, 121–240, over 240 minutes | a time is missing, negative, or more than 24 hours |
| Physician contact within the MTS target time | yes or no, see below | a time or the category is missing, more than 24 hours apart, or link decided by the bonus |

**Target time:** the minutes from the first assessment contact to the first physician contact are compared with the target of
the category: red 0, orange 10, yellow 30, green 90, blue 120. A physician contact before the assessment counts as "yes".

- **Counted:** the allocations of the selected hospitals and period. The period is the one of the allocation.
- **Missing values** are in neither numerator nor denominator. The line "Data basis" above the chart shows their share.
- **New diagrams:** a diagram added in the back office appears here only after a new release of the plugin.
- The application itself adds the field "linked / not linked", which counts every allocation.

## Comparing PZC and MTS

Linked data can show whether the reason for the transport (PZC) fits the triage in the ED. There is one trap. In pass 2 the
matcher gives a [bonus](matching.md#plausibility-bonus) when PZC and diagram fit together. A link that exists only because of
this bonus always shows agreement. Such links would make the agreement look better than it is.

Each link therefore stores whether the bonus was decisive. **This rule applies to every analysis that compares PZC,
indication or urgency with the MTS diagram, indicator or category:**

| Question | Rule |
|---|---|
| Which links count | All links of the hospital and period, except automatic links that the bonus decided |
| Confirmed links | Always count, because a person decided them |
| Excluded links | May be shown as a separate group, but never added to the others. The figure says how many there are and their share |
| Shares | Numerator and denominator both come from the remaining links |
| Missing PZC or diagram | Such links are not excluded. They count as "not documented" |
| Comparison groups | Only within one hospital |

**In the Explorer** the three MTS fields are empty for such links in every analysis, not only in a comparison. It does not
say how many there are, they are part of the missing values. The IVENA link tab of the
[hospital overview](hospital-overview.md#ivena-link) shows their number. The cards and the hospital overview do not compare
MTS with the allocation, so nothing is left out there.

Whether the bonus causes wrong links is measured with the [match validation](match-validation.md#read-the-report).
