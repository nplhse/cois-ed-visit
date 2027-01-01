# Architecture decision records (ADRs) of the ED visit plugin

The ADRs record why the plugin works as it does: the context, the decision, its consequences and the alternatives that
were rejected. How the plugin works today is described in the [documentation](../README.md).

| ADR | Title | Status |
|---|---|---|
| [001](001-encounter-allocation-matching.md) | Matching ED visits with IVENA allocations | accepted |
| [002](002-mts-catalog-as-maintained-data.md) | MTS catalog as maintained data | accepted |
| [003](003-learning-plausibility-table.md) | Learning plausibility table for PZC and MTS diagram | accepted |
| [004](004-carry-over-of-match-decisions-on-reprocess.md) | Carry over match decisions when an import is reprocessed | accepted |

The plugin numbers its ADRs on its own. ADR 001 to 004 were written while the plugin was part of the application, where
they are the ADRs 030, 032, 033 and 050. Comments in the code still use these old numbers. Name an ADR of the
application as such, for example "ADR 057 of the application".

## Add an ADR

Add an ADR only for a lasting decision with alternatives. Use the next free number and the sections Context, Decision,
Consequences and Alternatives. The status is proposed, accepted, deprecated or superseded. Do not rewrite an accepted
ADR: add an amendment or a new ADR, and link both.

## Terms

| Term | Meaning |
|---|---|
| allocation | The announcement of an emergency patient to a hospital, imported from IVENA eHealth by the application |
| PZC | Code in the allocation for the reason of the transport (German: Patientenzuweisungscode) |
| MTS | Manchester Triage System: a diagram describes the complaint, an indicator the finding that sets the urgency |
| encounter | One treatment case of a hospital in the application; the ED visit of the plugin is attached to it |
| assignment | The link between an encounter and an allocation that counts in the analyses |
| encounter grant | Permission for a person to see or review the cases of one hospital, given in the application |
| pass 1, pass 2 | The two runs of the matcher: first strict rules, then wider ones for what is left |
| pilot hospital | The first hospital that used the plugin; the measurements come from its data, as totals only |
