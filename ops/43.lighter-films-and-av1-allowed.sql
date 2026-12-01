-- @operation: export
-- @entity: batch
-- @name: Lighter film ceilings, AV1 allowed
-- @description: Two changes, both measured on 2026-12-01. (1) Radarr ceilings: the op-32 rails let a 1080p film reach 300 MB per minute (36 GB for two hours) and a 2160p film 500 (60 GB), with Remux unbounded; the library itself sits far below (1080p median 26 MB/min over 2628 films, 2160p median 47 over 1124). New rails: 1080p 100 MB/min (12 GB for two hours), 2160p and Remux 250 (30 GB for two hours, 45 GB for three). Only new grabs are bound; files already held stay. Held above the new rails: 40 films in 1080p (388 GB) and 7 in 2160p (296 GB). (2) AV1 carried -999999 in every profile. Playback was proven on 2026-12-01: AV1 1080p SDR and 2160p HDR10 play directly on a current TV client, and the server GPU transcodes AV1 in real time for the others. The score goes back to neutral (no row), not to a bonus: in a 310-search sample, a bonus of 300000 let a VOSTFR-only AV1 release climb over the French-language penalties, while neutral only admits AV1 releases that already earn their place through language, source and group formats (6 films, 7 series seasons, 10 anime seasons in the sample).

-- AV1 : neutre partout (une ligne absente vaut 0).
DELETE FROM quality_profile_custom_formats
WHERE custom_format_name = 'AV1';

-- Films 1080p (hors Remux) : 100 Mo/min.
UPDATE radarr_quality_definitions
SET max_size = 100,
    preferred_size = MIN(preferred_size, 80)
WHERE name = 'Custom FR'
  AND quality_name IN (
    SELECT quality_name FROM quality_api_mappings
    WHERE arr_type = 'radarr'
      AND api_name IN ('HDTV-1080p', 'WEBDL-1080p', 'WEBRip-1080p', 'Bluray-1080p')
  );

-- Films 2160p et Remux : 250 Mo/min.
UPDATE radarr_quality_definitions
SET max_size = 250,
    preferred_size = MIN(preferred_size, 200)
WHERE name = 'Custom FR'
  AND quality_name IN (
    SELECT quality_name FROM quality_api_mappings
    WHERE arr_type = 'radarr'
      AND api_name IN ('HDTV-2160p', 'WEBDL-2160p', 'WEBRip-2160p', 'Bluray-2160p', 'Remux-1080p', 'Remux-2160p')
  );
