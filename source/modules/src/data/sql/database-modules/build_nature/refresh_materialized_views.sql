--  Refresh buffered materialized views
BEGIN; REFRESH MATERIALIZED VIEW nature.assessment_areas_buffered; COMMIT;
BEGIN; REFRESH MATERIALIZED VIEW nature.natura2000_directive_areas_buffered; COMMIT;
BEGIN; REFRESH MATERIALIZED VIEW nature.habitat_areas_buffered; COMMIT;
