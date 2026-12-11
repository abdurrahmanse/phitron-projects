# Neuro-Symbolic Tuberculosis Screening

**Status:** Proposed two-stage study; no model has been trained or validated.

Pair chest X-rays with structured symptoms and approved clinical features, then combine learned evidence with an inspectable, clinician-reviewed reasoning layer. Stage 1 uses suitable licensed secondary paired data; Stage 2 collects real-world paired data under clinical and ethics oversight.

The goal is auditable screening support, not autonomous diagnosis. See the [study proposal](./docs/study-proposal.md), [primary-data collection protocol](./docs/protocols/primary-data-collection.md), [secondary-data source register](./data/metadata/secondary-source-register.csv), [notebook workflow](./notebooks/README.md), and [journal manuscript](./manuscripts/ieee-journal/manuscript.tex).

## Isolated environment

This project uses its own `.venv` directory and [requirements.txt](./requirements.txt); do not reuse another project's environment or install its dependencies globally. From this directory, create and populate the environment with:

```text
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
```

On Windows, use `py -m venv .venv` and `.venv\Scripts\python -m pip install -r requirements.txt`. In VS Code, select this project's `.venv` interpreter for its notebooks. The generated environment is ignored by Git.

## Research guardrails

- Use only licensed, de-identified data with approved clinical labels.
- Keep patient linkage pseudonymous and direct identifiers outside the repository.
- Test held-out patients or sites and document cross-source domain shift.
- Version clinician-reviewed symbolic rules separately from learned model weights.
- Report sensitivity, false positives, calibration, uncertainty, and subgroup performance.

## Recommended workflow

1. Register every secondary dataset and verify imaging and clinical-feature licensing.
2. Complete `stage-1-secondary/01-data-audit.ipynb`.
3. Freeze the analysis plan and clinical-rule review status.
4. Collect or receive only approved primary data and document provenance.
5. Run held-out evaluation once; record every deviation and no-result reason.