/*
 * buffered_assessment_areas_geometries
 * ------------------------------------
 * Materialized view to return the pkey of assessment_areas, extended with a geometry_buffered column which is used in the tolerance-implementation 
 * during the nature-grid build. The returned geometry- colomn is buffered inward.
 */
CREATE MATERIALIZED VIEW buffered_assessment_areas_geometries AS
SELECT
	assessment_area_id,
	nature.buffer_with_tolerance_inward(geometry) AS geometry
	
	FROM assessment_areas
;

CREATE UNIQUE INDEX	idx_buffered_assessment_areas_geometries ON buffered_assessment_areas_geometries (assessment_area_id);
CREATE INDEX idx_buffered_assessment_areas_geometries_geometry_gist ON buffered_assessment_areas_geometries USING GIST (geometry);


/*
 * buffered_natura2000_directive_areas_geometries
 * ----------------------------------------------
 * Materialized view to return the pkey of natura2000_directive_areas, extended with a geometry_buffered column which is used in the tolerance-implementation 
 * during the nature-grid build. The returned geometry- colomn is buffered inward.
 */
CREATE MATERIALIZED VIEW buffered_natura2000_directive_areas_geometries AS
SELECT
	natura2000_area_id,
	natura2000_directive_area_id,
	nature.buffer_with_tolerance_inward(geometry) AS geometry

	FROM natura2000_directive_areas
;

CREATE UNIQUE INDEX	idx_buffered_natura2000_directive_areas_geometries ON buffered_natura2000_directive_areas_geometries (natura2000_area_id, natura2000_directive_area_id);
CREATE INDEX idx_buffered_natura2000_directive_areas_geometries_geometry_gist ON buffered_natura2000_directive_areas_geometries USING GIST (geometry);


/*
 * buffered_habitat_areas_geometries
 * ---------------------------------
 * Materialized view to return the pkey of of assessment_areas, extended with a geometry_buffered column which is used in the tolerance-implementation 
 * during the nature-grid build. The returned geometry- colomn is buffered inward.
 */
CREATE MATERIALIZED VIEW buffered_habitat_areas_geometries AS
SELECT
	habitat_area_id,
	nature.buffer_with_tolerance_inward(geometry) AS geometry

	FROM habitat_areas
;

CREATE UNIQUE INDEX	idx_buffered_habitat_areas_geometries ON buffered_habitat_areas_geometries (habitat_area_id);
CREATE INDEX idx_buffered_habitat_areas_geometries_geometry_gist ON buffered_habitat_areas_geometries USING GIST (geometry);
