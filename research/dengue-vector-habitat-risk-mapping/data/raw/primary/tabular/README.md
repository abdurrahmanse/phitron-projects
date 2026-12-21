# Primary Tabular Data (Stage 2)

`raw-data.csv` is the immutable, approved partner-provided table (de-identified and aggregated). Reproducibly transformed data belongs in `data/processed/primary/tabular/processed-data.csv`.

Candidate fields: `area_week_id`, `area_code`, `week_start`, `week_end`, suspected/confirmed case counts, case definition, population denominator, reporting delay, missing/suppression flags. Link to imagery with `area_week_id`. Record source system, receipt date, version, approval reference, and missingness without publishing small or identifying cells. Do not fabricate values or sub-area labels that the source does not provide.
