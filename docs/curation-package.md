# Curation package

**Audience:** Administrators and operators.

The [MTS catalog](mts-catalog.md) and the problem areas of the [plausibility table](plausibility.md) are maintained in the app.
A curation package carries them to another installation as one JSON file, for example to set up a new one or to add entries
that were checked on a test system.

**The import only adds.** It never changes or deletes anything. If something differs, it reports a conflict, and a person decides.

| In the package | Not in the package |
|---|---|
| curated diagrams and indicators | provisional and merged entries |
| aliases, also those from a merge | snapshots and learned points |
| assignments of indicators to diagrams | counts, hospitals, visits, users |
| problem areas with PZC codes and points | |

A package is not a backup.

## Move the data

1. On the source:

   ```bash
   php bin/console app:encounter:curation:export --notes="reviewed 2026-11"
   ```

   The command names the file it wrote. `--output=<file>` chooses another one.
2. Copy the file to the target, outside the folder of the release.
3. On the target, look at the additions and conflicts:

   ```bash
   php bin/console app:encounter:curation:import --source=<file>
   ```

4. Resolve the conflicts, then repeat step 3.
5. Import. The user is recorded in the audit log, by default the active administrator with the lowest ID:

   ```bash
   php bin/console app:encounter:curation:import --source=<file> --user=<id> --apply
   ```

6. If problem areas were added, there is a new draft of the plausibility table. Check and activate it in the tool "Plausibility
   table".

Importing the same package again changes nothing.

## Resolve conflicts

A single conflict stops the whole import before anything is written. The command shows both values and how to resolve it.

| Conflict | What to do |
|---|---|
| Same code, but another name or source | Correct one side in the back office |
| The entry is provisional on the target | Enter the values of the package and set it to `curated` |
| An alias exists as a provisional entry on the target | Merge the entry into the target of the alias, with the name of the alias |
| The code belongs to a merged entry or to another alias | Decide in the back office which one is right |
| Problem area with other names, or other points for the same diagram | Correct one side on the plausibility page |
| A PZC belongs to another problem area on the target | Move it on the plausibility page |

Entries that exist only on the target stay and are not reported. The format of the file and the exact rules are in
[Curation package for developers](development/curation-package.md).
