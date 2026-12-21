# Proposal: Sylhet Dengue Risk Mapping from Satellite Environmental Signals and Surveillance Records

## Problem and research question

Dengue is a recurring seasonal public-health problem in Bangladesh, including Sylhet. Local planning needs to anticipate where and when vector-control and clinical resources will be needed. Can openly available satellite environmental signals and weekly dengue surveillance records identify upazila/ward-weeks at elevated dengue risk in Sylhet better than simple temporal baselines, and does fusing imagery with tabular covariates improve ranking and calibration?

**Scope:** Sylhet District (or Sylhet Division if data coverage supports it), weekly resolution, with unit `area_week_id` (upazila/ward × epidemiological week). The study period will be fixed after the data audit; the aim is multiple dengue seasons.

**Out of scope:** individual diagnosis, causal claims, claims of reduced incidence, and close-range breeding-site photograph classification (possible separate companion study).

## Modalities and candidate methods

- **Images:** satellite and environmental imagery for each area-week (e.g., Sentinel-2 optical indices such as NDVI/NDWI/MNDWI; optional Sentinel-1 SAR; land-cover, surface-water, or elevation covariates). Keep large scenes in approved storage and link derived patches through `area_week_id`.
- **Tabular:** weekly aggregate dengue case counts, rainfall, temperature, humidity, population denominators, and geographic covariates; optional partner-provided entomological indices if available.
- **Labels:** a pre-specified high-risk area-week label based on weekly incidence per 100,000 (or case count if denominators are unreliable). The exact threshold and case definition must be frozen in configuration before test evaluation. Weekly case count may be a secondary regression task.
- **Models:** persistence and seasonal-climatology baselines; regularized logistic regression and gradient-boosted trees on tabular features; a pretrained vision encoder on satellite patches; calibrated late fusion. Compare image-only, tabular-only, and fused models. Report uncertainty, calibration, abstention, and modality ablations.

## Stage 1 — Secondary-data exploratory study

Identify licensed or publicly available secondary sources with a valid record-level linkage key. Register source, owner, version, license, access status, geographic and temporal coverage, granularity, labels, and missingness in `data/metadata/secondary-source-register.csv`. Use paired area-week data only; if imagery and surveillance tables cannot be genuinely linked at the same geography and week, do not fabricate links—restrict to the resolution that the data actually support or exclude that modality.

Inspect case-reporting artifacts, missing weeks, boundary changes, label balance, and potential temporal/spatial leakage. Produce preliminary baselines with time-based and/or spatial holdouts. Stage 1 is exploratory and does not by itself establish operational validity.

## Stage 2 — Primary-data study

After ethics/IRB guidance, access permissions, and a data-sharing agreement are approved, obtain partner-verified, de-identified upazila/ward-level weekly dengue surveillance records and any approved field environmental/habitat observations for Sylhet under `docs/protocols/primary-data-collection.md`. Avoid household identifiers and precise private locations.

Freeze the model and analysis plan after Stage 1. Evaluate once on held-out upazilas/wards and/or future seasons without tuning on the test set. Document protocol deviations and any no-result outcome.

## Evaluation and contribution

Report macro-F1, high-risk area-week recall and precision, PR-AUC/ROC-AUC, calibration (Brier score and expected calibration error), recall@k, bootstrap confidence intervals, inter-source data-quality agreement, and fusion benefit over each unimodal baseline. Include spatial, temporal, and subgroup error analysis.

The potential contribution is better-targeted vector-control and public-health planning in Sylhet. Do not claim reduced dengue incidence or a causal effect of imagery without a separate prospective public-health evaluation.
