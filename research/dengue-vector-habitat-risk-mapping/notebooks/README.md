# Notebook Workflow

All analysis and model development for this project belongs in the staged Jupyter notebooks. Modeling notebooks begin with minimal imports from the shared environment; no training logic or research results have been added.

1. `01-secondary-data-audit.ipynb` — document source, license, version, labels, and valid image/tabular linkage.
2. `02-secondary-preliminary-analysis.ipynb` — conduct exploratory analysis and preliminary baselines using secondary data.
3. `03-primary-development.ipynb` — prepare approved primary data and develop using training/validation partitions only.
4. `04-primary-heldout-evaluation.ipynb` — evaluate the frozen analysis once on the held-out primary cohort; do not tune on test data.

For reproducibility, record the data version, configuration, split unit, and random seed in the relevant notebook. Keep restricted data and identifying information out of version control.