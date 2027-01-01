# ORBIS profile

**Audience:** Hospitals with ORBIS, and developers of other profiles.

The profile `orbis-mts` tells the [data preparation tool](data-preparation.md) how to translate the MTS export of ORBIS into the
[exchange format](exchange-format.md). The names of the columns are those of the export.

**The export** is a text file in the encoding cp1252 with `;` between quoted cells. Times have the form
`dd.mm.yyyy  HH:MM:SS` with two spaces.

## Columns

Everything marked "dropped" never leaves the computer of the hospital.

| ORBIS column | Treatment |
|---|---|
| `Fallnummer` | input of `visit_fingerprint` and `case_key` |
| `Patientenname`, `Geburtsdatum`, `Fall-ID` | dropped. The date of birth is only used inside the tool when the age is missing |
| `Arzt des Erstkontakt`, `Ersteinschätzer`, `Zweiteinschätzer`, `VerantwortlicherArzt`, `VerantwortlichePflege` | dropped (staff) |
| `Grund des Kommens`, `Bemerkung`, `Allergien`, `GrundUeberschreitungAK`, `GrundManuelleAenderungAK`, `AnmerkungDauerAufenthalt`, `IsolationSonstiges` | dropped (free text) |
| `CEDIS Vorstellungsgrund` | dropped |
| `Wochentag`, duration columns (`… bis …`, `Gesamtaufenthaltsdauer`) | dropped (derived) |
| `Entlassende Fachrichtung`, `PrimaereFachrichtungCode`, `Ambulanzkürzel Schein`, `Stat_Station` | dropped (hospital-internal units); `Stat_Station` only feeds `care_level` via the local map |
| `GeriatrischesAssessment`, `BegruendungHerabtriagierung`, `weitere Stammdaten`, `Konsile`, `SchmerzBeiEntlassung`, `LeftWithoutBeingSeen`, `Schwanger` | dropped |
| `Alter` | `age` |
| `Geschlecht` | `gender` |
| `Transport` | `arrival_mode` |
| `Einweisung` | `referral_source` |
| `Notfallpatient - Elektivpatient` | `admission_type` |
| `Fallstatus` | `case_status` |
| `Aufnahme ZNA`, `Erstkontakt Ersteinschätzung`, `Ersteinschätzung Beginn`/`Ende`, `spätester Arztkontakt`, `Erstkontakt Arzt`, `Behandlungsende`, `Entlassungszeit`, `admin. Fall-Aufnahmedatum`, `admin. Fall-Entlassdatum`, `vorstat. Aufnahmedatum` | time fields |
| `MTS Einstufung`, `MTS Diagramm`, `Indikator`, `Schmerzskala-Einstufung` | triage fields |
| second-assessment columns | `retriage_*` |
| `Entlassung` | `disposition` and, with the local map, `care_level` |
| `Stat_Fachrichtung`, `Med. Fachabteilungskürzel` | `admitting_department` via the local map |
| `Blutdruck`, `Puls`, `Temperatur`, `Atemfrequenz`, `Blutzucker`, `Sauerstoffsaettigung`, `GCS` | vital signs without their units |
| `BG`, `Tetanusschutz` (`ja` / empty) | `work_accident`, `tetanus_protected` (`ja` → `1`, anything else → empty) |
| `Isolation`, `Infektiös` | `isolation` |

ORBIS exports no time of measurement for vital signs. The profile therefore marks them as `documented_initial`, and the pages
show them as "documented first value".

## Values

| Column | Source values → code |
|---|---|
| `Geschlecht` | `M` → `M`, `W` → `F`, `D` → `X` |
| `Transport` | `Ohne` → `self`, `RTW` → `ambulance`, `KTW` → `patient_transport`, `NAW/NEF/ITW` → `physician_vehicle`, `Anderes` → `other` |
| `Einweisung` | `Ohne` → `self`, `Rettungsdienst` → `ems`, `Notarzt` → `emergency_physician`, `Klinik/Verlegung` → `hospital_transfer`, `Vertragsarzt/Praxis` → `physician`, `KV-Notfallpraxis am Krankenhaus` → `kv_practice`, `Andere` → `other` |
| `Notfallpatient - Elektivpatient` | `Notfallpatient` → `emergency`, `Elektivpatient` → `elective` |
| `Fallstatus` | `ambulant` → `outpatient`, `stationär` → `inpatient`, `vorstationär` → `pre_inpatient`, `nachstationär` → `post_inpatient` |
| `MTS Einstufung`, `MTS Einstufung Zweiteinschätzung` | `rot`, `orange`, `gelb`, `grün`, `blau` → `red`, `orange`, `yellow`, `green`, `blue` (`mts_category`, `retriage_category`) |
| `MTS Diagramm`, `ZweiteinschaetzungDiagramm` | `mts_diagram`, `retriage_diagram` (catalog) |
| `Indikator`, `ZweiteinschaetzungIndikator` | `mts_indicator`, `retriage_indicator` (catalog, `-- keine --` → empty) |
| `Zweiteinschätzung` (twice), `spätester Arztkontakt Zweiteinschätzung` | dropped, `retriage_at` stays empty |
| `BegruendungHerabtriagierung` | dropped (free text) |
| `Isolation`, `Infektiös` | `Gastroenteritis`, `Clostridien`, `COVID-19` / `COVID-19 Positiv`, `Multiresistente Erreger`, `MRSA`, `ESBL`, `Pseudomonaden`, `TBC`, `Sonstiges / Kommentar` → `gastroenteritis`, `clostridioides`, `covid19`, `mdro`, `mrsa`, `esbl`, `pseudomonas`, `tb`, `other` |

## Discharge

The column `Entlassung` gives the disposition and the care level:

| Text | Disposition | Care level |
|---|---|---|
| `Entlassung nach Hause` | `home` | |
| `Entlassung zu weiterbehandelnden Arzt` | `to_physician` | |
| `Weiterleitung an KV-Notdienstpraxis` | `kv_practice` | |
| `Entlassung gegen ärztlichen Rat` | `against_advice` | |
| `Behandlung durch Pat. abgebrochen` | `left_before_completion` | |
| `Verlegung intern: Normalstation` / `Überwachung` / `OP / Intervention` | `admitted` | `ward` / `monitoring` / `or`, overridden by the station map (for example ITS → `icu`) |
| `Verlegung extern: Normalstation` / `Überwachung` / `OP / Intervention` | `transferred_external` | `ward` / `monitoring` / `or` |
| `Verstorben` | `died` | |
| `Sonstiges` | `other` | |

`icu` and the departments come from the [local map](data-preparation.md#local-map) of the hospital, because their codes are
different in every hospital. A value that no map knows is left empty or `unknown` and listed in the report of the tool.
