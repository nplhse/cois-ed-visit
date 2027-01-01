# Exchange format `ed_visit`

**Audience:** People who build an export for another hospital information system, and developers.

An ED visit reaches the application as a text file in this format, version 1. Usually the
[data preparation tool](data-preparation.md) writes it from an export of the hospital. Every other program may write it too,
as long as the file follows this page. How ORBIS exports are translated is described in [ORBIS profile](orbis-profile.md).

The format contains no names, no dates of birth and no free text. Case numbers appear only as pseudonyms.

## File

- UTF-8, columns separated by `;`, lines end with LF or CRLF.
- Line 1 is the manifest, line 2 the header, then one line per visit.
- The header must match the version exactly. Empty cells mean "not documented".

```
#encounter-exchange;schema=ed_visit;schema_version=1;profile=orbis-mts;profile_version=1;tool=0.3.0;key_check=<hex>;fingerprint=ed-visit:v1;rows=<n>
```

| Manifest key | Meaning | The file is rejected when |
|---|---|---|
| `schema`, `schema_version` | format and version of the file | unknown |
| `profile`, `profile_version` | source the file was made from | – |
| `tool` | version of the tool | older than the application allows |
| `key_check` | check value of the [key](#visit-fingerprint) | the hospital uses another key |
| `fingerprint` | rule for the pseudonym of the visit | unknown |
| `rows` | number of visits | it does not match |

All eight keys are required. Additional keys are ignored. What else leads to a rejection is described in the
[import rules of the application](https://github.com/nplhse/collaborative-ivena-statistics/blob/develop/docs/04-features/encounter/README.md#import).

## Fields

Times have the form `YYYY-MM-DDTHH:MM` in German local time.

| Group | Field | Type / values | Required |
|---|---|---|---|
| keys | `visit_fingerprint` | pseudonym of the visit, see [Visit fingerprint](#visit-fingerprint) | yes |
| | `case_key` | pseudonym of the case number, see [Visit fingerprint](#visit-fingerprint) | yes |
| demographics | `age` | integer 0–130 in years, as the source documents it (0 for infants, ages above 99 kept) | yes |
| | `gender` | `M`, `F`, `X` | yes |
| arrival | `arrival_mode` | `self`, `ambulance`, `patient_transport`, `physician_vehicle`, `other`; the application derives the arrival route from it | no |
| | `referral_source` | `self`, `ems`, `emergency_physician`, `hospital_transfer`, `physician`, `kv_practice`, `other` | no |
| | `admission_type` | `emergency`, `elective` | no |
| | `case_status` | `outpatient`, `inpatient`, `pre_inpatient`, `post_inpatient` | no |
| times | `ed_admission_at` | timestamp | one of the two (rows without both are skipped by the tool) |
| | `first_assessment_contact_at` | timestamp | one of the two |
| | `assessment_start_at`, `assessment_end_at` | timestamp | no |
| | `physician_target_at` | timestamp (latest physician contact by MTS target time) | no |
| | `first_physician_at` | timestamp | no |
| | `treatment_end_at` | timestamp | no |
| | `ed_discharge_at` | timestamp | no |
| | `admin_admission_at`, `admin_discharge_at`, `pre_inpatient_admission_at` | timestamp | no |
| triage | `mts_category` | `red`, `orange`, `yellow`, `green`, `blue` | no |
| | `mts_diagram` | MTS diagram code (catalog) | no |
| | `mts_indicator` | MTS indicator code (catalog) | no |
| | `pain_score` | integer 0–10 | no |
| | `retriage_category`, `retriage_diagram`, `retriage_indicator`, `retriage_at` | as above | no |
| disposition | `disposition` | `home`, `to_physician`, `kv_practice`, `against_advice`, `left_before_completion`, `admitted`, `transferred_external`, `died`, `other` | no |
| | `care_level` | for `admitted` and `transferred_external`: `ward`, `monitoring`, `icu`, `or`, `unknown`; otherwise empty | no |
| | `admitting_department` | name of a department of the application, at most 64 characters | no |
| vitals | `vitals_reference` | `admission_measurement` (measured at the admission, needs `vitals_measured_at`) or `documented_initial` (first documented value, time not assured) | if any vital is set |
| | `vitals_measured_at` | timestamp; only with `admission_measurement` | no |
| | `bp_systolic`, `bp_diastolic` | mmHg, 40–300 / 20–200 | no |
| | `heart_rate` | /min, 20–300 | no |
| | `temperature` | °C, 25.0–45.0, at most one decimal | no |
| | `respiratory_rate` | /min, 3–80 | no |
| | `glucose` | mg/dl, integer, 10–1500 (no decimals) | no |
| | `spo2` | %, 30–100 | no |
| | `gcs` | 3–15 | no |
| flags | `work_accident` | `1` (documented yes) or empty (not documented, unknown); there is no value for "no" | no |
| | `tetanus_protected` | `1` (documented yes) or empty (not documented, unknown) | no |
| | `isolation` | comma-separated codes: `gastroenteritis`, `clostridioides`, `covid19`, `mdro`, `mrsa`, `esbl`, `pseudomonas`, `tb`, `other` | no |

## Rules for values

- **One wrong value rejects the row**, not the file. Limits are inclusive.
- **Time of arrival:** at least one of `ed_admission_at` and `first_assessment_contact_at` is needed.
- **Vital signs** outside their limits are left empty by the tool, which counts them in its report. The application would
  reject the row.
- **Glucose** is a whole number. The tool rounds half up: 99.5 becomes 100, 99.49 becomes 99.
- **Admitted or transferred:** `admitted` means the own hospital, `transferred_external` another one. If the ward is not
  known, `care_level` is `unknown`.
- **Department:** the name must be a department of the application. Upper and lower case do not matter. An unknown or
  ambiguous name rejects the row.
- **Durations** are not part of the format. The application calculates them from the times.

**Codes for MTS diagrams and indicators** are made from the German name: lower case, umlauts written out (ä becomes ae),
every other character becomes `_`, cut at 64 characters, without `_` at the start and the end. Example: "Abdominelle
Schmerzen bei Erwachsenen" becomes `abdominelle_schmerzen_bei_erwachsenen`. A code may contain `a–z`, `0–9` and `_`. Unknown
codes are accepted and appear as provisional entries in the [MTS catalog](mts-catalog.md).

## Visit fingerprint

The fingerprint recognises a visit when it is exported again, without revealing the case number. It is calculated with a
secret key that stays in the hospital:

```
anchor_source     = "assessment" if the first assessment contact is set, else "admission"
anchor            = that time with seconds, YYYY-MM-DDTHH:MM:SS
case_number       = digits of the case number, leading zeros kept
visit_fingerprint = hex(HMAC-SHA256(key, "ed-visit:v1|" + case_number + "|" + anchor_source + "|" + anchor))
case_key          = hex(HMAC-SHA256(key, "case:v1|" + case_number))
```

- If the source has no seconds, use `:00`.
- Visits without a case number or without both times cannot be exchanged. The tool skips and counts them.
- All plugins for hospital data use the same `case_key`, so their records of one case come together.

**Known limit:** if the first assessment contact is added later, the fingerprint changes. The import then reports a suspected
duplicate, because the case key is the same and the times are at most 15 minutes apart. Two visits of one case with exactly the same time would get the same
fingerprint.
