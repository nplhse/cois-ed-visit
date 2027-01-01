# ED visits (`nplhse/cois-ed-visit`)

Plugin for Collaborative IVENA Statistics with the encounter schema `ed_visit`: emergency department visits with the
Manchester Triage System (MTS), their matching with IVENA allocations, and the analyses built on them
([ADR 037](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/02-architecture/decisions/037-encounter-case-hub-and-schema-plugins.md), [#1300](https://github.com/nplhse/collaborative-ivena-statistics/issues/1300)). It is a
Composer package that requires the plugin API of the application (`nplhse/cois-plugin-api`) and ships the Symfony
bundle `EdVisitBundle` ([ADR 057](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/02-architecture/decisions/057-plugins-as-separate-packages.md)).

Source systems such as ORBIS are import profiles of the exchange format `ed_visit`, not plugins of their own.

## Contents

Schema, import, MTS catalog and curation, plausibility, matching with review, swap and validation, visit pages, the
course in the case file, the admin pages of the catalog, the page with ED visits under Statistics, dimensions and cards
for the statistics, its part of the data preparation tool (`UI/DataPrep/EdVisitDataPrepContribution`, with its files in
`data-prep/`), and synthetic ED data (`src/DataFixtures`: the sample data of an installation and
`app:generate:encounter-files`). Its texts are in its own translation domain `EdVisit`; general labels and labels of
core data come from the domains of the application.

The plugin was developed in the repository of the application until January 2027. Issue numbers in the code, for example
`#1300`, belong to [that repository](https://github.com/nplhse/collaborative-ivena-statistics/issues).

## Layout

Symfony bundle layout (ADR 037), not the context layout of the application:

| Path | Contents |
|---|---|
| `src/` | `Cois\Plugin\EdVisit\…` in the layers `Application`, `Domain`, `Infrastructure`, `UI` (as in `src/Encounter`), bundle class `EdVisitBundle` |
| `src/Domain/Entity/` | Doctrine mapping (attributes), registered by the bundle |
| `config/routes.php` | the controllers of `src/UI/Http/Controller/` (attribute routes), imported by the core's plugin route loader |
| `templates/` | Twig namespace `@EdVisit` |
| `data-prep/` | the `ed_visit` part of the data preparation tool: schema file, ORBIS MTS profile, schema module `js/ed-visit.js`, local map template and example (read through `EdVisitDataPrepContribution`; not served by AssetMapper) |
| `src/DataFixtures/`, `config/services_fixtures.php` | synthetic ED data, loaded only in dev, test and demo |
| `translations/` | translation domain `EdVisit` (EN and DE) |
| `config/services.php` | services, autowired and autoconfigured |
| `migrations/` | migrations of the plugin's own tables, namespace `Cois\Plugin\EdVisit\Migrations`, ordered by timestamp with the application's |
| `assets/`, `assets/controllers/` | AssetMapper path and Stimulus controllers, registered by the bundle |
| `tests/` | `Cois\Plugin\EdVisit\Tests\…`, run in the application kernel with the plugin's own `phpunit.dist.xml` |
| `docs/` | documentation of the plugin: [docs/README.md](docs/README.md) |

From the application the plugin uses only the [plugin API](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/02-architecture/plugin-api.md).
`PluginBoundaryTest`, `PluginIntegrationSurfaceTest` and the plugin's `TranslationKeysTest` check it.

## Installation

The plugin is not released yet. From `v0.1.0` on, an installation adds it with Composer
([ADR 061](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/02-architecture/decisions/061-application-installations-and-plugins.md)):

1. Get the package:

    ```bash
    composer require nplhse/cois-ed-visit
    ```

2. Enable the bundle in `config/bundles.php` of the installation:

    ```php
    Cois\Plugin\EdVisit\EdVisitBundle::class => ['all' => true],
    ```

3. Run the migrations and compile the assets:

    ```bash
    php bin/console doctrine:migrations:migrate
    php bin/console asset-map:compile
    ```

4. Check the result with `php bin/console app:plugin:status --strict`.

Without the bundle the application still boots and works: the encounter import offers the other registered
schemas (or is hidden without any), the data preparation tool lists only their contributions, the conflict page
shows candidates without a visit link, and the admin menu drops the MTS catalog. The tables stay, with their data.
Without the bundle no entity maps them, so `doctrine:migrations:diff` and `doctrine:schema:update` propose to
drop them ([#1372](https://github.com/nplhse/collaborative-ivena-statistics/issues/1372)): remove those statements from a generated migration, or drop the tables on purpose once the data
is no longer needed.

## Configuration

The plugin has its own configuration `ed_visit:` (`EdVisitBundle::configure()`). The application sets no value, so
the defaults below apply. To change a value, create `config/packages/ed_visit.yaml` in the installation; a changed
matching value applies from the next matching run on, existing links stay. `bin/console config:dump-reference ed_visit`
shows every key with its limits.

| Key | Default | Meaning |
|-----|---------|---------|
| `matching.auto_accept_threshold` | 0.90 | Score from which a pair becomes an automatic link (ADR 030) |
| `matching.proposal_threshold` | 0.50 | Score from which a pair is proposed for review; not higher than the automatic threshold |
| `matching.pass1` | 20 / 45 min, age ±2 | Pass 1 (EMS arrivals): minutes before and after the IVENA arrival, largest age difference |
| `matching.pass2` | 30 / 90 min, age ±5 | Pass 2 (remaining allocations), same keys as pass 1 |
| `matching.carry_over_retention_days` | 90 | Days kept match decisions wait for a successful run after a reprocess (ADR 050) |
| `validation.score_bands` | 0.50, 0.70, 0.90, 0.99 | Lower bounds of the score bands in the validation report, strictly ascending |
| `validation.sample_size` | 20 | Default sample size per stratum and score band (1–200) |
| `plausibility.min_observations` | 10 | Observations a cell of the plausibility table needs before it gets learned points (ADR 033) |
| `plausibility.learning.smoothing` | 1.0 | Laplace pseudo count of the learning job |
| `plausibility.learning.shrinkage` | 10.0 | Pseudo observations of the seed points |
| `plausibility.learning.fold` | `alternating_days` | Split of the cross-fitted replay |

The services read them as the parameters `ed_visit.matching.*`, `ed_visit.validation.*` and
`ed_visit.plausibility.*`. The upload file retention and the version of the data preparation tool stay in the
application configuration `app.encounter`.

## Tests and checks

The tests and tools run inside a checkout of the application, with the plugin in `plugins/ed-visit`, as in the
[CI](.github/workflows/ci.yml). From the plugin folder:

```bash
make check
make test
make test-js
```

`make help` lists the single checks. The plugin uses test helpers of the application (`App\Tests\Support\…`), which are
not part of the plugin API.

## Compatibility

| Plugin version | Plugin API | Application versions |
|---|---|---|
| unreleased | ^1.0 | 0.6.0-beta or later, before 1.0 |

Application 0.5 contains the plugin, so the separate package cannot be installed there.

The migrations of the application before 1.0 may still create 15 tables of the plugin. `Version20261206161347` of the
plugin creates these tables and their reference data when all of them are missing and changes nothing when they exist. It
stops when only some exist. The plugin therefore works with both kinds of application versions
([#2755](https://github.com/nplhse/collaborative-ivena-statistics/issues/2755)).
