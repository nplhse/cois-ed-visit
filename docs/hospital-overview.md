# Hospital overview

The overview describes the ED visits of one hospital. It is in the statistics as "Encounter data" and is also linked from "My
Hospitals". It needs the beta role for encounter data, an encounter grant and the permission to see the statistics of the
hospital. Administrators see every hospital with visits. This page explains how the figures are calculated.

| Tab | Content |
|---|---|
| Overview | Four key figures, visits over time, arrival, triage, disposition, care level and data coverage |
| Process times | Durations as box plots and as a table |
| IVENA link | How many visits are linked with an allocation, by arrival route |
| Distributions | The complete tables |

## Rules for all figures

- **Counted:** all stored visits of the hospital, with or without an allocation.
- **Period:** a visit belongs to the day of its first assessment contact or, if that is missing, of its ED admission. The first
  day counts from 00:00, the last day completely. The default is the last 12 months.
- **Filters:** only hospital and period.
- **Small numbers** are shown exactly, because only people with access to the hospital see them. 0 is shown as a dash.

## Distributions

| Figure | Share of | Special cases |
|---|---|---|
| Arrival route | all visits | An "other" or missing arrival mode counts as "unknown" |
| MTS categories | all visits | Only the initial triage counts, no second one |
| Top presentations (MTS diagrams) | all visits | The 10 most frequent, the rest as "other diagrams" |
| Disposition | all visits | – |
| Care level | visits that were admitted or transferred to another hospital | "Unknown" means that the ward could not be assigned |

Missing values have their own row "Not documented" and are part of the total.

**Visits over time** are shown by day for a single month and by month for longer periods. The current month appears when it is
complete.

## IVENA link

| Column | Counts |
|---|---|
| Linked automatically | Links made by the matcher |
| of which decided by the plausibility bonus | Automatic links that would not exist without the [bonus](matching.md#plausibility-bonus), as a share of the automatic links |
| Linked after confirmation | Links a person confirmed |
| Linked in total | Both |
| Not linked | No link, also when there is an open proposal or a rejected pair |

The shares refer to the visits of the same arrival route.

## Process times

All three durations start with the admission to the ED and are calculated from the stored times:

| Duration | Ends with |
|---|---|
| Arrival to first assessment | first contact of the initial assessment |
| Arrival to first physician | first contact with a physician |
| Arrival to ED discharge | discharge from the ED. This is the length of stay |

- Durations from 0 to 1440 minutes (24 hours) are valid. Missing times, negative durations and durations over 24 hours are
  left out and counted separately.
- The table shows the number of valid durations, the median and the quartiles (Q1, Q3). With one valid duration there are no
  quartiles.
- The box plots show P10, Q1, median, Q3 and P90 by MTS category. They never show the minimum or maximum, because these
  describe single visits.
- The key figures show the mean.
- A visit during the change to or from daylight saving time is off by one hour.

**Example:** the durations 5, 10, 15, 20, 25 and 30 minutes have the median (15 + 20) / 2 = 17.5. Q1 is 10 + 0.25 × 5 = 11.25
and Q3 is 20 + 0.75 × 5 = 23.75.

## Data coverage

The coverage shows the number of visits and imports, the days with visits, and the first and last day. A table lists the
visits per month from the first visit until today.

A month without visits between the first and the last visit is shown as a possible gap. Shorter gaps are not recognised: a
month with a single visit counts as covered.
