# Data Management

## Directory conventions

- `raw/primary/` and `raw/secondary/` contain authorized source records. Preserve source files unchanged and document provenance, version, license, and access conditions.
- `processed/primary/` and `processed/secondary/` contain derived data. Record transformations and their parameters in the relevant analysis notebook.
- `metadata/manifests/` contains image-to-record manifests; `metadata/secondary-source-register.csv` records secondary dataset provenance.

Pair modalities only with documented, non-identifying linkage keys. Keep restricted, identifiable, or licensed data out of version control unless redistribution is explicitly permitted.
