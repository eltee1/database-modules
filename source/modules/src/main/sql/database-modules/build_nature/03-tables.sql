/*
 * critical_deposition_areas_buffered
 * ----------------------------------
 * Table with the critical deposition areas with associated type, critical deposition value, and whether or not they are designated. 
 * Is used exclusively in the nature-grid build and has an added inward-buffered geometry_buffered column, used in the tolerance implementation. 
 * This includes both the set of all habitat areas and the set of relevant habitat areas. 
 */
CREATE TABLE critical_deposition_areas_buffered (
	assessment_area_id integer NOT NULL,
	type critical_deposition_area_type NOT NULL,
	critical_deposition_area_id integer NOT NULL,
	name text NOT NULL,
	description text NOT NULL,
	relevant boolean NOT NULL,
	geometry geometry(MultiPolygon),
	geometry_buffered geometry(Multipolygon),

	CONSTRAINT critical_deposition_areas_buffered_pkey PRIMARY KEY (assessment_area_id, type, critical_deposition_area_id),
	CONSTRAINT critical_deposition_areas_buffered_fkey_assessment_areas FOREIGN KEY (assessment_area_id) REFERENCES natura2000_areas (assessment_area_id)
);

CREATE INDEX idx_critical_deposition_areas_geometry_gist ON critical_deposition_areas_buffered USING GIST (geometry);
CREATE INDEX idx_critical_deposition_areas_geometry_buffered_gist ON critical_deposition_areas_buffered USING GIST (geometry_buffered);


/*
 * buffered_assessment_areas_geometries
 * ------------------------------------
 * Table that holds the pkey of assessment_areas, extended with a geometry_buffered column which is used in the tolerance-implementation 
 * during the nature-grid build. The returned geometry- colomn is buffered inward.
 */
CREATE TABLE buffered_assessment_areas_geometries (
	assessment_area_id integer NOT NULL,
	geometry geometry(MultiPolygon),
	
	CONSTRAINT buffered_assessment_areas_geometries_pkey PRIMARY KEY (assessment_area_id),
	CONSTRAINT buffered_assessment_areas_geometries_fkey_assessment_areas FOREIGN KEY (assessment_area_id) REFERENCES natura2000_areas (assessment_area_id)
);

CREATE INDEX idx_buffered_assessment_areas_geometries_geometry_gist ON buffered_assessment_areas_geometries USING GIST (geometry);


/*
 * buffered_natura2000_directive_areas_geometries
 * ----------------------------------------------
 * Table that holds the pkey of natura2000_directive_areas, extended with a geometry_buffered column which is used in the tolerance-implementation 
 * during the nature-grid build. The returned geometry- colomn is buffered inward.
 */
CREATE TABLE buffered_natura2000_directive_areas_geometries (
	natura2000_area_id integer NOT NULL,
	natura2000_directive_area_id integer NOT NULL,
	geometry geometry(MultiPolygon),

	CONSTRAINT buffered_natura2000_directive_areas_geometries_pkey PRIMARY KEY (natura2000_area_id, natura2000_directive_area_id),
	CONSTRAINT buffered_natura2000_directive_areas_geometries_fkey_natura2000_directive_areas FOREIGN KEY (natura2000_directive_area_id) REFERENCES natura2000_directive_areas
);

CREATE INDEX idx_buffered_natura2000_directive_areas_geometries_geometry_gist ON buffered_natura2000_directive_areas_geometries USING GIST (geometry);


/*
 * buffered_habitat_areas_geometries
 * ---------------------------------
 * Table that holds the pkey of of habitat_areas, extended with a geometry_buffered column which is used in the tolerance-implementation 
 * during the nature-grid build. The returned geometry- colomn is buffered inward.
 */
CREATE TABLE buffered_habitat_areas_geometries (
	habitat_area_id integer NOT NULL,
	geometry geometry(MultiPolygon),

	CONSTRAINT buffered_habitat_areas_geometries_pkey PRIMARY KEY (habitat_area_id),
	CONSTRAINT buffered_habitat_areas_geometries_fkey_habitat_areas FOREIGN KEY (habitat_area_id) REFERENCES habitat_areas

);

CREATE INDEX idx_buffered_habitat_areas_geometries_geometry_gist ON buffered_habitat_areas_geometries USING GIST (geometry);
