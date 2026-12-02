-- @operation: export
-- @entity: batch
-- @name: Series 2160p capped at 200 MB per minute
-- @description: Measured on 2026-12-02 over the library: 787 episodes in 2160p (59 series, 1.64 TB) run at a median of 30-60 MB per minute and never above 148; none is above 250. The op-32 ceiling of 400 (and 1000 for 2160p Remux) was never approached and only let oversized releases through. 200 MB per minute is about 12 GB for a one-hour episode; no file in the library is above it.

-- Séries 2160p, Remux compris : 200 Mo/min.
UPDATE sonarr_quality_definitions
SET max_size = 200,
    preferred_size = MIN(preferred_size, 150)
WHERE name = 'Custom FR'
  AND quality_name IN (
    SELECT quality_name FROM quality_api_mappings
    WHERE arr_type = 'sonarr'
      AND api_name IN ('HDTV-2160p', 'WEBDL-2160p', 'WEBRip-2160p', 'Bluray-2160p', 'Bluray-2160p Remux')
  );
