-- @operation: export
-- @entity: batch
-- @name: Series 2160p capped at 85 MB per minute
-- @description: Owner target: about 5 GB for a one-hour 2160p episode. Sonarr only bounds size per minute of runtime, so 85 MB per minute (5 GB for 60 minutes, 2.5 GB for 30). Measured on 2026-12-08 over 789 library episodes in 2160p: 32 are above 85, none is touched (a ceiling only filters new releases). Lowers op 44 (200).

-- Séries 2160p, Remux compris : 85 Mo/min.
UPDATE sonarr_quality_definitions
SET max_size = 85,
    preferred_size = MIN(preferred_size, 80)
WHERE name = 'Custom FR'
  AND quality_name IN (
    SELECT quality_name FROM quality_api_mappings
    WHERE arr_type = 'sonarr'
      AND api_name IN ('HDTV-2160p', 'WEBDL-2160p', 'WEBRip-2160p', 'Bluray-2160p', 'Bluray-2160p Remux')
  );
