# Proposal: Rice Crop Disease Detection

## Problem and research question

Does fusion of rice-leaf/field images with tabular crop-stage, cultivar, soil, and weather observations improve early disease recognition under local growing conditions?

## Modalities and candidate methods

- **Images:** field photographs of leaves and whole-plant symptoms, with expert labels.
- **Tabular:** cultivar, crop stage, weather, soil, and management observations.
- **Models:** compare a compact CNN and a pretrained vision transformer such as DINOv2 with a tabular encoder and late-fusion model; test confidence-based abstention.

## Stage 1 — Secondary-data exploratory study

Select licensed external image and agronomic datasets with valid sample-level pairing. Register dataset source, version, license, label definitions, and known domain limits. Conduct EDA and preliminary image-only, tabular-only, and fusion baselines. If a public source lacks paired features, do not invent them; report image-only experiments separately.

## Stage 2 — Primary-data study

With farmer/community consent and crop-specialist support, collect real field images plus corresponding crop-stage, cultivar, and agronomic observations. Use farm/site and collection-period holdouts; do not tune on primary test farms. Freeze the evaluation plan after Stage 1 and document the capture protocol, image quality, and label review.

## Evaluation and safeguards

Report macro-F1, per-class recall, calibration, field/device robustness, latency, and fusion benefit. Require agronomist validation for labels and any recommendations. Predictions must not be presented as confirmed diagnoses or pesticide instructions.