# Documentation of the ED visit plugin

The plugin extends an application. [The application and the plugin](application-and-plugin.md) explains who does what. Terms
such as allocation, PZC and encounter are explained in the [list of terms](decisions/README.md#terms).

## Understand

How the plugin works and what its figures mean. No technical knowledge needed.

| Page | Content |
|---|---|
| [The application and the plugin](application-and-plugin.md) | What comes from where, who may see what |
| [Matching](matching.md) | How visits and allocations are linked |
| [Match review](match-review.md) | Decide unclear cases, correct links |
| [Match validation](match-validation.md) | Measure how often the links are right |
| [Plausibility table](plausibility.md) | Which reasons for a transport fit which triage diagrams |
| [ED visits in the statistics](statistics.md) | Cards, fields in the Analysis Explorer, rules for comparisons |
| [Hospital overview](hospital-overview.md) | How the figures of one hospital are calculated |
| [Pages for single visits](visit-pages.md) | Visit list, visit page, card in the case file |
| [MTS glossary](mts-glossary.md) | Diagrams and indicators in the help |
| [Material for hospitals](governance.md) | Decisions and checklist before the first upload |

## Operate

| Page | Content |
|---|---|
| [Configuration](configuration.md) | Settings with their defaults |
| [Running the matcher](matching-runs.md) | When it runs, run it by hand, versions, what happens when an import is processed again |
| [Learning the plausibility table](plausibility-learning.md) | Improve the table with reviewed links |
| [Data preparation](data-preparation.md) | Prepare an export, local map of a hospital |
| [ORBIS profile](orbis-profile.md) | How an ORBIS export is translated |
| [Exchange format](exchange-format.md) | Format of the import files, for exports of other systems |
| [MTS catalog](mts-catalog.md) | Maintain diagrams and indicators |
| [Curation package](curation-package.md) | Move the MTS catalog and the problem areas to another installation |
| [Personal data](personal-data.md) | What happens to the tables when an account is removed |

## Develop

| Page | Content |
|---|---|
| [Development](development.md) | Layout of the code, tests and checks |
| [Matching](development/matching.md) | Classes, triggers and tables of the matcher |
| [Review and validation](development/match-review.md) | Routes, decisions, samples |
| [Plausibility](development/plausibility.md) | Lookup, snapshots, tables |
| [MTS catalog](development/mts-catalog.md) | Resolving codes, endpoint for the data preparation tool |
| [Curation package](development/curation-package.md) | Format and rules of the import |
| [Sample data](development/sample-data.md) | Synthetic visits for development, tests and demos |
| [Statistics and visit pages](development/statistics.md) | Extension points, queries, routes |
| [ADRs](decisions/README.md) | Why the plugin works this way |
