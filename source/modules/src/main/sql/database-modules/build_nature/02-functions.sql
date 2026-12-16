/*
 * ae_buffer_with_tolerance
 * ------------------------
 * Function to return a buffered geometry, based on the GEOMETRY_TOLERANCE constant. This constant is set to 0.1m (10 cm), 
 * the function actually uses half of that value (0.05m / 5 cm). This is because the tolerance is only applied during geometric intersections 
 * between two geometries, such as habitats and nature2000_areas. Applying a 5 cm buffer to both geometries results in a combined effective tolerance of 10 cm. 
 * The database constant is intentionally kept at 0.1m so that it clearly reflects the overall 10 cm tolerance used in intersections.
 * @param v_negative Use negative value of the constant (TRUE) or not (FALSE). 
 * the "join=mitre" option is to ensure that the sharp angles in the geometry remain instead of being returned rounded (default is "join=round"). 
 */
CREATE OR REPLACE FUNCTION ae_buffer_with_tolerance (v_geometry geometry(MultiPolygon), v_negative boolean)
	RETURNS geometry(MultiPolygon) AS
$BODY$
	SELECT ST_CollectionExtract(
		ST_Multi(
			ST_MakeValid(
				ST_Buffer(v_geometry, 
					system.constant('GEOMETRY_TOLERANCE')::numeric * CASE WHEN v_negative THEN -0.5 ELSE 0.5 END,
					'join=mitre'
				)
			)
		),
	3)
$BODY$
LANGUAGE sql IMMUTABLE;


/*
 * buffer_with_tolerance_inward
 * ----------------------------
 * Function to return a inward buffered geometry, based on the ae_buffer_with_tolerance function.
 *
 * Deviates from the $BODY$ convention due to use from multiple schemas.
 * A RETURN body looks up names once, at creation.
 */
CREATE OR REPLACE FUNCTION buffer_with_tolerance_inward (v_geometry geometry(MultiPolygon))
	RETURNS geometry(MultiPolygon)
LANGUAGE sql IMMUTABLE
	RETURN ae_buffer_with_tolerance(v_geometry, TRUE);


/*
 * buffer_with_tolerance_outward
 * -----------------------------
 * Function to return a outward buffered geometry, based on the ae_buffer_with_tolerance function.
 *
 * Deviates from the $BODY$ convention due to use from multiple schemas.
 * A RETURN body looks up names once, at creation.
 */
CREATE OR REPLACE FUNCTION buffer_with_tolerance_outward (v_geometry geometry(MultiPolygon))
	RETURNS geometry(MultiPolygon)
LANGUAGE sql IMMUTABLE
	RETURN ae_buffer_with_tolerance(v_geometry, FALSE);
