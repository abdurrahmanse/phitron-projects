# Scope Decision — Sylhet Dengue Risk Mapping

**Date:** 2026-12-21  
**Status:** Accepted for planning; data feasibility and approvals still to be confirmed.

## Decision

Focus this project on **area-week dengue risk mapping in Sylhet using satellite/environmental imagery and weekly surveillance records** (Option B).

A close-range breeding-site photograph classifier (Option A) is out of scope for this project and may be pursued separately only if genuinely paired secondary data and field permissions become available.

## Why this option

- The repository's data conventions already use an `area_week_id` key, district-week case counts, weather, and satellite imagery, which fit a Sylhet risk-mapping study.
- Public or partner-accessible aggregate dengue surveillance, weather/reanalysis, population, and satellite products are more plausible inputs for an MSc-level timeline than a large paired breeding-site photo collection.
- The Sylhet focus gives a concrete geographic scope and a clear user: local vector-control and health-resource planners.
- It preserves the ethical guardrail that no image is treated as evidence of transmission or household-level risk.

## Consequences

- Stage 1 is an exploratory audit and baseline study using secondary data; it does not establish local operational validity.
- Stage 2 requires partner-verified, de-identified upazila/ward-week surveillance records and approvals described in `docs/protocols/primary-data-collection.md`.
- The folder name `dengue-vector-habitat-risk-mapping` is retained for link continuity; the project title is **Sylhet Dengue Risk Mapping**.
- All earlier references to field photographs of breeding sites and site-inspection labels must be treated as superseded by this decision unless reintroduced through a separate companion protocol.

## Open decisions to confirm during the data audit

1. Final study area: Sylhet District versus Sylhet Division.
2. Final analysis unit: upazila-week, ward-week, or district-week, determined by the finest reliable case-data granularity.
3. Final study period and seasons based on data availability.
4. Whether Stage 2 uses partner data only or also adds field environmental/habitat verification.
5. Ethics/IRB route and data-sharing agreement for aggregate surveillance data.
