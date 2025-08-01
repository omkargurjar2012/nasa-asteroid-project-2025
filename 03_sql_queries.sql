
-- 1. Count how many times each asteroid has approached Earth
SELECT a.id, a.name, COUNT(ca.close_approach_date) AS num_approaches
FROM asteroids a
JOIN close_approach ca ON a.id = ca.neo_reference_id
GROUP BY a.id, a.name
ORDER BY num_approaches DESC
LIMIT 10;

-- 2. Top 10 fastest asteroids
SELECT ca.neo_reference_id, a.name, ca.close_approach_date, ca.relative_velocity_kmph
FROM close_approach ca
JOIN asteroids a ON ca.neo_reference_id = a.id
ORDER BY ca.relative_velocity_kmph DESC
LIMIT 10;

-- 3. Find potentially hazardous asteroids that have approached Earth more than 3 times
SELECT a.id, a.name, COUNT(*) as approach_count
FROM asteroids a
JOIN close_approach ca ON a.id = ca.neo_reference_id
WHERE a.is_potentially_hazardous_asteroid = 1
GROUP BY a.id, a.name
HAVING approach_count > 3
ORDER BY approach_count DESC;

-- 4. Get the asteroid with the fastest ever approach speed
SELECT ca.neo_reference_id, a.name, ca.relative_velocity_kmph, ca.close_approach_date
FROM close_approach ca
JOIN asteroids a ON ca.neo_reference_id = a.id
ORDER BY ca.relative_velocity_kmph DESC
LIMIT 1;

-- 5. Find asteroids that passed closer than the Moon (miss_distance_lunar < 1)
SELECT a.name, ca.close_approach_date, ca.miss_distance_lunar
FROM close_approach ca
JOIN asteroids a ON ca.neo_reference_id = a.id
WHERE ca.miss_distance_lunar < 1
ORDER BY ca.miss_distance_lunar ASC;

