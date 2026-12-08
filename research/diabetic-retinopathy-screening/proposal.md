# Proposal: Diabetic Retinopathy Screening

## Problem and research question

Can retinal fundus images fused with permitted screening/clinical variables identify referable diabetic retinopathy with reliable sensitivity and calibration across devices and patient groups?

## Modalities and candidate methods

- **Images:** retinal fundus photographs with documented image quality and grading.
- **Tabular:** de-identified, clinically approved features such as age band, diabetes duration, and screening history.
- **Models:** compare a CNN and a pretrained retinal vision model such as RETFound, a tabular baseline, and calibrated late fusion.

## Stage 1 — Secondary-data exploratory study

Use only licensed secondary data with documented labels and compatible image/tabular linkage. Record dataset provenance, version, license, label protocol, and limitations. Explore data quality and compare image-only, tabular-only, and fused baselines. If public sources lack paired clinical records, do not synthesize them; use those sources only for clearly separated image pretraining or select a suitable paired source. Treat results as preliminary.

## Stage 2 — Primary-data study

With clinical partners and required ethics/privacy approval, collect real-world fundus images and paired screening variables under a documented acquisition and grading protocol. Use pseudonymous linkage, patient-level partitions, and a site/time-held-out primary test set. Freeze the model, referral threshold, and analysis plan after Stage 1; do not tune on the primary test set.

## Evaluation and safeguards

Report sensitivity at referral thresholds, specificity, AUROC, calibration, image-quality failure detection, subgroup performance, and fusion benefit. Require ophthalmologist review. The system is not an autonomous diagnostic tool; clinical use requires prospective local validation.