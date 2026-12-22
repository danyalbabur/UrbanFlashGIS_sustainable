-- ============================================================================
-- UrbanFlashGIS (GMT 352) - Spatial & Operational Analytical Queries (W3)
-- ============================================================================

-- Q1: Database Realization Audit (200+ rows per table & PostGIS validity check)
SELECT 'catchment_basins' AS table_name, COUNT(*) AS row_count, COUNT(*) FILTER (WHERE ST_IsValid(geom)) AS valid_geoms FROM catchment_basins
UNION ALL SELECT 'drainage_nodes', COUNT(*), COUNT(*) FILTER (WHERE ST_IsValid(geom)) FROM drainage_nodes
UNION ALL SELECT 'weather_grid_stations', COUNT(*), COUNT(*) FILTER (WHERE ST_IsValid(geom)) FROM weather_grid_stations
UNION ALL SELECT 'rainfall_records', COUNT(*), NULL FROM rainfall_records
UNION ALL SELECT 'system_users', COUNT(*), NULL FROM system_users
UNION ALL SELECT 'flood_incidents', COUNT(*), COUNT(*) FILTER (WHERE ST_IsValid(geom)) FROM flood_incidents
UNION ALL SELECT 'maintenance_actions', COUNT(*), NULL FROM maintenance_actions;

-- Q2 (Stormwater Engineer - FR-02 & FR-06):
-- Point-in-Polygon (ST_Within) Hotspot Ranking: Top 10 highest-risk basins with blocked drains & verified floods
SELECT
    b.basin_name,
    b.district_name,
    b.impervious_pct,
    b.mean_slope_deg,
    b.risk_score,
    COUNT(DISTINCT d.node_id) FILTER (WHERE d.status IN ('Blocked', 'Partially_Blocked')) AS compromised_drains,
    COUNT(DISTINCT f.incident_id) FILTER (WHERE f.verification_status IN ('Verified', 'Resolved')) AS verified_floods,
    ROUND(AVG(f.water_depth_cm), 1) AS avg_water_depth_cm
FROM catchment_basins b
LEFT JOIN drainage_nodes d ON ST_Within(d.geom, b.geom)
LEFT JOIN flood_incidents f ON ST_Within(f.geom, b.geom)
GROUP BY b.basin_id
ORDER BY verified_floods DESC, b.risk_score DESC
LIMIT 10;

-- Q3 (Operations & BR-04 - FR-05 & FR-06):
-- 100m Metric Buffer (ST_DWithin in EPSG:32636): Critical/High verified floods near blocked drains lacking completed clearance
SELECT
    f.incident_id,
    b.district_name,
    f.severity,
    f.water_depth_cm,
    d.node_id,
    d.node_type,
    d.status AS drain_status,
    ROUND(ST_Distance(f.geom, d.geom)::numeric, 1) AS distance_m
FROM flood_incidents f
JOIN catchment_basins b ON f.basin_id = b.basin_id
JOIN drainage_nodes d ON ST_DWithin(f.geom, d.geom, 100.0)
WHERE f.verification_status = 'Verified'
  AND f.severity IN ('High', 'Critical')
  AND d.status IN ('Blocked', 'Partially_Blocked')
  AND NOT EXISTS (
      SELECT 1 FROM maintenance_actions m
      WHERE m.node_id = d.node_id AND m.action_status = 'Completed'
  )
ORDER BY f.water_depth_cm DESC, distance_m ASC
LIMIT 15;

-- Q4 (Disaster Coordinator - FR-03 & FR-06):
-- Spatiotemporal KNN Nearest-Neighbor (<->): Cross-check verified floods with nearest ERA5 station peak rainfall (+/- 3 hours)
SELECT
    f.incident_id,
    f.reported_at,
    f.severity,
    f.water_depth_cm,
    nearest_st.station_code,
    ROUND(nearest_st.dist_m::numeric, 1) AS station_dist_m,
    MAX(r.intensity_mm_hr) AS peak_rainfall_mm_hr,
    BOOL_OR(r.is_flash_threshold_exceeded) AS threshold_exceeded
FROM flood_incidents f
CROSS JOIN LATERAL (
    SELECT s.station_id, s.station_code, ST_Distance(f.geom, s.geom) AS dist_m
    FROM weather_grid_stations s
    ORDER BY f.geom <-> s.geom
    LIMIT 1
) nearest_st
JOIN rainfall_records r
  ON r.station_id = nearest_st.station_id
 AND r.recorded_at BETWEEN (f.reported_at - INTERVAL '3 hours') AND (f.reported_at + INTERVAL '3 hours')
WHERE f.verification_status IN ('Verified', 'Resolved')
GROUP BY f.incident_id, f.reported_at, f.severity, f.water_depth_cm, nearest_st.station_code, nearest_st.dist_m
ORDER BY peak_rainfall_mm_hr DESC, f.water_depth_cm DESC
LIMIT 15;

-- Q5 (UN SDG Indicator 13.1.1 - FR-07):
-- Estimated disaster-affected population per district using spatial polygon area & verified flood exposure
SELECT
    b.district_name,
    COUNT(DISTINCT b.basin_id) AS flood_hit_basins,
    COUNT(f.incident_id) AS verified_incidents,
    ROUND(SUM(DISTINCT (ST_Area(b.geom) / 1000000.0))::numeric, 2) AS affected_area_sqkm,
    ROUND(AVG(b.impervious_pct), 1) AS avg_impervious_pct,
    ROUND(SUM(DISTINCT (ST_Area(b.geom) / 1000000.0) * b.pop_density * 0.15)::numeric, 0) AS est_directly_affected_pop
FROM catchment_basins b
JOIN flood_incidents f ON f.basin_id = b.basin_id
WHERE f.verification_status IN ('Verified', 'Resolved')
GROUP BY b.district_name
ORDER BY est_directly_affected_pop DESC;

-- Q6 (UN SDG Indicator 13.1.3 - FR-05 & FR-07):
-- Municipal climate adaptation audit: Maintenance completion rates & average emergency response duration by district
SELECT
    b.district_name,
    COUNT(m.action_id) AS total_actions,
    COUNT(*) FILTER (WHERE m.action_status = 'Completed') AS completed_actions,
    COUNT(*) FILTER (WHERE m.action_type = 'Preventive_Cleaning') AS preventive_cleanings,
    COUNT(*) FILTER (WHERE m.action_type = 'Capacity_Upgrade') AS capacity_upgrades,
    ROUND(100.0 * COUNT(*) FILTER (WHERE m.action_status = 'Completed') / NULLIF(COUNT(*), 0), 1) AS completion_rate_pct,
    ROUND(AVG(EXTRACT(EPOCH FROM (m.completed_at - m.created_at)) / 3600.0) FILTER (WHERE m.completed_at IS NOT NULL)::numeric, 2) AS avg_resolution_hours
FROM maintenance_actions m
JOIN drainage_nodes d ON m.node_id = d.node_id
JOIN catchment_basins b ON d.basin_id = b.basin_id
GROUP BY b.district_name
ORDER BY completion_rate_pct DESC, total_actions DESC;
