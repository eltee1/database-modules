--  Refresh buffered materialized views
BEGIN; REFRESH MATERIALIZED VIEW nature.buffered_assessment_areas_geometries; COMMIT;
BEGIN; REFRESH MATERIALIZED VIEW nature.buffered_natura2000_directive_areas_geometries; COMMIT;
BEGIN; REFRESH MATERIALIZED VIEW nature.buffered_habitat_areas_geometries; COMMIT;
