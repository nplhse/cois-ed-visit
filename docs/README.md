# ED visit plugin: documentation

**Audience:** Developers and domain experts working on the ED visit plugin (`ed_visit` with the Manchester Triage
System).

The encounter core of the application (treatment case, keys, grants, import shell, assignment conflicts, data
preparation tool) is described in the [encounter docs of the application](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/04-features/encounter/README.md).
These pages describe what only the plugin does. Terms such as allocation, PZC and encounter are explained in the
[list of terms](decisions/README.md#terms).

## Understand

How the plugin works and what its figures mean. No technical knowledge needed.

| Page | Content |
|---|---|
| [Matching](matching.md) | How visits and allocations are linked |
| [Match review](match-review.md) | Decide unclear cases, correct links |
| [Match validation](match-validation.md) | Measure how often the links are right |
| [Plausibility table](plausibility.md) | Which reasons for a transport fit which triage diagrams |
| [ED visits in the statistics](statistics.md) | Cards, fields in the Analysis Explorer, rules for comparisons |
| [Hospital overview](hospital-overview.md) | How the figures of one hospital are calculated |
| [Pages for single visits](visit-pages.md) | Visit list, visit page, card in the case file |
| [MTS glossary](mts-glossary.md) | Diagrams and indicators in the help |
| [Governance](governance.md) | Material for hospitals that want to take part |

## Operate

| Page | Content |
|---|---|
| [Configuration](configuration.md) | Settings with their defaults |
| [Running the matcher](matching-runs.md) | When it runs, run it by hand, versions, what happens when an import is processed again |
| [Learning the plausibility table](plausibility-learning.md) | Improve the table with reviewed links |
| [Exchange format](exchange-format.md) | Format `ed_visit` of the import files, ORBIS profile |
| [Data preparation](data-preparation.md) | What the plugin adds to the data preparation tool |
| [Curation package](curation-package.md) | Move the MTS catalog and the problem areas to another installation |
| [Personal data](personal-data.md) | What happens to the tables when an account is removed |

## Develop

| Page | Content |
|---|---|
| [Development](development.md) | Layout of the code, tests and checks, synthetic data |
| [Matching](development/matching.md) | Classes, triggers and tables of the matcher |
| [Review and validation](development/match-review.md) | Routes, decisions, samples |
| [Plausibility](development/plausibility.md) | Lookup, snapshots, tables |
| [Statistics and visit pages](development/statistics.md) | Extension points, queries, routes |
| [ADRs](decisions/README.md) | Why the plugin works this way |

Background from the application: [treatment case and schema plugins](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/02-architecture/decisions/037-encounter-case-hub-and-schema-plugins.md) (ADR 037 of the application)
and [plugins as separate packages](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/02-architecture/decisions/057-plugins-as-separate-packages.md) (ADR 057 of the application).
