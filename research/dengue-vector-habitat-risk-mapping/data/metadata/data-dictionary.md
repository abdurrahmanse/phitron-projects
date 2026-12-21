# Data Dictionary — Sylhet Dengue Risk Mapping

**Status:** Schema proposal; final fields depend on what licensed/partner data are actually obtained.  
**Scope:** Sylhet District/Division; weekly (`area_week_id`); see `docs/scope-decision.md`.

## 1. Core identifiers and time fields

| Field | Type | Description |
|---|---|---|
| `area_week_id` | string | Primary linkage key: `<area_code>_<YYYY-Www>` (e.g., `SYL-SADAR_2024-W32`). Must be unique per area-week. |
| `area_code` | string | Stable code for upazila or ward, tied to a documented boundary version. Never reuse codes after boundary changes. |
| `area_name` | string | Human-readable area name. |
| `area_level` | string | `district`, `upazila`, or `ward` (as supported by data). |
| `boundary_version` | string | Identifier/date of administrative boundary crosswalk used. |
| `week_start`, `week_end` | date | ISO week Monday and Sunday dates. Record whether weeks are ISO or surveillance-calendar weeks. |
| `week_label` | string | Epidemiological week label exactly as reported by the source. |

## 2. Manifest columns (primary and secondary image manifests)

| Column | Description |
|---|---|
| `image_id` | Unique image/patch identifier. |
| `area_week_id` | Link to surveillance/feature table. |
| `image_path` | Relative or approved-storage path; no restricted paths in Git. |
| `week_start`, `week_end` | Coverage week dates. |
| `area_code` | Administrative area code. |
| `sensor` | e.g., Sentinel-2 MSI, Landsat 8/9 OLI, or primary field camera. |
| `source_id` | Foreign key to `secondary-source-register.csv` (or internal primary source ID). |
| `license` | License/attribution recorded for this image. |
| `quality_flag` | e.g., `ok`, `cloud`, `partial_coverage`, `missing`. |

## 3. Surveillance / tabular fields (primary and secondary)

| Field | Description |
|---|---|
| `suspected_cases`, `confirmed_cases` | Weekly aggregate counts, if available; document definition. |
| `weekly_incidence_per_100k` | `confirmed_cases` (or the chosen case definition) divided by population × 100,000. |
| `case_definition` | Source case definition/version. |
| `population_denominator` | Denominator used for incidence and its source/version. |
| `rainfall_mm`, `temp_mean_c`, `humidity_pct` | Weekly aggregates from station/reanalysis sources. |
| `ndvi_mean`, `ndwi_mean`, etc. | Area-level summaries of satellite indices for the week. |
| `reporting_delay_days`, `missing_flag`, `suppression_flag` | Data-quality and privacy fields. |

## 4. Proposed label definition (freeze before Stage 2 test evaluation)

- **Primary label:** `high_risk_area_week` — indicator that weekly incidence per 100,000 is at or above a threshold.
- **Provisional threshold:** top quartile of weekly incidence in the training period; this is a proposal, not a final value. Record the exact threshold and rationale in `configs/stage-1-secondary.yaml` and `configs/stage-2-primary.yaml` before test access.
- **Sensitivity analyses:** alternative thresholds (e.g., top decile/tercile) and a count-based definition if population denominators are unreliable.
- **Secondary task (optional):** weekly case-count regression/ranking.

## 5. Privacy and suppression

- Default minimum cell size for public reporting: `< 5` cases suppressed or aggregated.
- No names, addresses, phone numbers, household GPS coordinates, or other direct identifiers in any table, manifest, or path.
- Record all releases/suppressions in the analysis notebook.

## 6. Source register status values

`secondary-source-register.csv` uses `access_status` values such as: `candidate — verify`, `requested`, `approved`, `downloaded`, `rejected`, `not available`. Every row is a candidate until access and license are verified.
