# Neuro-Symbolic Tuberculosis Screening

**Status:** Proposed two-stage study; no model has been trained or validated.

Pair chest X-rays with structured symptoms and approved clinical features, then combine learned evidence with an inspectable, clinician-reviewed reasoning layer. Stage 1 uses suitable licensed secondary paired data; Stage 2 collects real-world paired data under clinical and ethics oversight.

The goal is auditable screening support, not autonomous diagnosis. See [proposal.md](./proposal.md), [the primary-data protocol](./data/primary/collection-protocol.md), and [the secondary-data register](./data/secondary/source-register.csv).

## Isolated environment

This project uses its own `.venv` directory and [requirements.txt](./requirements.txt); do not reuse another project's environment or install its dependencies globally. From this directory, create and populate the environment with:

```text
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
```

On Windows, use `py -m venv .venv` and `.venv\Scripts\python -m pip install -r requirements.txt`. In VS Code, select this project's `.venv` interpreter for its notebooks. The generated environment is ignored by Git.