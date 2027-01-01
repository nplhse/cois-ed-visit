# Statistics and visit pages for developers

What the figures mean is described in [ED visits in the statistics](../statistics.md), [Hospital overview](../hospital-overview.md)
and [Pages for single visits](../visit-pages.md).

The plugin adds its figures and pages through the
[extension points of the application](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/02-architecture/extension-points.md):

| Place | Class of the plugin | Extension point |
|---|---|---|
| Analysis Explorer | `EdVisitFactSources` | [Encounter fact sources](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/02-architecture/extension-points.md#encounter-fact-sources) |
| Cards on the statistics overview | `EdVisitWidgets` | [Statistics widgets](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/02-architecture/extension-points.md#statistics-widgets) |
| Card "Hospital course" | `EdVisitCourseProvider` | [Course in the encounter record sections](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/02-architecture/extension-points.md#encounter-record-sections) |
| Columns in the allocation list | `EdVisitListColumnProvider` | [Encounter list columns](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/02-architecture/extension-points.md#encounter-list-columns) |

## Statistics

- The Explorer reads the view `ed_visit_facts`, one row per visit. The application joins it to the allocations through the
  assignment of the encounter. The list of diagrams is fixed in `EdVisitFactSources::MTS_DIAGRAMS`.
- The application checks `ENCOUNTER_VIEW_AGGREGATES` at every hospital of the selection before it shows a field or a card.
- The flag for links decided by the bonus is `encounter_match.plausibility_decisive`. It stays when a person confirms the link
  later. Pairs of pass 1, of matcher versions before `1.2.0` and pairs created in the review never have it.

## Hospital overview

| Part | Where |
|---|---|
| Page `/statistics/encounter-analytics` | `EncounterAnalyticsController` |
| Queries | `EncounterOverviewQuery` behind `EncounterOverviewReaderInterface` |
| Shares and order | `EncounterOverviewFactory` |
| Period as whole days | `EncounterPeriod::fromBounds()` |
| Durations and their limit | `ProcessInterval` |
| Months and gaps | `EncounterCoverageCalendar` |
| Charts | Stimulus controller `encounter-overview-chart` |

The page uses the picker for hospital and period and the page layout of the application. It offers the hospitals of
`AggregateHospitalScope`. Any other scope in the URL is redirected to an allowed hospital. Quartiles come from `percentile_cont`
of PostgreSQL.

## Visit pages

| Path | Class |
|---|---|
| `/explore/ed-visits` | `ListVisitHospitalsController`, `VisitListHospitals` |
| `/explore/ed-visits/{publicId}` | `ListVisitsController`, `VisitListQuery`, `VisitLinkState` |
| `/explore/ed-visits/visit/{visitUid}` | `ShowVisitController` |

- Access is `EncounterAttribute::VIEW_CASES` on the hospital. Another hospital answers 403, an unknown visit 404.
- The visit page and the card share `HospitalCourseFactory` and the macros in `@EdVisit/visit/_course_macros.html.twig`. The frame of
  the card belongs to the application, the plugin fills in the ED course. It reads the visit with `HospitalCourseQuery`.
- Both can show sections of other plugins for the same encounter
  ([record sections](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/02-architecture/extension-points.md#encounter-record-sections)).
- The colour of the agreement comes from `AgreementBadgeExtension`. It follows the thresholds and score bands of the
  [configuration](../configuration.md).
