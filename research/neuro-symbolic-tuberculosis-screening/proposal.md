# Proposal: Neuro-Symbolic Tuberculosis Screening

## Problem and research question

Can chest X-rays and tabular symptoms/exposure history, combined through a clinician-reviewed symbolic layer, provide auditable TB screening support in Bangladesh?

## Modalities and candidate methods

- **Images:** chest X-rays with documented acquisition and reference labels.
- **Tabular:** coded symptoms, exposure history, and approved clinical features.
- **Models:** medical vision encoder plus tabular encoder, followed by a versioned rule/knowledge layer. Compare image-only, tabular-only, fused, and neuro-symbolic variants.

## Stage 1 — Secondary-data exploratory study

Use licensed, de-identified secondary datasets with paired radiographs and compatible clinical records. Record source, label definitions, version, and license. Evaluate preliminary unimodal and fused baselines, and have domain experts review the proposed reasoning rules. If secondary sources lack true patient-level linkage or suitable symptom data, do not infer or fabricate it; report image-only results separately and reserve multimodal conclusions for Stage 2.

## Stage 2 — Primary-data study

With a clinical partner, ethics approval, and data-governance authorization, collect real-world chest X-rays with paired structured clinical observations. Use pseudonymous keys, avoid patient leakage, and reserve a primary site/cohort for final evaluation. Freeze model choices and rules after Stage 1; evaluate the held-out primary cohort without tuning on its test set.

## Evaluation and safeguards

Report sensitivity, specificity, calibration, subgroup performance, rule traceability, expert agreement, and fusion benefit. Rules must be approved and versioned by clinicians. The system is not diagnostic; any clinical use requires prospective validation and qualified oversight.