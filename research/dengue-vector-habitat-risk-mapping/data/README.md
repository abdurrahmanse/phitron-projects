# Data Management

## Directory conventions

- `raw/primary/` and `raw/secondary/` contain authorized source records. Preserve source files unchanged and document provenance, version, license, and access conditions.
- `processed/primary/` and `processed/secondary/` contain derived data. Record transformations and their parameters in the relevant analysis notebook.
- `metadata/manifests/` contains image-to-area-week manifests; `metadata/secondary-source-register.csv` records secondary dataset provenance; `metadata/data-dictionary.md` defines fields and the linkage key.

Pair modalities only with the documented `area_week_id` key. Keep restricted, identifiable, or licensed data out of version control unless redistribution is explicitly permitted. Suppress small cells (`< 5`) and never publish household-level locations.

See `docs/scope-decision.md` for the Sylhet area-week scope and `docs/protocols/primary-data-collection.md` for Stage 2 procedures.
