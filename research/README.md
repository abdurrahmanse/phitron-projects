# Bangladesh AI/ML Research Portfolio

This workspace contains five proposal-stage, multimodal research projects. Each pairs image data with tabular observations and follows the same two-stage research protocol. These are research scaffolds, not completed studies or validated clinical, public-health, or operational systems.

## Portfolio status

| Project | Intended contribution | Stage 1 | Stage 2 | Reproducible evidence |
|---|---|:---:|:---:|:---:|
| [Sylhet dengue risk mapping](./dengue-vector-habitat-risk-mapping/) | Prioritize vector-control planning in Sylhet | Planned | Planned | No training or test results |
| [Diabetic retinopathy screening](./diabetic-retinopathy-screening/) | Support clinician-reviewed screening triage | Planned | Planned | No training or test results |
| [Flood inundation early warning](./flood-inundation-early-warning/) | Complement official flood warnings | Planned | Planned | No training or test results |
| [Neuro-symbolic tuberculosis screening](./neuro-symbolic-tuberculosis-screening/) | Provide auditable screening support | Planned | Planned | No training or test results |
| [Rice crop disease detection](./rice-crop-disease-detection/) | Support earlier crop-health assessment | Planned | Planned | No training or test results |

> **Evidence policy:** no project is complete until licensed source provenance, real paired data, frozen analysis settings, held-out evaluation, uncertainty, and domain review are documented.

## Project portfolio

| Project | Image modality | Tabular modality | Research contribution |
|---|---|---|---|
| `dengue-vector-habitat-risk-mapping` | Satellite environmental imagery | Weekly dengue surveillance, weather, and geographic covariates | Prioritize vector-control and public-health resource allocation in Sylhet |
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
├── README.md                    # Project overview and scope
├── docs/
│   ├── study-proposal.md
│   └── protocols/
│       └── primary-data-collection.md
├── .venv/                # Local, project-specific virtual environment; do not commit
├── requirements.txt      # Dependencies installed into this project's .venv
├── configs/
│   ├── stage-1-secondary.yaml
│   └── stage-2-primary.yaml
├── data/
│   ├── raw/
│   │   ├── primary/{images,tabular}/
│   │   └── secondary/{images,tabular}/
│   ├── processed/{primary,secondary}/tabular/
│   └── metadata/
│       ├── manifests/
│       └── secondary-source-register.csv
├── experiments/
│   ├── stage-1-secondary/experiment-log.csv
│   └── stage-2-primary/experiment-log.csv
├── notebooks/
│   ├── stage-1-secondary/      # Audit and exploratory analysis
│   └── stage-2-primary/        # Development and held-out evaluation
├── results/
│   ├── stage-1-secondary/{figures,tables}/
│   ├── stage-2-primary/{figures,tables}/
│   └── cross-stage/
├── manuscripts/
│   └── ieee-journal/
│       ├── manuscript.tex
│       └── references.bib
└── presentations/
    ├── proposal/
    ├── stage-reviews/
    └── defense/
```

The folder names separate governance and protocols, source data, analysis, evidence, and publication deliverables. Keep authorized raw data immutable, store transformed data separately, and maintain source and image provenance in `data/metadata/`. Save stage-specific logs, notebooks, figures, and tables with the corresponding study stage. Keep journal manuscripts and their bibliography together under `manuscripts/`; create a journal-specific subfolder when a target journal is selected.

All current project analysis and modeling work is organized in Jupyter notebooks; standalone `.py` source and test files are not part of this structure. Model-workflow notebooks include only the minimal shared package imports; no training logic or research results have been added.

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

Keep raw and processed data distinct, maintain an image manifest and dataset-source register, and document transformations and random seeds. Split by participant, site, geography, or time as appropriate to prevent leakage. Keep identifiable or restricted data out of Git. Obtain data rights, consent, ethics approval, and domain-expert review before collecting or using sensitive data. Use the included IEEE journal manuscript scaffold and replace its placeholders with verified methods, results, citations, and author information before submission.
