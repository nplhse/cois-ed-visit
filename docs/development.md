# Development

## Layout

The plugin is a Symfony bundle:

| Path | Contents |
|---|---|
| `src/` | `Cois\Plugin\EdVisit\…` in the layers `Application`, `Domain`, `Infrastructure`, `UI`, bundle class `EdVisitBundle` |
| `src/Domain/Entity/` | Doctrine mapping (attributes), registered by the bundle |
| `config/routes.php` | the controllers of `src/UI/Http/Controller/` (attribute routes), loaded by the application |
| `templates/` | Twig namespace `@EdVisit` |
| `data-prep/` | the `ed_visit` part of the data preparation tool: schema file, ORBIS MTS profile, schema module `js/ed-visit.js`, local map template and example (read through `EdVisitDataPrepContribution`; not served by AssetMapper) |
| `src/DataFixtures/`, `config/services_fixtures.php` | synthetic ED data, loaded only in dev, test and demo |
| `translations/` | translation domain `EdVisit` (EN and DE) |
| `config/services.php` | services, autowired and autoconfigured |
| `migrations/` | migrations of the plugin's own tables, namespace `Cois\Plugin\EdVisit\Migrations`, ordered by timestamp with the application's |
| `assets/`, `assets/controllers/` | AssetMapper path and Stimulus controllers, registered by the bundle |
| `tests/` | `Cois\Plugin\EdVisit\Tests\…`, run in the application kernel with the plugin's own `phpunit.dist.xml` |
| `docs/` | documentation of the plugin: [README.md](README.md) |

From the application the plugin uses only the [plugin API](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/02-architecture/plugin-api.md).
`PluginBoundaryTest`, `PluginIntegrationSurfaceTest` and the plugin's `TranslationKeysTest` check it.

## Tests and checks

The tests and tools run inside a checkout of the application, with the plugin in `plugins/ed-visit`, as in the
[GitHub workflows](../.github/workflows/). Use a separate checkout for it, because the setup changes files of the application
that must not be committed there:

```bash
git clone https://github.com/nplhse/collaborative-ivena-statistics.git cois-for-plugins
cd cois-for-plugins
composer install --no-scripts
npm ci
git clone https://github.com/nplhse/cois-ed-visit.git plugins/ed-visit
make -C plugins/ed-visit install
```

`make install` adds the plugin with Composer: it links the plugin folder, and Symfony Flex enables the bundle. Changes in
the plugin folder take effect at once. The PHP tests need the test database of the application, see its
[test documentation](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/03-development/testing.md).

Then, from the plugin folder:

```bash
make check
make test
make test-js
make security
```

`make help` lists the single checks. On GitHub they run in three workflows: Lint, Tests and Security. Tests and
Security also run once a week, because a change of the application or a new advisory can affect the plugin without a change
in this repository.

`make coverage` runs the PHP tests and measures which lines of `src/` they execute. It needs PCOV or Xdebug. The Tests
workflow sends the result to [Codecov](https://codecov.io/gh/nplhse/cois-ed-visit). Codecov comments on a pull request, but
it is not required for a merge. A line it reports is a question for the review, not a reason for a test on its own.

The plugin uses test helpers of the application (`App\Tests\Support\…`), which are not part of the plugin API.

**Data preparation tool.** A JavaScript test runs the tool on a synthetic export in the form of ORBIS and keeps the result in
`tests/JavaScript/DataPrep/fixtures/orbis-mts-sample.ed_visit.csv`. `DataPrepToolOutputImportTest` imports this file and expects
no errors. So the tool and the import cannot drift apart unnoticed.

## More pages

| Page | Content |
|---|---|
| [Matching](development/matching.md) | Classes, triggers and tables of the matcher |
| [Review and validation](development/match-review.md) | Routes, decisions, samples |
| [Plausibility](development/plausibility.md) | Lookup, snapshots, tables |
| [MTS catalog](development/mts-catalog.md) | Resolving codes, endpoint for the tool |
| [Curation package](development/curation-package.md) | Format and rules of the import |
| [Statistics and visit pages](development/statistics.md) | Extension points, queries, routes |
| [Sample data](development/sample-data.md) | Synthetic visits for development, tests and demos |
