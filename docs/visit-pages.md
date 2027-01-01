# Pages for single visits

Single cases are visible only to people with the encounter grant "view cases" or "review" for the hospital and the beta role
for encounter data, and to administrators. Nothing can be changed on these pages, decisions belong to the
[match review](match-review.md).

| Page | Where |
|---|---|
| [Visit list](#visit-list) | Explore, "ED visits" |
| [Visit page](#visit-page) | From the list, the case file and the review |
| [Card "Hospital course"](#card-hospital-course) | In the case file of an allocation |
| [Columns in the allocation list](#columns-in-the-allocation-list) | Explore, list of allocations |

## Visit list

The list shows all visits of one hospital in a period, with or without an allocation. If you can see several hospitals, you
choose one first. There is no list across hospitals and no export.

- **Period:** by default the month of the latest visit. A visit belongs to the day of its ED admission or, if that is
  missing, of its first assessment contact.
- **Filters:** arrival route, IVENA link, MTS category, MTS diagram and disposition. Coming from an import, the list shows
  all visits of this import, whatever their date.
- **IVENA link:** "linked", "proposal pending" or "not linked". Only people who may review see "proposal pending". For
  everybody else such a visit is "not linked".

## Visit page

The page shows one visit with everything that was imported: overview, triage, process times with a timeline, vital signs,
disposition and the allocation. Each card says whether its data comes from the ED or from IVENA. Sections without values are
hidden.

- All process times start with the ED admission. Without it they stay empty.
- The expected arrival from IVENA is set apart in the timeline and is never part of a process time.
- People who may open the allocation also see its department, transport and resources and a link to its case file.

## Card "Hospital course"

The card in the case file of an allocation shows what happened after the arrival: triage, disposition, process times, the
course in time order and vital signs. If no visit is linked, it says so. "Open visit" leads to the complete visit page.

- **Origin of the link:** "linked automatically" means that nobody checked it. Otherwise it says "linked after confirmation".
- **Agreement:** the colour follows the score, by default red below 0.50, orange from 0.50, yellow from 0.70 and green from
  0.90. It is a ranking, not a probability. A confirmed link can have a low score.
- **Process times** outside 0 to 24 hours are marked, because the statistics leave them out.
- **Vital signs** without an assured time of measurement are labelled "documented first value".

## Columns in the allocation list

The list of allocations can show the triage category, the MTS diagram and the MTS indicator of the linked visit. Choose them
in the column selection. Values appear only for hospitals whose cases you may see.
