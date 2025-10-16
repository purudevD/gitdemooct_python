SELECT COUNT(*) FROM stations;

SELECT * FROM stations FETCH FIRST 5 ROWS ONLY;



SELECT COUNT(*) FROM measurements;


SELECT * FROM measurements  ORDER BY timestamp FETCH FIRST 5 ROWS ONLY;

SELECT * FROM measurements 
WHERE
timestamp = '2012-03-01 03:00:00'
AND
station_id = 1;


SELECT *
FROM
measurements
LEFT JOIN
stations
ON
measurements.station_id = stations.id
WHERE
timestamp = '2012-03-01 03:00:00'
AND
station_id = 1;




EXPLAIN
SELECT *
FROM
measurements
LEFT JOIN
stations
ON
measurements.station_id = stations.id
WHERE
timestamp = '2012-03-01 03:00:00'
AND
station_id = 1;


SET max_parallel_workers_per_gather = 0;

EXPLAIN
SELECT *
FROM
measurements
LEFT JOIN
stations
ON
measurements.station_id = stations.id
WHERE
timestamp = '2012-03-01 03:00:00'
AND
station_id = 1;


EXPLAIN
SELECT * FROM measurements
WHERE
timestamp = '2012-03-01 03:00:00';


CREATE INDEX measurements_timestamp ON measurements(timestamp);

EXPLAIN
SELECT * FROM measurements
WHERE
timestamp = '2012-03-01 03:00:00';




EXPLAIN
SELECT *
FROM
measurements
LEFT JOIN
stations
ON
measurements.station_id = stations.id
WHERE
timestamp = '2012-03-01 03:00:00'
AND
station_id = 1
FETCH FIRST 10 ROWS ONLY;




EXPLAIN SELECT * FROM measurements ORDER BY timestamp  ; --- 7.366

SELECT * FROM measurements ORDER BY timestamp, station_id;  -- 9.217

CREATE INDEX measurements_timestamp_station_id 
ON measurements(timestamp, station_id);

SELECT * FROM measurements ORDER BY timestamp, station_id; -- 4.801


EXPLAIN SELECT * FROM measurements ORDER BY timestamp, station_id; 




EXPLAIN
SELECT *
FROM
measurements
LEFT JOIN
stations
ON
measurements.station_id = stations.id
WHERE
timestamp = '2012-03-01 03:00:00'
AND
station_id = 1;



-- ORDER BY
EXPLAIN
SELECT * FROM measurements
ORDER BY
		timestamp ASC, station_id ASC;



-- ORDER BY
--  for 1800000 random (2020-01-01, 2025-01-01), random(10, 200), random(1, 35)
-- 1st Normal form , 2nd Normal form and 3rd Normal form
EXPLAIN
SELECT * FROM measurements
ORDER BY
		timestamp DESC, station_id DESC;



-- ORDER BY
EXPLAIN
SELECT * FROM measurements
ORDER BY
		station_id DESC, timestamp DESC;


-- ORDER BY
EXPLAIN
SELECT * FROM measurements
ORDER BY
		timestamp ASC  , station_id DESC;


SELECT * FROM measurements;

SELECT timestamp, num_bikes, station_id, COUNT(*)
FROM
measurements
GROUP BY timestamp, num_bikes, station_id
HAVING COUNT(*) > 1;

EXPLAIN
SELECT timestamp, station_id, COUNT(*)
FROM
measurements
GROUP BY timestamp,  station_id
HAVING COUNT(*) > 1;

-- unique index is basically an index that you would apply on column/columns
-- that are unique

CREATE UNIQUE INDEX measurements_timestamp_station_id_u
ON measurements(timestamp, station_id);

explain
SELECT * FROM 
measurements
WHERE
timestamp = '2013-09-07 12:00:00'
AND
station_id = 1;


SELECT timestamp, station_id
FROM
measurements
GROUP BY timestamp, station_id
HAVING COUNT(*) > 1 ;

DELETE FROM measurements
WHERE
timestamp >= '2013-01-01 00:00:00'
AND
timestamp <= '2013-12-31 23:59:59'
AND
station_id = 1;



CREATE UNIQUE INDEX measurements_timestamp_station_id_u
ON measurements(timestamp, station_id);


EXPLAIN 
SELECT DISTINCT timestamp, station_id FROM measurements
FETCH FIRST 10 ROWS ONLY;

SELECT * FROM measurements FETCH FIRST 10 ROWS ONLY;

-- THERE is an unique index applied on the timestamp and station_id
INSERT INTO  measurements
(timestamp, num_bikes, station_id)
VALUES
('2012-03-01 01:00:00', 20, 1);