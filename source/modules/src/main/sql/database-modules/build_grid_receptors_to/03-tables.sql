/*
 * receptors_to_assessment_areas_tolerance
 * ---------------------------------------
 * Table used to fill {@link receptors_to_assessment_areas}.
 * @column is_robust_intersect Boolean if the corresponding receptor is also present in the set which is determined with the tolerance-buffer. 
 */
CREATE TABLE receptors_to_assessment_areas_tolerance (
	receptor_id integer NOT NULL,
	assessment_area_id integer NOT NULL,
	zoom_level smallint NOT NULL,
	is_robust_intersect boolean NOT NULL,
	surface posnum NOT NULL,
	
	CONSTRAINT receptors_to_assessment_areas_tolerance_pkey PRIMARY KEY (receptor_id, assessment_area_id, zoom_level),
	CONSTRAINT receptors_to_assessment_areas_tolerance_fkey_receptors FOREIGN KEY (receptor_id) REFERENCES receptors
);

CREATE INDEX idx_receptors_to_assessment_areas_tolerance_assessment_area_id ON receptors_to_assessment_areas_tolerance (assessment_area_id);


/*
 * receptors_to_critical_deposition_areas_tolerance
 * ------------------------------------------------
 * Table used to fill {@link receptors_to_critical_deposition_areas}.
 * @column is_robust_intersect Boolean if the corresponding receptor is also present in the set which is determined with the tolerance-buffer. 
 */
CREATE TABLE receptors_to_critical_deposition_areas_tolerance (
	assessment_area_id integer NOT NULL,
	type public.critical_deposition_area_type NOT NULL,
	critical_deposition_area_id integer NOT NULL,
	receptor_id integer NOT NULL,
	zoom_level smallint NOT NULL,
	is_robust_intersect boolean NOT NULL,
	surface posnum NOT NULL,
	receptor_habitat_coverage posnum NOT NULL,

	CONSTRAINT receptors_to_critical_deposition_tolerance_areas_pkey PRIMARY KEY (assessment_area_id, type, critical_deposition_area_id, receptor_id, zoom_level),
	CONSTRAINT receptors_to_critical_deposition_tolerance_areas_fkey_receptors FOREIGN KEY (receptor_id) REFERENCES receptors
);

CREATE INDEX idx_receptors_to_critical_deposition_areas_tolerance_receptor_id ON receptors_to_critical_deposition_areas_tolerance (receptor_id);
