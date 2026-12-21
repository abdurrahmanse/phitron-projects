# Sylhet Dengue Risk Mapping

**Status:** Proposed two-stage study; Sylhet scope defined; no model has been trained or validated.

This project studies whether satellite environmental signals and weekly dengue surveillance records can identify upazila/ward-weeks at elevated dengue risk in Sylhet, Bangladesh, to support vector-control and public-health prioritization. Stage 1 uses licensed or public secondary data for an exploratory audit and preliminary baselines. Stage 2 uses partner-verified primary/primary-level surveillance and field observations for held-out local evaluation.

The intended contribution is better-targeted vector-control inspection and resource allocation—not individual diagnosis, a claim of reduced dengue incidence, or evidence that imagery alone proves transmission.

> **Scope note:** This folder name is retained as `dengue-vector-habitat-risk-mapping` for link continuity. Earlier drafts mixed close-range breeding-site photography with satellite + district-week surveillance; the scope decision is recorded in [docs/scope-decision.md](./docs/scope-decision.md). If a close-range habitat-photo study is pursued later, scope it as a separate companion protocol rather than mixing both designs.

See the [study proposal](./docs/study-proposal.md), [scope decision](./docs/scope-decision.md), [primary-data collection protocol](./docs/protocols/primary-data-collection.md), [secondary-data source register](./data/metadata/secondary-source-register.csv), [data dictionary](./data/metadata/data-dictionary.md), [notebook workflow](./notebooks/README.md), and [journal manuscript](./manuscripts/ieee-journal/manuscript.tex).

## Research questions

1. Can satellite environmental imagery plus weather and surveillance covariates distinguish high-risk upazila/ward-weeks in Sylhet better than persistence/climatology and tabular-only baselines?
2. Does adding imagery to tabular data improve ranking and calibration, and on which spatial, seasonal, or reporting subgroups does it fail?
3. How well do Stage 1 exploratory findings transfer to held-out Sylhet areas and/or future seasons evaluated in Stage 2?

## Research guardrails

- Use aggregated, de-identified surveillance data; suppress small cells and avoid household-level targeting.
- Pair modalities only through the documented key `area_week_id`.
- Split by time and/or geography (upazila/ward) so nearby weeks or sites do not leak across partitions.
- Report calibration, abstention, and uncertainty as well as ranking metrics.
- Do not claim reduced dengue incidence or causal effects without a separate prospective public-health evaluation.
- Obtain ethics/IRB guidance, local permission, and data-sharing approval before Stage 2 collection.
- Keep restricted data, precise household locations, and identifiers out of Git.

## Recommended workflow

1. Register every candidate secondary source and verify license, access, coverage, and granularity in the [secondary-source register](./data/metadata/secondary-source-register.csv).
2. Complete `stage-1-secondary/01-data-audit.ipynb`.
3. Complete `stage-1-secondary/02-preliminary-analysis.ipynb`.
4. Freeze the analysis plan, splits, metrics, and success thresholds in `configs/stage-1-secondary.yaml` and `configs/stage-2-primary.yaml` after Stage 1 review.
5. Complete ethics/permissions and data-sharing approvals, then assemble approved Stage 2 primary data under the [protocol](./docs/protocols/primary-data-collection.md).
6. Develop models using training/validation partitions only; freeze the model; run `stage-2-primary/02-heldout-evaluation.ipynb` once and record every deviation.

## Isolated environment

This project uses its own `.venv` directory and [requirements.txt](./requirements.txt); do not reuse another project's environment or install its dependencies globally. From this directory, create and populate the environment with:

```text
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
```

On Windows, use `py -m venv .venv` and `.venv\Scripts\python -m pip install -r requirements.txt`. In VS Code, select this project's `.venv` interpreter for its notebooks. The generated environment is ignored by Git.
