# ED Visits for Collaborative IVENA Statistics

**See what happens after the ambulance arrives.**

[![Tests](https://github.com/nplhse/cois-ed-visit/actions/workflows/tests.yml/badge.svg)](https://github.com/nplhse/cois-ed-visit/actions/workflows/tests.yml)
[![Lint](https://github.com/nplhse/cois-ed-visit/actions/workflows/lint.yml/badge.svg)](https://github.com/nplhse/cois-ed-visit/actions/workflows/lint.yml)
[![Security](https://github.com/nplhse/cois-ed-visit/actions/workflows/security.yml/badge.svg)](https://github.com/nplhse/cois-ed-visit/actions/workflows/security.yml)
[![Codecov](https://codecov.io/gh/nplhse/cois-ed-visit/graph/badge.svg)](https://codecov.io/gh/nplhse/cois-ed-visit)
[![License](https://img.shields.io/github/license/nplhse/cois-ed-visit)](LICENSE.md)

[Collaborative IVENA Statistics](https://github.com/nplhse/collaborative-ivena-statistics) is an open-source platform that analyses how emergency patients are allocated
to hospitals. This plugin adds the next part: the visit in the emergency department (ED), from triage to discharge or
admission.

![Overview of the ED visits of a hospital: number of visits, admissions, times and visits per month](docs/images/overview.png)

*The overview of the ED visits of one hospital. All data in this picture is synthetic.*

## Why this plugin exists

Emergency medical services in many German regions announce patients to hospitals through the system IVENA eHealth. This
allocation data ends at the hospital door. It does not show how urgent a patient was after triage, how long the
treatment took or whether the patient was admitted.

Hospitals already record this information, but in a separate system. The plugin brings both together, so a hospital can
see the whole course of an emergency without documenting anything twice.

## What you can do with it

- **Analyse the ED:** number of visits, arrival routes, triage categories, process times, and discharge or admission.
- **Follow a single case:** from the allocation to the end of the ED visit, on one page.
- **Check the links:** see which visit belongs to which allocation, and decide uncertain cases yourself.
- **Combine both sources:** use the triage and the outcome of a visit in the Analysis Explorer, next to the allocation
  data.
- **Look up terms:** a glossary explains the presentations and indicators of the Manchester Triage System (MTS), which
  many German EDs use to decide how urgently a patient needs treatment.

The analyses describe the visits of one hospital. There is no comparison between hospitals.

## How it works

1. **Prepare:** The hospital exports its ED visits. A tool in the browser checks the file and replaces the case numbers
   with pseudonyms. This happens on the computer of the hospital.
2. **Import:** The prepared file is uploaded and checked again.
3. **Link:** The plugin compares arrival time, age, gender and other features and links visits with allocations. Clear
   matches are linked automatically, uncertain ones wait for a decision.
4. **Explore:** The visits appear in the statistics and in the single cases.

A profile for exports of the hospital information system ORBIS is included. Other systems can be connected through the
documented [exchange format](docs/exchange-format.md).

## Privacy

- The original export and the key for the pseudonyms stay in the hospital.
- The exchange format has no fields for names, dates of birth or free text.
- Only people with a permission for the hospital can see its visits. Administrators of the platform have access to all
  hospitals.

The data is pseudonymised, not anonymised. Each hospital clarifies the legal basis before the first upload. The
[material for hospitals](docs/governance.md) helps with that.

This repository contains no patient data.

## Installation

> **Not released yet.** The first version will be `v0.1.0`. The feature is in beta: an administrator enables it for
> single users.

You need an installation of Collaborative IVENA Statistics, version 0.6 or later. Then run these steps in its directory:

1. Add the plugin:

    ```bash
    composer require nplhse/cois-ed-visit
    ```

2. Enable it in `config/bundles.php`:

    ```php
    Cois\Plugin\EdVisit\EdVisitBundle::class => ['all' => true],
    ```

3. Create the tables and build the assets:

    ```bash
    composer setup-instance
    ```

4. Check the result:

    ```bash
    php bin/console app:plugin:status --strict
    ```

**To try it out**, use a demo installation. It fills the plugin with synthetic visits. In a demo that already has data,
run `php bin/console app:fixtures:load-plugins` after step 3.

The plugin works without any configuration. To change how visits are matched, see
[configuration](docs/configuration.md). Before you update or remove the plugin, read the [upgrade notes](UPGRADE.md).

## Documentation

| I want to … | Read |
|---|---|
| know what the plugin adds to the application | [The application and the plugin](docs/application-and-plugin.md) |
| prepare an export | [Data preparation](docs/data-preparation.md) |
| understand how visits and allocations are linked | [Matching](docs/matching.md) |
| know what the figures mean | [ED visits in the statistics](docs/statistics.md) |
| change settings | [Configuration](docs/configuration.md) |
| work on the code | [Development](docs/development.md) |

The [documentation index](docs/README.md) lists all pages.

## Contributing

Bug reports, ideas and pull requests are welcome. Please read the [contribution guidelines](CONTRIBUTING.md) first, and
report security problems as described in the [security policy](SECURITY.md).

## License

This plugin is licensed under the MIT License. See [LICENSE.md](LICENSE.md) for details.
