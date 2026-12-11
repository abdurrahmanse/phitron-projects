# Rice Crop Disease Detection

**Status:** Proposed two-stage study; no model has been trained or validated.

Pair real field/leaf photographs with structured agronomic observations such as crop stage, cultivar, and weather. Stage 1 uses licensed secondary image/tabular data for preliminary analysis; Stage 2 collects primary field images and paired observations for local evaluation. Candidate methods include a pretrained vision model fused with a tabular encoder.

The goal is accessible crop-health decision support, not unverified treatment advice. See the [study proposal](./docs/study-proposal.md), [primary-data collection protocol](./docs/protocols/primary-data-collection.md), [secondary-data source register](./data/metadata/secondary-source-register.csv), [notebook workflow](./notebooks/README.md), and [journal manuscript](./manuscripts/ieee-journal/manuscript.tex).

## Isolated environment

This project uses its own `.venv` directory and [requirements.txt](./requirements.txt); do not reuse another project's environment or install its dependencies globally. From this directory, create and populate the environment with:

```text
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
```

On Windows, use `py -m venv .venv` and `.venv\Scripts\python -m pip install -r requirements.txt`. In VS Code, select this project's `.venv` interpreter for its notebooks. The generated environment is ignored by Git.

## Research guardrails

- Use only licensed images and explicitly linked agronomic observations.
- Hold out farms or collection periods rather than random rows from the same farm.
- Obtain agronomist review for labels and domain-specific exclusions.
- Report macro-F1, per-class recall, calibration, robustness, and fusion benefit.
- Never turn model output into pesticide or treatment instructions.

## Recommended workflow

1. Register every secondary dataset and verify image/label licensing.
2. Complete `stage-1-secondary/01-data-audit.ipynb`.
3. Freeze the analysis plan and success thresholds in the Stage 1 configuration.
4. Collect only approved primary data and document field and label quality.
5. Run held-out evaluation once; record every deviation and no-result reason.