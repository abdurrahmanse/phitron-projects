# Secondary Tabular Data

Public or licensed tables covering Sylhet area-weeks: weekly dengue case counts, weather/reanalysis, population denominators, and geographic covariates.

`raw-data.csv` preserves the immutable source table; reproducibly transformed data belongs in `data/processed/secondary/tabular/processed-data.csv`. Document source, version, license, temporal/geographic coverage, granularity, missingness, and transformations in `data/metadata/secondary-source-register.csv` and the analysis notebook.

Link to imagery with `area_week_id`. Do not fabricate sub-district labels when only district totals are available. Suppress small cells (`< 5`) and record the rule.
