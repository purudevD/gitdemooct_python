SELECT * FROM students_copy;

SELECT * FROM students_copy WHERE course_id IS NULL;

SELECT  5 + 5 AS result_of_sum;

SELECT 5  + 10.383 AS result_of_sum;

SELECT 5 + NULL;

-- Check if the column payment_status HAS NULL values
SELECT * FROM students_copy WHERE payment_status IS NULL;


SELECT DISTINCT payment_status FROM students_copy;

SELECT * FROM students_copy
WHERE
id = 200;

SELECT * FROM students_copy WHERE email IS NULL;
-- This means that there are no Students with NULL email id

-- SET The email for student id = 200 to NULL
UPDATE students_copy
SET email = NULL
WHERE
id = 200;

SELECT NULL = NULL;
SELECT 5 = 5;
SELECT 5 = 6;


SELECT * FROM students_copy WHERE email IS NULL;

SELECT 5 *  5 + NULL;

SELECT * FROM employees;

SELECT * FROM students_copy;

-- Number of columns in the tables?
SELECT COUNT(*) FROM students_copy;

-- get the number of values for course_id?
SELECT COUNT( DISTINCT course_id) FROM students_copy;

SELECT DISTINCT course_id FROM students_copy ORDER BY course_id;

SELECT DISTINCT course_id FROM students_copy ORDER BY course_id DESC; -- NULL is at position 1, NULL Has the highest value

-- get the number of values for course_id?
SELECT COUNT(course_id) FROM students_copy WHERE course_id IS NOT NULL;

-- by default COUNT will not consider NULL values
SELECT COUNT(course_id) FROM students_copy;


SELECT MAX(course_id) FROM students_copy;
SELECT MAX(course_id) FROM students_copy WHERE course_id IS NOT NULL;

SELECT SUM(course_id) FROM students_copy;
SELECT SUM(course_id) FROM students_copy WHERE course_id IS NOT NULL;
SELECT ROUND(AVG(course_id), 3) FROM students_copy ;

DROP TABLE IF EXISTS dummy_t;
CREATE TABLE dummy_t
(
	firstname VARCHAR(100),
	lastname VARCHAR(100),
	salary int
);


INSERT INTO dummy_t
(firstname, lastname, salary)
VALUES
('Harmeet', 'Singh', 50000),
('Kamal', NULL, 60000),
(NULL, 'Krishnamoorthy', 45000),
(NULL, NULL, NULL);

INSERT INTO dummy_t
(firstname, lastname, salary)
VALUES
(NULL, NULL, NULL),
(NULL, NULL, NULL);

SELECT * FROM dummy_t;

SELECT COUNT(*) FROM dummy_t; -- the NULL values are considered

SELECT COUNT(firstname) FROM dummy_t; -- the NULL values are not considered

SELECT COUNT(lastname) FROM dummy_t;

SELECT AVG(salary) FROM dummy_t
SELECT * FROM dummy_t

-- IN ARTHEMETIC Operations int / int = int
SELECT (50000 + 60000 + 45000) / 3.0 ;

SELECT * FROM dummy_t
WHERE
firstname = 'Harmeet';

DELETE FROM  dummy_t
WHERE
firstname = 'Harmeet';


SELECT * FROM students_copy;

-- there raea few operations that you can do on string
SELECT LENGTH(firstname) FROM students_copy;


SELECT  firstname FROM students_copy
ORDER BY LENGTH(firstname) DESC;

-- you want to fetch those records where the length of firstname is >= 6

SELECT * FROM  students_copy
WHERE
LENGTH(firstname) >= 6;



-- You want to get a count of student name by its length?

SELECT *
FROM students_copy
WHERE
firstname = 'Christopher';

-- use the distinct as a subquery
SELECT LENGTH(inner_tab.firstname), COUNT(*) AS name_length
FROM
(
SELECT DISTINCT(firstname)  AS firstname FROM students_copy
) AS inner_tab
GROUP BY LENGTH(inner_tab.firstname)
ORDER BY name_length;

-- functions that can be applied on string
-- functions that can be applied on VARCHAR DATATYPE

SELECT ROUND(393449/433.000, 3) -- ROUND function is applied on the NUMERIC data type


SELECT 
		firstname,
		LENGTH(firstname),
		LENGTH(lastname),
		UPPER(firstname),
		LOWER(firstname),
		TRIM(firstname)
FROM
	students_copy;

SELECT TRIM('    SQL Is a lot of Fun      ')

SELECT SUBSTRING(firstname, 1,  1) ,
		SUBSTRING(firstname, 1, 2)
		FROM students_copy;


SELECT * FROM students_copy
WHERE
UPPER(SUBSTRING(firstname, 1, 1)) = 'A'
ORDER BY LENGTH(TRIM(firstname)) DESC;



SELECT * FROM students_copy
WHERE
LOWER(SUBSTRING(firstname, 1, 1)) = 'a'
ORDER BY LENGTH(TRIM(firstname)) DESC;