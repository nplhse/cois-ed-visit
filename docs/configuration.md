# Configuration

**Audience:** Operators of an installation.

The plugin has its own configuration `ed_visit:` (`EdVisitBundle::configure()`). The application sets no value, so
the defaults below apply. To change a value, create `config/packages/ed_visit.yaml` in the installation; a changed
matching value applies from the next matching run on, existing links stay. `bin/console config:dump-reference ed_visit`
shows every key with its limits.

| Key | Default | Meaning |
|-----|---------|---------|
| `matching.auto_accept_threshold` | 0.90 | Score from which a pair becomes an automatic link (decision 001) |
| `matching.proposal_threshold` | 0.50 | Score from which a pair is proposed for review; not higher than the automatic threshold |
| `matching.pass1` | 20 / 45 min, age ±2 | Pass 1 (EMS arrivals): minutes before and after the IVENA arrival, largest age difference |
| `matching.pass2` | 30 / 90 min, age ±5 | Pass 2 (remaining allocations), same keys as pass 1 |
| `matching.carry_over_retention_days` | 90 | Days kept match decisions wait for a successful run after a reprocess (decision 004) |
| `validation.score_bands` | 0.50, 0.70, 0.90, 0.99 | Lower bounds of the score bands in the validation report, strictly ascending |
| `validation.sample_size` | 20 | Default sample size per stratum and score band (1–200) |
| `plausibility.min_observations` | 10 | Observations a cell of the plausibility table needs before it gets learned points (decision 003) |
| `plausibility.learning.smoothing` | 1.0 | Laplace pseudo count of the learning job |
| `plausibility.learning.shrinkage` | 10.0 | Pseudo observations of the seed points |
| `plausibility.learning.fold` | `alternating_days` | Split of the cross-fitted replay |

The services read them as the parameters `ed_visit.matching.*`, `ed_visit.validation.*` and
`ed_visit.plausibility.*`. The upload file retention and the version of the data preparation tool stay in the
application configuration `app.encounter`.
