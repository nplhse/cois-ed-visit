# Upgrade

Steps to upgrade the ED visit plugin between versions. The steps of the application are in its
[upgrading guide](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/05-operations/upgrading.md).

## Compatibility

| Plugin version | Plugin API | Application versions |
|---|---|---|
| unreleased | ^1.0 | 0.6.0-beta or later, before 1.0 |

Application 0.5 contains the plugin, so the separate package cannot be installed there.

The migrations of the application before 1.0 may still create 15 tables of the plugin. `Version20261206161347` of the
plugin creates these tables and their reference data when all of them are missing and changes nothing when they exist. It
stops when only some exist. The plugin therefore works with both kinds of application versions
([#2755](https://github.com/nplhse/collaborative-ivena-statistics/issues/2755)).

## Remove the plugin

Without the bundle the application still boots and works: the encounter import offers the other registered
schemas (or is hidden without any), the data preparation tool lists only their contributions, the conflict page
shows candidates without a visit link, and the admin menu drops the MTS catalog. The tables stay, with their data.
Without the bundle no entity maps them, so `doctrine:migrations:diff` and `doctrine:schema:update` propose to
drop them ([#1372](https://github.com/nplhse/collaborative-ivena-statistics/issues/1372)): remove those statements from a generated migration, or drop the tables on purpose once the data
is no longer needed.

## To v0.1.0

The plugin is not released yet. `v0.1.0` is the first release as a package of its own. It needs application 0.6.0 or
later; in application 0.5 the plugin is part of the application. The release follows application 0.6.0
([ADR 061 of the application](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/02-architecture/decisions/061-application-installations-and-plugins.md)).
