# Notebook Workflow

All analysis and model development for this project belongs in the staged Jupyter notebooks. Modeling notebooks begin with minimal imports from the shared environment; no training logic or research results have been added yet.

1. `stage-1-secondary/01-data-audit.ipynb` — document source, license, version, geography/week coverage, missingness, label/linkage validity, and boundary changes for Sylhet `area_week_id` data.
2. `stage-1-secondary/02-preliminary-analysis.ipynb` — conduct exploratory analysis and preliminary baselines (persistence/climatology, tabular, image-only if imagery is available, and fused) using secondary data with time/geography holdouts.
3. `stage-2-primary/01-model-development.ipynb` — prepare approved partner-verified primary data and develop using training/validation partitions only.
4. `stage-2-primary/02-heldout-evaluation.ipynb` — evaluate the frozen analysis once on the held-out primary cohort; do not tune on test data.

For reproducibility, record the data version, source-register version, configuration path, split unit, and random seed in the relevant notebook. Keep restricted data and identifying information out of version control. See `data/metadata/data-dictionary.md` for `area_week_id` and field definitions.
