# Curation package for developers

How to use a package is described in [Curation package](../curation-package.md).

## Format

```json
{
  "meta": {
    "format": "ivena-encounter-curation",
    "version": 1,
    "exported_at": "2026-11-14T12:00:00+00:00",
    "counts": { "diagrams": 40, "indicators": 70, "aliases": 1, "assignments": 0, "problem_areas": 24 },
    "checksum": { "algorithm": "sha256", "value": "…" },
    "app_version": "…",
    "source_environment": "staging",
    "notes": null
  },
  "diagrams": [
    { "code": "allergie", "german_name": "Allergie", "english_name": "Allergy", "source": "orbis_export" }
  ],
  "indicators": [],
  "aliases": [
    { "kind": "diagram", "code": "allergische_reaktion", "label": "Allergische Reaktion", "target_code": "allergie" }
  ],
  "assignments": [],
  "problem_areas": [
    {
      "code": "anaphylaxie", "german_name": "Anaphylaxie", "english_name": "Anaphylaxis",
      "pzc": [321], "diagrams": [{ "code": "allergie", "points": 3 }]
    }
  ]
}
```

- **Order:** keys, entries and lists have a fixed order. Two exports of the same data differ only in `meta.exported_at`.
- **Checksum:** SHA-256 of everything except `meta`, in a fixed JSON form. Spaces and line breaks in the file do not matter.
- **Version:** only version 1 is read.

## Validation

Every check runs before anything is written, and all problems are listed with their path in the file
(`problem_areas[2].pzc[0]`):

1. Format and version.
2. Structure: strict field types; unknown fields are rejected.
3. Field rules:
   - codes `a–z`, `0–9`, `_`, at most 64 characters;
   - names not empty;
   - source one of `orbis_export`, `mts_edition`, `manual`, `first_seen`;
   - PZC 0 … 999, not listed twice;
   - points 0 … 3.
4. Package rules:
   - counts and checksum match the content;
   - codes are unique per kind across entries and aliases, and area codes are unique;
   - alias targets, assignments and area rules name entries of the package;
   - a PZC belongs to at most one area.

## Rules of the import

Every row of the package is new, unchanged or a conflict.

**Entry** (kind, code), the first matching rule applies:

1. A curated entry with the same German name, English name and source → unchanged.
2. A curated entry with other values → conflict. A name difference under a stable code is a conflict, not an
   update: the import never changes an existing entry.
3. A provisional entry → conflict. The dry run states the values to set when curating it.
4. A merged entry, or an alias with this code → conflict.
5. Unknown code → new.

**Alias** (kind, code), the first matching rule applies:

1. An alias with the same code, label and target → unchanged. This holds even when the merged entry of that merge
   has the same code, so an instance's own export imports back without changes.
2. An alias with another label or target → conflict.
3. A provisional entry with this code → conflict. Merge it in the back office into the alias target, with the
   alias label as its German name, then import again.
4. A curated entry with this code, or a merged entry without a matching alias → conflict.
5. Unknown code → new.

**Assignments:** a missing one is added; assignments only the target has stay.

**Problem areas** are collections the import can add to:

| Package row | New (added) | Unchanged | Conflict |
|---|---|---|---|
| area (code) | missing: created with its PZC codes and rules | same German and English name | other names |
| PZC of an area | free on the target: added to the area | already in this area | belongs to another area on the target (the import does not move PZC codes) |
| rule (area, diagram) | missing: added | same points | other points |

## Writing

All additions are written in one transaction. The codes are taken from the package and not made again from the names, because a
name may have been corrected. If an import of visits creates an entry with the same code at the same moment, the transaction
fails and nothing is written. Run the import again then.

If problem areas changed, the draft of the plausibility table is built again (`PlausibilityCuration::rebuildSeedDraft()`).
Active, retired and learned snapshots stay as they are.

Every addition has its own audit entry with checksum, source and time of the export:

| Intent | Addition |
|---|---|
| `encounter.curation.entry_created` | diagram or indicator |
| `encounter.curation.alias_created` | alias |
| `encounter.curation.assignment_created` | diagram–indicator assignment |
| `encounter.curation.area_created` | problem area with its PZC codes and rules |
| `encounter.curation.area_extended` | PZC codes and rules added to an existing area |
| `encounter.curation.seed_draft_rebuilt` | seed draft created |
