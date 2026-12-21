# Primary Data Collection Protocol — Sylhet Dengue Risk Mapping (Stage 2)

**Version:** 1.0 (draft for ethics/partner review)  
**Applies to:** Stage 2 primary or partner-verified data for `area_week_id` analysis in Sylhet.

## 1. Purpose

Define how Stage 2 surveillance and field-observation data are obtained, linked, quality-checked, stored, and evaluated without compromising privacy or overstating what the data can show.

## 2. Approvals and governance (complete before collection)

- Obtain institutional ethics/IRB guidance or exemption determination.
- Obtain written data-sharing/permission approval from the relevant health authority or surveillance data owner (e.g., DGHS/IEDCR and the district/civil surgeon office) and from any local field partner.
- For field observations, obtain local administrative/site permission and follow community engagement requirements.
- Record approval references and expiry dates in `configs/stage-2-primary.yaml` (`ethics_approval_ref`, `data_sharing_approval_ref`).
- Name a data custodian and define who may access individual-level or restricted files.

## 3. Unit of analysis and linkage

- Unit: `area_week_id`, combining an administrative area code (upazila or ward, fixed to a documented boundary version) with an ISO epidemiological week, e.g. `SYL-SADAR_2024-W32`.
- Store the boundary/area crosswalk version and week_start/week_end dates in the data dictionary and manifests.
- Link surveillance, weather/environmental, and optional field observations only by `area_week_id`. Never infer a link from approximate location or date.

## 4. Surveillance data fields (partner-provided, aggregate)

Request the finest reliable, de-identified geographic level. Record at minimum:

- `area_week_id`, `area_code`, `area_name`, `week_start`, `week_end`
- `suspected_cases`, `confirmed_cases` (counts and/or incidence per 100,000)
- `case_definition` and `surveillance_system_version`
- `population_denominator` and its source/version
- `reporting_delay_days`, `missing_flag`, `revision_flag`, `source_file_id`

Do not request names, addresses, phone numbers, or other direct identifiers. If counts are too small to protect privacy, suppress cells at the pre-specified minimum (default `< 5`) and record suppression.

## 5. Optional field observations

If resources and permissions allow, collect a short structured checklist for sampled areas to verify environmental/habitat conditions (e.g., standing-water presence, container/habitat categories, land-use notes). For photographs:

- Do not photograph people, house numbers, private interiors, or identifiable property without permission.
- Record date/time, area code (not household GPS), direction, device, permission status, and observer initials.
- Use a shared checklist and double-code a subset to estimate inter-observer agreement.

## 6. Sampling and pilot

- Aim for all eligible upazilas/wards covered by the surveillance partner; if field verification is sampled, stratify by urban/rural and expected risk.
- Run a small pilot (e.g., 2–4 weeks or a few areas) to test form completeness, linkage, reporting delay, and quality checks before full collection.
- Record any changes to the protocol as dated amendments.

## 7. Data management and security

- Keep raw source files immutable; store approved originals in access-controlled storage outside Git.
- Compute checksums and record receipt date, version, source system, and custodian in the data register/manifest.
- Store derived, de-identified analysis tables in `data/processed/primary/` only after documented transformations in a notebook or dated data-processing note.
- Suppress small cells; aggregate to the approved analysis unit before sharing or analysis.
- Retain data only for the approved period; document deletion/archiving.

## 8. Quality control

- Check duplicate area-week rows, date alignment, impossible values, completeness, and boundary/crosswalk consistency.
- Compare partner totals against published regional summaries where available and record any discrepancy; do not silently reconcile.
- Review reporting-delay and revision patterns; run sensitivity analyses if they materially affect labels.
- Record inter-observer agreement for field observations and annotate any missing modality rather than filling it with invented values.

## 9. Splits, freezing, and held-out evaluation

- Use held-out future season(s) and/or held-out upazilas/wards; no random row-level splits and no tuning on the test set.
- Freeze preprocessing, model, calibration, and thresholds before Stage 2 test access; set `test_set_touched: true` only when the single evaluation run is recorded.
- Report all pre-specified metrics with uncertainty intervals, calibration, abstention, ablations, and error analysis.
- Record deviations and no-result reasons in `experiments/stage-2-primary/experiment-log.csv`.

## 10. Amendments

Any change to this protocol must be recorded as a dated, versioned amendment with the reason and approval reference.
