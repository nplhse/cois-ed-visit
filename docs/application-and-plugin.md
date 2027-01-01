# The application and the plugin

The plugin does not run on its own. It extends
[Collaborative IVENA Statistics](https://github.com/nplhse/collaborative-ivena-statistics), which these pages call "the
application". This page shows who does what.

| Topic | The application provides | The plugin adds |
|---|---|---|
| Data | Allocations, hospitals, departments | ED visits with triage, times and disposition |
| Treatment case | The **encounter**, which holds together everything about one case | The ED visit attached to it |
| Import | Upload, checks of the file, storage and deletion | The [format](exchange-format.md) of the visits and how a row is read |
| Data preparation | The tool in the browser and the key for the pseudonyms | The [ORBIS profile](orbis-profile.md) and the [MTS catalog](mts-catalog.md) |
| Link with allocations | The place where the link is stored and used | The [rules](matching.md), the [review](match-review.md) and the [validation](match-validation.md) |
| Statistics | Overview, Analysis Explorer, selection of hospital and period | [Cards, fields](statistics.md) and the [hospital overview](hospital-overview.md) |
| Access | Accounts, roles, permissions per hospital | The role for reviewers of the plausibility table |

## Who may see what

The permissions are given in the application:

- **Beta role for encounter data:** needed for all pages with ED visits, as long as the feature is in beta.
- **Encounter grant:** given to a person for one hospital. There are grants to upload files, to view cases and to review links.
  Whoever may review may also view.
- **Administrators** have access to the visits of every hospital without a grant.

## Without the plugin

The application also works without the plugin, then without ED visits. What to consider before you remove it is described in
the [upgrade notes](../UPGRADE.md).

## Further reading

- [Encounter data](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/04-features/encounter/README.md): treatment case, key, grants and import
- [Plugin API](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/02-architecture/plugin-api.md): what a plugin may use, for developers
