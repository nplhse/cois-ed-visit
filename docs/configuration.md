# Configuration

**Audience:** Operators of an installation.

The plugin works without any configuration. To change a value, create `config/packages/ed_visit.yaml` in the installation:

```yaml
ed_visit:
    matching:
        proposal_threshold: 0.60
```

Changed values for the matching apply from the next run on, existing links stay. To see the effect before, use
[`app:encounter:evaluate-matcher`](matching-runs.md#test-other-rules). `php bin/console config:dump-reference ed_visit` shows
every key with its limits.

| Key | Default | Meaning |
|-----|---------|---------|
| `matching.auto_accept_threshold` | 0.90 | Score from which a pair becomes an automatic link |
| `matching.proposal_threshold` | 0.50 | Score from which a pair is proposed for review; not higher than the automatic threshold |
| `matching.pass1` | 20 / 45 min, age ±2 | Pass 1 (EMS arrivals): minutes before and after the IVENA arrival, largest age difference |
| `matching.pass2` | 30 / 90 min, age ±5 | Pass 2 (remaining allocations), same keys as pass 1 |
| `matching.carry_over_retention_days` | 90 | Days kept match decisions wait for a successful run after a reprocess |
| `validation.score_bands` | 0.50, 0.70, 0.90, 0.99 | Lower bounds of the score bands in the validation report, strictly ascending |
| `validation.sample_size` | 20 | Default sample size per stratum and score band (1–200) |
| `plausibility.min_observations` | 10 | Observations a cell of the plausibility table needs before it gets learned points |
| `plausibility.learning.smoothing` | 1.0 | `α` in the [calculation of the points](plausibility-learning.md#how-the-points-are-calculated) |
| `plausibility.learning.shrinkage` | 10.0 | `k` in the same calculation: weight of the curated points |
| `plausibility.learning.fold` | `alternating_days` | How the days are split for the cross-check of a draft |

How long uploaded files are kept and which version of the data preparation tool is accepted are settings of the application
(`app.encounter`).
