# Dengue Vector-Habitat Risk Mapping

**Status:** Proposed two-stage study; no model has been trained or validated.

Pair real-world photographs of potential mosquito-breeding sites with structured site-inspection and environmental records. Stage 1 uses licensed secondary image/tabular datasets for exploratory analysis; Stage 2 collects paired primary data for local evaluation. Candidate methods include a pretrained vision encoder, a tabular model, and calibrated multimodal fusion.

The intended contribution is to prioritize follow-up inspection and source reduction—not to infer disease transmission from an image. See the [study proposal](./docs/study-proposal.md), [primary-data collection protocol](./docs/protocols/primary-data-collection.md), [secondary-data source register](./data/metadata/secondary-source-register.csv), [notebook workflow](./notebooks/README.md), and [journal manuscript](./manuscripts/ieee-journal/manuscript.tex).

## Isolated environment

This project uses its own `.venv` directory and [requirements.txt](./requirements.txt); do not reuse another project's environment or install its dependencies globally. From this directory, create and populate the environment with:

```text
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
```

On Windows, use `py -m venv .venv` and `.venv\Scripts\python -m pip install -r requirements.txt`. In VS Code, select this project's `.venv` interpreter for its notebooks. The generated environment is ignored by Git.