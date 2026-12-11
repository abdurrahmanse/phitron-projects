# Phitron Projects

A collection of practical machine-learning and deep-learning coursework completed alongside [Phitron](https://phitron.io) programs. The repository brings together Jupyter notebooks, exam and assignment work, and datasets used to explore core concepts through implementation.

## What’s Included

| Learning area | Project work |
|---|---|
| **AI Programming with Python** | Python fundamentals, data structures, and programming assignments |
| **Machine Learning** | Data preprocessing, regression, classification, and applied model-building exercises |
| **Deep Learning** | Neural-network experiments and image-classification work using FashionMNIST and KMNIST |
| **Advanced Deep Learning** | CNN-based image classification and sequence-modeling exercises with RNNs, LSTMs, and GRUs |
| **AI/ML Research** | Project-focused, two-stage research proposals using image and tabular data |

## Projects

- [AI Programming with Python](./projects/ai-programming-with-python/)
- [Machine Learning](./projects/machine-learning/)
- [Deep Learning](./projects/deep-learning/)
- [Advanced Deep Learning](./projects/advanced-deep-learning/)
- [AI/ML Research Portfolio](./research/) — five proposal-stage, multimodal studies with staged evidence and publication scaffolds

### Research portfolio at a glance

| Project | Primary decision support | Stage |
|---|---|---|
| [Dengue vector-habitat risk mapping](./research/dengue-vector-habitat-risk-mapping/) | Prioritize follow-up mosquito-source inspection | Proposed |
| [Diabetic retinopathy screening](./research/diabetic-retinopathy-screening/) | Support clinician-reviewed screening triage | Proposed |
| [Flood inundation early warning](./research/flood-inundation-early-warning/) | Complement official flood preparedness signals | Proposed |
| [Neuro-symbolic tuberculosis screening](./research/neuro-symbolic-tuberculosis-screening/) | Provide auditable screening support | Proposed |
| [Rice crop disease detection](./research/rice-crop-disease-detection/) | Support earlier crop-health assessment | Proposed |

## Datasets

Shared datasets are organized in [`datasets/shared/`](./datasets/shared/), with a collection of beginner-friendly datasets in [`datasets/beginner/`](./datasets/beginner/). Course-specific datasets remain alongside their projects. The collection covers topics such as Titanic, adult income, house prices, health, finance, transportation, and classification. Some deep-learning exercises use FashionMNIST and KMNIST; an advanced-learning exercise includes face images and labels for age-group classification.

Keep datasets in their current locations when running notebooks, since notebook code may use relative paths.

## Tools and Libraries

- Python and Jupyter Notebook
- NumPy, pandas, Matplotlib, and Seaborn
- scikit-learn
- PyTorch and torchvision for relevant deep-learning notebooks

Requirements vary by notebook. Install the libraries used by the notebook you plan to run; for a typical data-science workflow:

```bash
python -m pip install numpy pandas matplotlib seaborn scikit-learn jupyter
```

For notebooks that use PyTorch:

```bash
python -m pip install torch torchvision
```

## Getting Started

Clone the repository and launch Jupyter:

```bash
git clone https://github.com/abdurrahmanse/phitron-projects.git
cd phitron-projects
jupyter notebook
```

Open a notebook and run its cells in order. Dataset availability and optional deep-learning dependencies depend on the notebook.

## About

This repository is a learning portfolio of coursework and hands-on experiments. It is intended for study and reference; results may vary with library versions, runtime environments, and dataset availability.

## Contact

- **Author:** Abdur Rahman
- **portfolio:** [www.abdurrahman](https://abdurrahmans.vercel.app)
- **Email:** [abdurrahmansoftw@gmail.com](mailto:abdurrahmansoftw@gmail.com)
