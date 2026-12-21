# Secondary Data (Stage 1)

Licensed or publicly available external datasets used for exploratory analysis: public/aggregate dengue surveillance, weather/reanalysis, satellite/environmental products, population, and geographic covariates.

- Keep raw files immutable and record source, version, license, access date, checksum, and granularity in `data/metadata/secondary-source-register.csv`.
- Imagery belongs under `secondary/images/`; tables under `secondary/tabular/`.
- Use only genuinely linked records at the same geography and week; never fabricate `area_week_id` links. If only district totals exist, aggregate or restrict the analysis accordingly.
- Mark every source as `candidate — verify` until access and license are confirmed.
