# Data preparation

**Audience:** Hospitals that prepare an export, and operators.

Before an upload the hospital prepares its export with a tool that runs in the browser. The tool belongs to the application and
is described in its [documentation](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/04-features/encounter/data-preparation-tool.md). The plugin teaches it how to
handle ED visits:

| The plugin adds | Described in |
|---|---|
| The format of the prepared file | [Exchange format](exchange-format.md) |
| The translation of ORBIS exports | [ORBIS profile](orbis-profile.md) |
| The current list of MTS diagrams and indicators | [MTS catalog](mts-catalog.md) |
| The local map for codes of the hospital | below |

When it starts, the tool loads the MTS catalog from the application. Without a connection it uses the copy it was built with. A
line below the version says which one is in use.

## Local map

Every hospital has its own codes for departments and wards. They are written in a small JSON file, the local map. It is
optional, and each hospital loads its own file in the tool. Keep it next to the key file. It must not be uploaded or added to
a repository.

```json
{
    "format": "encounter-local-map",
    "version": 1,
    "profile": "orbis-mts",
    "hospital": "ZNA Musterklinik",
    "departments": {
        "INN XYZ": "<name of a department of the reference catalog>"
    },
    "stations": {
        "ITS XYZ": "icu",
        "IMC XYZ": "monitoring",
        "S1 XYZ": "ward"
    },
    "dispositions": {
        "<hospital-specific Entlassung text>": { "disposition": "admitted", "careLevel": "ward" }
    }
}
```

| Key | Meaning |
|---|---|
| `profile` | optional. A map for another profile is rejected |
| `departments` | code of the department → name of the department in the application |
| `stations` | code of the ward → `ward`, `monitoring`, `icu`, `or` or `unknown`, for patients admitted to the own hospital |
| `dispositions` | text of the discharge → disposition and, for `admitted` and `transferred_external`, the care level. Overrides the profile |

- Upper and lower case do not matter, and several spaces count as one.
- **Department names** have at most 64 characters and no `;` or `"`. A name that looks like a person or a date, for example
  "Word, Word" or "Dr. Word", would make the application reject the whole file.
- The tool warns about department names it does not know. The list is as old as the downloaded tool, so the import checks them
  again.
- Values without an entry are left empty. The report lists them as "Unmapped values", only on the screen.
