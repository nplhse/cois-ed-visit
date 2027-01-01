# Personal data of accounts

**Audience:** Operators and developers.

Some tables of the plugin store which person made a decision. When an account is removed, the decision stays, because it
belongs to the hospital. Instead of the name the pages show "Deleted user". The tables contain nothing else about the person.

| Table | Stores |
|---|---|
| `encounter_match` | who confirmed or rejected a link |
| `encounter_match_carry_over_item`, `encounter_match_carry_over_validation_item` | the same for decisions that are [kept while an import is processed again](matching-runs.md#carry-over-on-reprocess) |
| `encounter_validation_item` | who judged a case of the [match validation](match-validation.md) |
| `encounter_validation_sample` | who drew the sample |

The general rules are in the [personal data inventory](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/04-features/user/personal-data-inventory.md#treatment) of the
application.

**For developers:** every new column that refers to an account must be added to `EdVisitBundle::dataTables()` and to this page.
`app:plugin:status --strict` fails when a column is missing there.
