# Learning the plausibility table

**Audience:** Operators of an installation and catalog reviewers.

The [plausibility table](plausibility.md) can be improved with links that are known to be right. The learning job calculates
points from them and stores the result as a draft. It never changes the active snapshot.

## Run it

Use the button "Learn draft" in the tool "Plausibility table", or the console:

```bash
php bin/console app:encounter:learn-plausibility --from=2026-10-01 --to=2026-12-31 --apply
```

The button uses all data and runs within the web request. For many hospitals or months use the console. Without suitable
pairs no draft is created.

## What it learns from

| | Pairs |
|---|---|
| Positive examples | Pairs a person confirmed, and automatic links that did not need the bonus |
| Counter-examples | The other candidate visits of the same allocations |
| Never used | Automatic links that only exist because of the bonus. Otherwise the table would confirm itself |

Visits without a diagram and allocations without a PZC add nothing.

## How the points are calculated

For every combination the job compares how often the diagram occurs in positive examples and in counter-examples of the same
PZC or problem area:

1. `raw = log2(((p + α) / (P + α·K)) / ((n + α) / (N + α·K)))`
2. `value = ((p + n) · raw + k · seed) / (p + n + k)`
3. The points are `value`, rounded and limited to 0 to 3.

`p` and `n` are the positive examples and counter-examples of the combination, `P` and `N` those of the whole PZC or area,
and `K` is the number of different diagrams there. `α` avoids a division by zero. `seed` are the points of the curated
table, and `k` says how strongly they count: with few observations the result stays close to them.

A combination with fewer than 10 observations gets no learned points. It keeps the curated ones, or the problem area
applies. The values for `α`, `k` and the minimum are in the [configuration](configuration.md).

## Check the draft before you activate it

The snapshot page contains a report. It runs the matcher again over the learning period and compares four variants: without
bonus, with the active snapshot, with the draft, and with the draft **cross-checked**. For each one it shows

- how many allocations get an automatic link, only a proposal, or neither,
- how many automatic links needed the bonus,
- how many automatic links agree with the decisions of people or contradict them.

The cross-checked variant is the honest one. The days are split into two halves, and each half is calculated with a table
that was learned from the other half. The plain draft looks better than it is, because it is tested on the data it learned
from.

The report shows only the hospitals you may review. Administrators see all hospitals and the total. Counts per combination are
never shown.
