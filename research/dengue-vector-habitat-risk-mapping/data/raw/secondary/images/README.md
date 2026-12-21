# Secondary Image Data

Use licensed/public satellite or land-cover imagery covering Sylhet area-weeks (e.g., Sentinel-2 optical, optional Sentinel-1 SAR, Landsat, static surface-water/elevation products).

Document source, product/collection, processing level, sensor, spatial resolution, acquisition date/time, cloud/quality masking, patch extraction method, license/attribution, and access date. Keep large source scenes in approved storage rather than committing them to Git.

Pair each derived patch with surveillance/tabular records using `area_week_id` in `data/metadata/manifests/secondary-image-manifest.csv`. Center patches on area boundaries/centroids, never households. Do not infer area-level health outcomes from imagery alone.
