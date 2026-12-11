# Diabetic Retinopathy Screening

**Status:** Proposed two-stage study; no model has been trained or validated.

Pair retinal fundus photographs with approved, de-identified screening and clinical features. Stage 1 uses licensed secondary paired datasets for exploratory analysis; Stage 2 collects paired real-world data with clinical partners for local evaluation. Candidate methods include a pretrained retinal vision model and a tabular encoder with calibrated fusion.

The intended role is clinician-reviewed screening support, not diagnosis. See the [study proposal](./docs/study-proposal.md), [primary-data collection protocol](./docs/protocols/primary-data-collection.md), [secondary-data source register](./data/metadata/secondary-source-register.csv), [notebook workflow](./notebooks/README.md), and [journal manuscript](./manuscripts/ieee-journal/manuscript.tex).

## Isolated environment

This project uses its own `.venv` directory and [requirements.txt](./requirements.txt); do not reuse another project's environment or install its dependencies globally. From this directory, create and populate the environment with:

```text
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
```

On Windows, use `py -m venv .venv` and `.venv\Scripts\python -m pip install -r requirements.txt`. In VS Code, select this project's `.venv` interpreter for its notebooks. The generated environment is ignored by Git.