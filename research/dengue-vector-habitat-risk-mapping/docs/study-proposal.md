# Proposal: Dengue Vector-Habitat Risk Mapping

## Problem and research question

Can photographs of potential mosquito-breeding sites, combined with structured site-inspection and environmental records, help identify locations that merit follow-up inspection and source reduction?

## Modalities and candidate methods

- **Images:** close-range photographs of containers, standing water, and other potential breeding habitats.
- **Tabular:** site type, inspection outcome, water persistence, weather/context, and an expert-assigned risk label.
- **Models:** compare a pretrained vision encoder and a tabular baseline with a calibrated late-fusion model; test image-only, tabular-only, and fused results.

Use labels from trained inspectors or entomology experts. An image is not evidence that a site is producing infected mosquitoes or causing an outbreak.

## Stage 1 — Secondary-data exploratory study

Identify licensed external image and tabular datasets with a valid record-level linkage key. Record source, version, license, labels, and missingness in the secondary data register. Use paired data for exploratory analysis and preliminary baselines. If no suitable paired source exists, do not fabricate pairings: limit that source to clearly labeled image-only pretraining or choose another dataset. Stage 1 does not establish local validity.

## Stage 2 — Primary-data study

After ethics, access, and community/site permissions are approved, collect real-world site photographs and corresponding inspection/environmental forms using the protocol in `protocols/primary-data-collection.md`. Avoid photographing people, household identifiers, or precise private locations. Freeze the model and analysis plan after Stage 1; evaluate on held-out sites and collection periods without tuning on the primary test set.

## Evaluation and contribution

Report macro-F1, high-risk-site recall, precision, calibration, inter-inspector agreement, and fusion benefit over each unimodal baseline. The potential contribution is better-targeted inspection and community source-reduction planning. Do not claim reduced dengue incidence without a separate prospective public-health evaluation.