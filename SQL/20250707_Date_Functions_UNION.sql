SHOW TIMEZONE; -- +5:30 AHEAD of GMT

SELECT NOW(); --- TIMESTAMP with Timezone , TIMESTAMPTZ

SELECT TIMEOFDAY();

SELECT CURRENT_DATE;

SELECT CURRENT_TIME;

SELECT EXTRACT(MONTH FROM  NOW())

SELECT EXTRACT(YEAR FROM NOW())

SELECT EXTRACT(DAY FROM NOW())

SELECT EXTRACT(HOUR FROM NOW());

SELECT EXTRACT(MINUTE FROM NOW());

SELECT EXTRACT(DOW FROM NOW()); -- MONDAY = 1 AND SUNDAY = 7

SELECT EXTRACT(DOY FROM NOW());

SELECT EXTRACT(QUARTER FROM NOW());

SELECT EXTRACT(WEEK FROM NOW());

-- USER DEFINED FUNCTION -- TIMESTAMP as an input and get Text as output
SELECT NOW();

SELECT NOW() AT TIME ZONE 'America/New_York';

SELECT NOW() AT TIME ZONE 'ASIA/TOKYO';

SELECT * FROM pg_timezone_names WHERE name LIKE '%Hong%';


SELECT NOW() AT TIME ZONE 'ASIA/Hong_Kong';

SELECT NOW() + INTERVAL '7 DAYS';


SELECT NOW() + INTERVAL '7 DAYS 10 HOURS';

SELECT INTERVAL '20 DAYS' + INTERVAL '5 DAYS' + INTERVAL '3 HOURS';


SELECT NOW() - (INTERVAL '20 DAYS' + INTERVAL '5 DAYS' + INTERVAL '3 HOURS') ;

SELECT DATE '2025-10-10' +  (INTERVAL '20 DAYS' + INTERVAL '5 DAYS' + INTERVAL '3 HOURS') ;

SELECT AGE( CURRENT_DATE,  DATE '2000-01-01');

SELECT AGE(DATE '2026-01-01', NOW())

SELECT DATE '2020-10-10';

SELECT AGE(TIMESTAMP '2020-10-10',  DATE '2000-01-01') ;

SELECT DATE_PART('YEAR', CURRENT_TIMESTAMP);

SELECT DATE_PART('MONTH', CURRENT_TIMESTAMP);

SELECT DATE_PART('DOW', CURRENT_TIMESTAMP);

SELECT DATE_PART('QUARTER', NOW());

SELECT MAKE_DATE(2025, 10, 19);


SELECT MAKE_TIMESTAMPTZ(2025, 10, 19, 20, 58, 19.0, 'Asia/Kolkata');

SELECT AGE(MAKE_TIMESTAMPTZ(2025, 10, 19, 20, 58, 19.0, 'Asia/Kolkata'), NOW());

SELECT AGE(MAKE_DATE(2025,3, 22)) < INTERVAL '7 DAYS';

SELECT DATE_TRUNC('YEAR', MAKE_TIMESTAMPTZ(2025, 10, 19, 20, 58, 19.0, 'Asia/Kolkata'))

SELECT DATE_TRUNC('MONTH', MAKE_TIMESTAMPTZ(2025, 10, 19, 20, 58, 19.0, 'Asia/Kolkata'));

SELECT DATE_TRUNC('DAY', MAKE_TIMESTAMPTZ(2025, 10, 19, 20, 58, 19.0, 'Asia/Kolkata'));

SELECT DATE_TRUNC('HOUR', MAKE_TIMESTAMPTZ(2025, 10, 19, 20, 58, 19.0, 'Asia/Kolkata'));

SELECT DATE_TRUNC('MINUTE', MAKE_TIMESTAMPTZ(2025, 10, 19, 20, 58, 19.0, 'Asia/Kolkata'));

SELECT DATE_TRUNC('WEEK', MAKE_TIMESTAMPTZ(2025, 10, 19, 20, 58, 19.0, 'Asia/Kolkata'));

SELECT DATE_TRUNC('QUARTER', MAKE_TIMESTAMPTZ(2025, 11, 19, 20, 58, 19.0, 'Asia/Kolkata'));



SELECT * FROM students_copy;

SELECT firstname || ' ' || lastname AS full_name
FROM
students_copy;

SELECT 'Name:'||firstname ||  lastname ||', email:'||email ||', course:'||course_id AS student_description
FROM
students_copy;


SELECT 'SQL is fun. ' || 'Python is a lot of fun' || NULL;

SELECT COALESCE(NULL, 'SQL', 'Python', '10'); -- the values passed in the COALESCE should be of the same type


SELECT COALESCE(NULL, 'SQL', 'Python', 10); -- the values passed in the COALESCE should be of the same type

SELECT COALESCE(NULL, 'SQL', 'Python', CAST(10 AS VARCHAR(2)));

-- This code will fail, because Not Found is a text and cannot be used with INT col
SELECT firstname,
		lastname,
		age,
		COALESCE(course_id, 'NOT Found')
FROM students_copy;


SELECT firstname,
		lastname,
		age,
		COALESCE(course_id, 0)
FROM students_copy;

SELECT firstname,
		lastname,
		age,
		COALESCE(CAST(course_id AS VARCHAR(4)), 'N/A') AS course_id
FROM students_copy;


SELECT 'Name:'||firstname||' ' ||lastname  ||', email:'||email||', course:'||
		COALESCE(CAST(course_id AS VARCHAR(4)), 'N/A') AS student_desc
FROM students_copy;


SELECT * FROM employees;

-- The output that I want to see is
-- all the employees who get the MAX salary in their departments
-- all the employees who get the MIN salary in their departments
-- want to see both these sets of people in a single query


SELECT MAX(salary), employee_dept FROM employees
GROUP BY employee_dept;

-- Get the names of the people who earn the MAX salary in each department
SELECT employees.*, -- This SELECT statement will think that it is working with two tables inner_tab and employees
'Max Salary' AS salary_desc
FROM
(
SELECT		
		MAX(salary) AS max_salary,
		employee_dept
FROM
	employees
GROUP BY
	employee_dept
) AS inner_tab
INNER JOIN
employees
ON
inner_tab.max_salary = employees.salary
AND
inner_tab.employee_dept = employees.employee_dept 

UNION

SELECT employees.*,
'Min Salary' AS salary_description
FROM
(
SELECT 
MIN(salary) AS min_salary,
employee_dept
FROM
employees
GROUP BY
employee_dept
) AS inner_tab
INNER JOIN
employees
ON
inner_tab.min_salary = employees.salary
AND
inner_tab.employee_dept = employees.employee_dept 
ORDER BY salary DESC;

-- What is the difference between UNION and the UNION ALL
SELECT * FROM employees WHERE employee_dept = 'SD-DB' ORDER BY salary DESC LIMIT 10;


-- QUERY WILL run on Postgres and not on SQL SERVER
SELECT * FROM employees WHERE employee_dept = 'SD-DB' ORDER BY salary DESC
FETCH FIRST 10 ROWS ONLY;

SELECT * FROM employees WHERE employee_dept = 'SD-DB' ORDER BY salary DESC OFFSET 1
FETCH FIRST 10 ROWS ONLY; -- Instead of LIMIT use FETCH FIRST 10 ROWS ONLY;



SELECT * FROM employees WHERE employee_dept = 'SD-DB' ORDER BY salary DESC OFFSET 9
FETCH FIRST 10 ROWS ONLY;


-- UNION will remove duplicate rows of date
(
SELECT * FROM employees WHERE employee_dept = 'SD-DB' ORDER BY salary DESC
FETCH FIRST 10 ROWS ONLY
)
UNION
(
SELECT * FROM employees WHERE salary > 200000 ORDER BY salary DESC
)
ORDER BY salary DESC;

-- UNION ALL  will not remove the duplicates
(
SELECT * FROM employees WHERE employee_dept = 'SD-DB' ORDER BY salary DESC
FETCH FIRST 10 ROWS ONLY
)
UNION ALL
(
SELECT * FROM employees WHERE salary > 200000 ORDER BY salary DESC
)
ORDER BY salary DESC;





-- UNION will remove duplicate rows of date
(
SELECT * FROM employees WHERE employee_dept = 'SD-DB' ORDER BY salary DESC
FETCH FIRST 10 ROWS ONLY
)
UNION
(
SELECT * FROM employees WHERE salary > 200000 ORDER BY salary DESC
)
ORDER BY salary DESC;

-- ERROR:  UNION types integer and character varying cannot be matched
(
SELECT employee_id,
		employee_email,
		salary, ---the third column is of type INTEGER
		employee_name,
		employee_dept
		FROM employees WHERE employee_dept = 'SD-DB' ORDER BY salary DESC
FETCH FIRST 10 ROWS ONLY
)
UNION ALL
(
SELECT * FROM employees WHERE salary > 200000 ORDER BY salary DESC -- THE third column is of type VARCHAR
)
ORDER BY salary DESC;

-- Error because --> each UNION query must have the same number of columns
(
SELECT employee_id,
		employee_name,	
		employee_email
		
		FROM employees WHERE employee_dept = 'SD-DB' ORDER BY salary DESC
FETCH FIRST 10 ROWS ONLY
)
UNION ALL
(
SELECT * FROM employees WHERE salary > 200000 ORDER BY salary DESC -- THE third column is of type VARCHAR
)
ORDER BY salary DESC;





--- this as per the data does not make sense as we are repeating the employee_name 3 times
-- but as per the SQL syntax the code will work and give an output
(
SELECT employee_id,
		employee_name,	
		employee_name,
		employee_name,
		employee_id AS salary
		
		FROM employees WHERE employee_dept = 'SD-DB' ORDER BY salary DESC
FETCH FIRST 10 ROWS ONLY
)
UNION ALL
(
SELECT * FROM employees WHERE salary > 200000 ORDER BY salary DESC -- THE third column is of type VARCHAR
)
ORDER BY salary DESC;
