# MTS catalog for developers

What the catalog is for is described in [MTS catalog](../mts-catalog.md).

| Part | Where |
|---|---|
| Reading and resolving codes | `MtsCatalog`, `MtsCatalogQuery` |
| Changes in the back office | `MtsCatalogCuration` |
| Provisional entries of an import | `MtsCatalogFirstSeenWriter` |
| Hospitals whose visits are counted in the glossary | `EncounterCountScopeResolver` |

**Tables:** `encounter_mts_diagram`, `encounter_mts_indicator`, `encounter_mts_alias` and `encounter_mts_diagram_indicator`.

- **Visits store the code of the source** without a foreign key, also when it is an alias. Every stored code therefore stays
  valid.
- **Resolving takes one step:** a curated or provisional entry stands for itself, a merged entry or an alias for its target. A
  code that leads to nothing is shown as a code.
- **Parallel imports** of the same new code create one entry (`ON CONFLICT DO NOTHING`). If an import fails, its new entries are
  rolled back with it. The entry does not store which hospital sent the code.
- `MtsCatalog::code()` makes codes exactly as the data preparation tool does.
- Audit intents: `encounter.mts_catalog.*`.

## Catalog for the data preparation tool

`GET /data-prep/mts-catalog.json` returns the curated entries and the aliases that lead to them. It needs no login and only
reads:

```json
{
    "format": "encounter-mts-catalog",
    "version": 1,
    "id": "mts-de",
    "diagrams": [{ "code": "thoraxschmerz", "name": "Thoraxschmerz", "englishName": "Chest pain" }],
    "indicators": [{ "code": "heiss", "name": "Heiß", "englishName": null }],
    "aliases": { "diagrams": { "brust_schmerzen": "thoraxschmerz" }, "indicators": {} }
}
```

The answer may be cached for five minutes and has an `ETag`. The tool loads it once at the start, without cookies. If the answer
is missing or invalid, it uses its built-in copy, made from `src/Application/Catalog/mts-de.json`.
