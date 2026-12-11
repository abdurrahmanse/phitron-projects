# Proposal: Flood Inundation Early Warning

## Problem and research question

Can field images of flood conditions fused with tabular rainfall, water-level, terrain, and exposure data improve local inundation assessment and preparedness in Bangladesh?

## Modalities and candidate methods

- **Images:** primary photographs of flood extent and affected infrastructure, collected only from safe, accessible locations; secondary SAR/optical imagery.
- **Tabular:** rainfall, water levels, terrain, time, and exposure observations.
- **Models:** compare image-only and tabular-only baselines with an Earth-observation/vision encoder such as Prithvi fused with a temporal tabular model.

## Stage 1 — Secondary-data exploratory study

Use licensed secondary imagery and compatible rainfall/gauge/terrain tables. Record source, version, license, spatial-temporal alignment, and event labels. Run exploratory analysis and preliminary unimodal/fusion baselines; hold out events or regions. These results support model and protocol development, not claims about local response effectiveness.

## Stage 2 — Primary-data study

After local permissions and safety planning, collect primary flood-scene photographs and paired measurements/observations with trained partners. Never enter floodwater or put field staff at risk. Link records by non-identifying event/tile keys; reserve events or locations for a primary holdout. Freeze model and analysis choices after Stage 1.

## Evaluation and safeguards

Report inundation IoU/F1, precision-recall, water-level error where measured, false-alarm rate, calibration, geographic generalization, and fusion benefit. Clearly distinguish model estimates from official alerts. Require hydrology/disaster-response review before any operational use.