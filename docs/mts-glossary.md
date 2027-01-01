# MTS glossary

The glossary in the help explains the codes of the Manchester Triage System (MTS) that appear in the data. It is under Help,
Glossary, "Manchester Triage System" and has one page per diagram.

## What it shows

- **Categories** with the target time from the first assessment contact to the first physician contact: red 0, orange 10,
  yellow 30, green 90 and blue 120 minutes.
- **Diagrams and indicators** with their German name and, if there is one, an English name. Indicators have no English names at
  first, because most of them have no generally known translation.
- **Names only.** The texts and flowcharts of the MTS are protected by copyright and are not part of the plugin.
- **The page of a diagram** lists the indicators that belong to it.

Administrators can change names and add entries, see [MTS catalog](mts-catalog.md).

## Counts

Every registered user can read the definitions. Counts appear only for people with access to the encounter data of a hospital
and cover only their hospitals. Administrators with the beta role see the sum of all hospitals.

- **Counted** are all stored visits by their initial triage, without a limit of the period. A second triage does not count.
- A visit without a value is not counted for that code.
- A merged code counts for the entry it was merged into.
- Numbers are exact, 0 is shown as a dash.

On the page of a diagram, people with access also see which indicators occurred together with it. "Not assigned in the
catalog" means that the pair occurs in the data but is not defined. "Not in the catalog" means that the code is unknown.
