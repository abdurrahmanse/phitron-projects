# Phitron Projects

A collection of practical machine-learning and deep-learning coursework completed alongside [Phitron](https://phitron.io) programs. The repository brings together Jupyter notebooks, exam and assignment work, and datasets used to explore core concepts through implementation.

## What’s Included

| Learning area | Project work |
|---|---|
| **AI Programming with Python** | Python fundamentals, data structures, and programming assignments |
| **Machine Learning** | Data preprocessing, regression, classification, and applied model-building exercises |
| **Deep Learning** | Neural-network experiments and image-classification work using FashionMNIST and KMNIST |
| **Advanced Deep Learning** | CNN-based image classification and sequence-modeling exercises with RNNs, LSTMs, and GRUs |

## Datasets

The repository includes datasets used throughout the notebooks, including Titanic, adult-income, and house-price data, as well as a collection of beginner-friendly datasets covering topics such as health, finance, transportation, and classification. Some deep-learning exercises use FashionMNIST and KMNIST; an advanced-learning exercise includes face images and labels for age-group classification.

Keep each dataset in its existing location when running a notebook, since notebooks may refer to data using relative paths.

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

**Author:** Abdur Rahman · [@abdurrahmanse](https://github.com/abdurrahmanse)
