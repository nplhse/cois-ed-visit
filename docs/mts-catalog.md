# MTS catalog

**Audience:** Administrators of an installation.

The catalog holds the names of the MTS diagrams and indicators. The plugin brings 40 diagrams and 70 indicators. The catalog is
data that can be maintained in the back office, because the names in the exports of hospitals change over time. The reasons
are in [ADR 002](decisions/002-mts-catalog-as-maintained-data.md).

You find it in the back office under Data, "MTS catalog". Every change is recorded in the audit log.

## New codes from imports

If an import contains an unknown code, the visit is stored anyway and the code gets a **provisional** entry. Its name is the
code until somebody edits it. Look at these entries from time to time. For each one there are two ways:

| The code is | Do this |
|---|---|
| a new diagram or indicator | Enter the name and set the status to `curated` |
| another spelling of an existing one | Merge it into the existing entry |

After a **merge** the old code still works and counts for the other entry. The stored visits are not changed. A merge can be
undone. It is refused while the entry has assignments, other codes point to it or the
[plausibility table](plausibility.md) uses it.

## Edit entries

- The code is made from the German name when an entry is created. It never changes, also when the name is corrected.
- Entries cannot be deleted.
- An **alias** is another spelling that leads to an entry. It can be created before the spelling occurs in an import.
- If a code already exists, the form says whether it is the same name or a different one with the same code.
- **Assignments** define which indicators belong to which diagram.

## Where the catalog is used

- in the [glossary](mts-glossary.md), the statistics and the visit pages,
- in the [data preparation tool](data-preparation.md), which loads it from the application. Provisional entries are left out
  there, because nobody has checked them yet.

To take the catalog to another installation, use a [curation package](curation-package.md).

**Codes of older visits:** if visits were stored before provisional entries existed, this command creates the missing ones. It can
be repeated:

```bash
php bin/console app:encounter:mts-catalog:backfill-first-seen --apply
```
