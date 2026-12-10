# Bangladesh AI/ML Research Portfolio

This workspace contains five proposed, multimodal research projects. Each pairs image data with tabular observations and follows the same two-stage research protocol. These are project proposals and scaffolds—not completed studies or validated systems.

## Project portfolio

| Project | Image modality | Tabular modality | Research contribution |
|---|---|---|---|
| `dengue-vector-habitat-risk-mapping` | Field photographs of potential mosquito-breeding sites | Site inspections and environmental observations | Prioritize follow-up inspection and source reduction |
| `diabetic-retinopathy-screening` | Retinal fundus photographs | Approved, de-identified screening and clinical features | Evaluate clinician-reviewed screening support |
| `neuro-symbolic-tuberculosis-screening` | Chest X-rays | Symptoms, exposure history, and approved clinical features | Combine multimodal evidence with inspectable clinical rules |
| `flood-inundation-early-warning` | Primary flood-scene photographs; secondary satellite imagery | Rainfall, water levels, terrain, and exposure | Support local flood assessment and preparedness |
| `rice-crop-disease-detection` | Field and leaf photographs | Crop stage, cultivar, soil, and weather observations | Support earlier crop-health assessment |

Candidate model families include pretrained vision encoders, tabular models, multimodal fusion, temporal/geospatial models, and— for TB screening—a neuro-symbolic reasoning layer. Model selection must follow dataset, licensing, compute, and validation review.

## Two-stage research protocol

1. **Stage 1 — Secondary-data exploratory study:** use licensed external datasets, such as research repositories or Kaggle, to inspect data quality and produce preliminary image-only, tabular-only, and fused baselines. Record dataset provenance, version, license, labels, and modality linkage. Do not claim local validity from these results.
2. **Stage 2 — Primary-data study:** collect real-world images and paired tabular observations under a documented protocol, required permissions, and ethics review. Freeze model choices and the evaluation plan after Stage 1. Evaluate on a held-out primary-data cohort without tuning on its test set.

Use only genuinely linked image/tabular records; never fabricate missing modality pairs. If a secondary source has images but no compatible table, use it only for clearly labeled image-only work or exclude it from fusion experiments.

## Standard project structure

```text
project-name/
├── README.md
├── proposal.md
├── .venv/                # Local, project-specific virtual environment; do not commit
├── requirements.txt      # Dependencies installed into this project's .venv
├── configs/
│   ├── stage-1-secondary.yaml
│   └── stage-2-primary.yaml
├── data/
│   ├── primary/
│   │   ├── images/
│   │   └── tabular/
│   └── secondary/
│       ├── images/
│       └── tabular/
├── experiments/          # Separate logs for both stages
├── notebooks/            # All project analysis and modeling notebooks
│   ├── 01-secondary-data-audit.ipynb
│   ├── 02-secondary-preliminary-analysis.ipynb
│   ├── 03-primary-development.ipynb
│   └── 04-primary-heldout-evaluation.ipynb
├── presentations/        # Proposal, stage reviews, and final defense
├── reports/              # IEEE journal manuscript and references
├── results/
│   ├── stage-1-secondary/
│   └── stage-2-primary/
```

All project work is organized in Jupyter notebooks; standalone `.py` source and test files are not part of this structure. Model-workflow notebooks include only the minimal shared package imports; no training logic or research results have been added.

## Isolated project environments

Each project has its own `.venv` directory at the project root. Create it locally; do not commit or share it. The repository-level `.gitignore` already excludes `.venv/` directories. Each project's `requirements.txt` is independent and includes the shared notebook and deep-learning stack: `ipykernel`, PyTorch/`torchvision`, NumPy, pandas, scikit-learn, matplotlib, and Pillow. Add any further project-specific dependencies there as methods are finalized.

From a project directory on macOS/Linux:

```text
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
```

On Windows:

```text
py -m venv .venv
.venv\Scripts\python -m pip install -r requirements.txt
```

Open the individual project folder in VS Code and select its `.venv` Python interpreter as the notebook kernel. Install packages only through that environment's Python; do not install project dependencies globally or share one environment between projects.

## Research and publication standards

Keep raw and processed data distinct, maintain an image manifest and dataset-source register, and document transformations and random seeds. Split by participant, site, geography, or time as appropriate to prevent leakage. Keep identifiable or restricted data out of Git. Obtain data rights, consent, ethics approval, and domain-expert review before collecting or using sensitive data. Use the included IEEE conference-style manuscript scaffold and replace its placeholders with verified methods, results, citations, and author information before submission.
