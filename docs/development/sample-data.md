# Sample data

Development, tests and demos use invented ED visits, never real ones. They are made from the synthetic allocations of the
application, so it is known which visit belongs to which allocation. The code is in `src/DataFixtures/`.

## In a demo or development installation

`app:fixtures:load` of the application also loads the visits. For a demo that already exists, run
`app:fixtures:load-plugins`. In the code, `AddSampleVisits` listens to the event `SampleDataGenerated`.

| Profile (`FIXTURES_PROFILE`) | Hospitals with visits | Visits, about | Time, about |
|---|---|---|---|
| `single` | 1 | 10,000 | 20 seconds |
| `minimal` | 1 | 21,000 | 50 seconds |
| `medium`, default for development | 2 | 21,000 | 50 seconds |
| `realistic` | 3 | 56,000 | 2 minutes |
| `large`, default for the demo | 3 | 64,000 | 3 minutes |

- **Hospitals:** the first one belongs to the demo user `foo`, who gets the beta role and the grants to upload, view and review.
  Administrators see all of them.
- **Period:** the last twelve months. `FIXTURES_MONTHS` shortens the sample data and makes loading faster.
- **Links:** the matcher runs for every month.
- **Loading again** adds missing months and leaves existing ones as they are.

## What is generated

| What | Share | For 100 allocations |
|---|---|---|
| Linked visits (true link to an allocation) | 85 % of the allocations; the rest have no visit | 85 linked, 15 allocations without visit |
| EMS arrivals without allocation | 0.15 per linked visit | 13 |
| Self-presenters | 1.5 per linked visit | 128 |
| Unknown arrival route (`other` or empty) | 0.05 per linked visit | 4 |
| Repeat visits under the case number of an earlier visit, 3–36 h later | 3 % of the visits above | 7 (237 visits) |
| Time outliers: ED admission −60 … −21 or +46 … +120 min from the IVENA arrival | 5 % of the linked visits | 4 |
| Age noise: 1–5 years off | 20 % of the linked visits | 17 |
| No ED admission time (first assessment contact only) | 5 % of all visits | 12 |
| Late assessment: first assessment contact documented only after the first export | 2 % of all visits | 5 |

The shares are defined in `EncounterShares` and are exact, not drawn at random. Everything else is plausible but coarse: it
comes from general knowledge, not from measurements. Visits that belong to an allocation follow it in time, gender, urgency
and department.

The same seed, hospital and month always give the same visits.

## Files for testing the import

```bash
php bin/console app:generate:encounter-files --hospital=<id> --month=2026-10
```

The command writes to `var/encounter-synthetic/<hospital>/<month>/`:

- a test key `encounter-key.json` for the data preparation tool,
- two files in the [exchange format](../exchange-format.md) that overlap. The first covers days 1 to 20, the second starts at
  day 11. Uploaded one after the other, they show known visits and suspected duplicates,
- `truth.json` with the right links. `app:encounter:evaluate-matcher --truth=<file>` compares the matcher with it.

## Good to know

- Hospitals that already have visits under another key are refused.
- The demo wizard and `app:generate:dataset` of the application generate no visits.
- When the development fixtures are loaded again, the MTS catalog and the problem areas of the plausibility table stay
  (`EdVisitFixturePurge`). The snapshots are deleted, and a new draft is built that is not active.
