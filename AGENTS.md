# AGENTS.md

Instructions for coding agents working on the ED visit plugin (`nplhse/cois-ed-visit`). People follow the same rules
through [CONTRIBUTING.md](CONTRIBUTING.md).

The plugin extends the application Collaborative IVENA Statistics. The rules of the application apply here too:
its [AGENTS.md](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/AGENTS.md) (working with the maintainer, plan first, ask instead of assuming, checks, commits,
pull requests, language). This file only adds what is specific to the plugin.

## The plugin and the application

- The plugin is a Symfony bundle (`EdVisitBundle`) in a Composer package that requires `nplhse/cois-plugin-api`
  ([ADR 057 of the application](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/02-architecture/decisions/057-plugins-as-separate-packages.md)).
- It uses only the [plugin API](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/02-architecture/plugin-api.md) of the application. `PluginBoundaryTest`,
  `PluginIntegrationSurfaceTest` and the plugin's `TranslationKeysTest` check it. If the plugin needs something that
  is not in the API, ask: the application gets a new hook first, and the test bundle uses it before the plugin does.
- The application never names the plugin. Do not add plugin names, routes, tables or parameters to the application.

## Conventions of the plugin

- Code lives in `src/` under `Cois\Plugin\EdVisit\…`, in the layers `Application`, `Domain`, `Infrastructure`, `UI`.
  Templates use the Twig namespace `@EdVisit`.
- Texts: own texts in the translation domain `EdVisit`, EN and DE together. General labels and labels of core data
  come from the domains of the application; do not copy them.
- Configuration: the tree `ed_visit:` of the bundle, parameters `ed_visit.*`.
- Migrations: only for the plugin's own tables, in `migrations/` with the namespace `Cois\Plugin\EdVisit\Migrations`.
  Generate them only with the plugin installed in the application, and never against a database that holds tables of
  plugins the target state does not include. A migration class name never changes once it is released.
- Never read the wall clock directly; use the clock of the application, as its AGENTS.md says.

## Branches and issues

- `main` is the only long-lived branch. Branch from it and open pull requests into `main`; merge commits only.
- Releases are version tags. Create a tag only when the maintainer asks for it.
- Do not write issue numbers in code comments: say the reason, or name the ADR. In commit messages, issues and pull
  requests write `nplhse/collaborative-ivena-statistics#123` for an issue of the application.
- A change that needs the application as well starts there: first the pull request of the application, then the one of the
  plugin.

## Checks

The tools and tests run inside a checkout of the application, with the plugin in `plugins/ed-visit`. `make install` adds the
plugin to that checkout, see [Tests and checks](docs/development.md#tests-and-checks). From the plugin folder:

| Command | Effect |
|---|---|
| `make test` | Plugin tests in the kernel of the application (`PATH_ARG` limits them) |
| `make test-js` | JavaScript tests |
| `make check` | PHPStan, Psalm, Rector, PHP-CS-Fixer, Twig, translation files, Prettier and ESLint with the rules of the application |
| `make security` | Psalm taint analysis: does user input reach queries or pages without a check |
| `make cs-fix`, `make js-fix` | Fix the code style of PHP and JavaScript |

Report what you ran and what you could not run.
