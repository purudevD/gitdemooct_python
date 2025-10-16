SELECT * FROM employee_revised LIMIT 10;

-- What is the fraction of salary to the MAX salary in the organization for every employee

-- max == 500000 100000 100000/500000 = 0.20

WITH max_sal
AS(
SELECT *, (SELECT MAX(salary) FROM employee_revised) AS max_salary
FROM employee_revised
)

SELECT *, ROUND((salary * 1.0 /max_salary) , 3) AS fraction_sal
FROM max_sal;

-- This is how ABS (absolute) works
SELECT ABS(-383), ABS(393), ABS(-383.000/38), ABS(383.38)

-- Sort the table by difference of employee salary to the average salary of the organization

--Psedocode


-- first we find the AVG sal
SELECT AVG(salary)  AS avg_sal FROM employee_revised;

-- difference between emp sal and avg sal
-- Pass average salary as a subquery
SELECT *, ABS(salary - (SELECT AVG(salary)  AS avg_sal FROM employee_revised)) AS sal_diff_avg
FROM
employee_revised
ORDER BY sal_diff_avg;


-- Sort the table by difference of employee salary to the average salary of their respective department

-- Average salary by department
WITH emp_avg_sal
AS
(
SELECT emp_dept, AVG(salary) AS avg_sal
FROM
employee_revised
GROUP  BY emp_dept
)

SELECT e.*,
		eas.avg_sal,
		ABS(e.salary - eas.avg_sal) AS sal_diff_avg
FROM
employee_revised AS e
INNER JOIN
	emp_avg_sal AS eas
ON
	e.emp_dept = eas.emp_dept
ORDER BY sal_diff_avg, emp_dept;


-- windows function
SELECT *,
		MAX(salary) OVER()  FROM employee_revised;


-- windows function
SELECT *,
		MIN(salary) OVER()  FROM employee_revised;


-- windows function
SELECT *,
		SUM(salary) OVER()  FROM employee_revised;


-- windows function
SELECT *,
		AVG(salary) OVER()  FROM employee_revised;


-- windows function
SELECT *,
		COUNT(salary) OVER()  FROM employee_revised;

-- SORT THE REcords by employees whose salary is closest to the average salary of the organization?


SELECT *, 
       ABS(salary - AVG(salary) OVER ()) AS salary_diff
FROM employee_revised
ORDER BY salary_diff ASC;

WITH
emp_details
AS
(
SELECT *,
		AVG(salary) OVER() AS avg_sal  FROM employee_revised
		)

SELECT *
FROM
emp_details
ORDER BY ABS(salary - avg_sal)


SELECT *,
		AVG(salary) OVER(PARTITION BY emp_dept) AS avg_sal,
		ABS(salary - (AVG(salary) OVER () )) AS sal_diff
FROM employee_revised
ORDER BY sal_diff ASC;


--
SELECT *,
		AVG(salary) OVER(PARTITION BY emp_dept)  FROM employee_revised;

SELECT *,
		MAX(salary) OVER(PARTITION BY emp_dept)  FROM employee_revised;

SELECT *,
		MIN(salary) OVER(PARTITION BY emp_dept)  FROM employee_revised;

-- find the employee who earn the MAX and MIN salary in their respective departments

--  window functions are not allowed in WHERE
SELECT * FROM employee_revised
WHERE
salary = (MAX(salary) OVER(PARTITION BY emp_dept))



SELECT * --- THIS is the Outer Query
FROM (
    		SELECT *,
           	MAX(salary) OVER (PARTITION BY emp_dept) AS max_salary,
           	MIN(salary) OVER (PARTITION BY emp_dept) AS min_salary
    FROM employee_revised
) AS sub_query_result
WHERE sub_query_result.salary = sub_query_result.max_salary OR 
			sub_query_result.salary = sub_query_result.min_salary
ORDER BY emp_dept, salary;

WITH emp_info
AS
(
SELECT *, MAX(salary) OVER(PARTITION BY emp_dept) AS max_sal,
		  MIN(salary) OVER (PARTITION BY emp_dept) AS min_sal
FROM
		employee_revised
)

SELECT emp_id,
		emp_name,
		emp_dept,
		doj,
		salary
FROM emp_info
WHERE
	emp_info.salary = emp_info.min_sal
OR
	emp_info.salary = emp_info.max_sal
ORDER BY 
	emp_dept, salary


SELECT 10 = 10;

SELECT 10 = 11;

-- ROW_NUMBER()

SELECT ROW_NUMBER() OVER(), * -- OVER()  means that the entire table is one window
FROM
employee_revised

SELECT ROW_NUMBER() OVER(ORDER BY salary ASC) , *
FROM
employee_revised


SELECT ROW_NUMBER() OVER(PARTITION BY emp_dept ORDER BY salary ASC) , *
FROM
employee_revised

SELECT *
FROM
(
SELECT ROW_NUMBER() OVER(PARTITION BY emp_dept ORDER BY salary ASC) AS row_salary , *
FROM
employee_revised
) AS inner_tab
WHERE
	inner_tab.row_salary  = 10



SELECT *
FROM
(
SELECT ROW_NUMBER() OVER(PARTITION BY emp_dept ORDER BY salary DESC) AS row_salary , *
FROM
employee_revised
) AS inner_tab
WHERE
	inner_tab.row_salary  = 10

UNION 


SELECT *
FROM
(
SELECT ROW_NUMBER() OVER(PARTITION BY emp_dept ORDER BY salary ASC) AS row_salary , *
FROM
employee_revised
) AS inner_tab
WHERE
	inner_tab.row_salary  = 10

ORDER BY emp_dept, salary



CREATE TABLE dummy_temp_em
(
	emp_name VARCHAR(100) NOT NULL,
	emp_dept VARCHAR(100) NOT NULL,
	salary INT NOT NULL
);

INSERT INTO dummy_temp_em VALUES
('Amit', 'IT', 50000),
('Mohit', 'IT', 60000),
('Ajay', 'NonIT', 70000),
('Alok', 'NonIT', 80000);

SELECT ROW_NUMBER() OVER(ORDER BY SALARY DESC), * FROM dummy_temp_em



INSERT INTO dummy_temp_em VALUES
('Pranav', 'IT', 80000),
('Lakshman', 'IT', 90000),
('Anamika', 'NonIT', 70000),
('Ujjawal', 'NonIT', 80000);

SELECT *
FROM
(
SELECT ROW_NUMBER() OVER(ORDER BY SALARY DESC) AS salary_rank_emp, * FROM dummy_temp_em
) AS inner_tab
WHERE
inner_tab.salary_rank_emp = 2;




SELECT ROW_NUMBER() OVER(PARTITION BY emp_dept ORDER BY SALARY DESC) AS salary_rank_emp, * FROM dummy_temp_em


-- inserting a duplicate record

INSERT INTO dummy_temp_em VALUES
('Pranav', 'IT', 80000);



INSERT INTO dummy_temp_em VALUES
('Pranav', 'IT', 80000);

INSERT INTO dummy_temp_em VALUES
('Pranav', 'IT', 80000);

INSERT INTO dummy_temp_em VALUES
('Pranav', 'IT', 80000);

INSERT INTO dummy_temp_em VALUES
('Pranav', 'IT', 80000);

INSERT INTO dummy_temp_em VALUES
('Pranav', 'IT', 80000);




INSERT INTO dummy_temp_em VALUES
('Malvika', 'NonIT', 58000);


INSERT INTO dummy_temp_em VALUES
('Harmeet', 'IT', 90000);

INSERT INTO dummy_temp_em VALUES
('Rakesh', 'NonIT', 90000);


SELECT * FROM dummy_temp_em
ORDER BY  emp_name, salary;

-- How do we remove duplicate rows in a table
SELECT ROW_NUMBER() OVER(PARTITION BY emp_dept ORDER BY salary),
	*
FROM
dummy_temp_em;


SELECT *
FROM
(
SELECT ROW_NUMBER() OVER(PARTITION BY 	emp_name,
										emp_dept,
										salary
										) AS row_rank,
	*
FROM
dummy_temp_em
) AS inn_t


-- LOOK INTO THIS
-- This is where we got stuck in class
-- each row in a table has a ctid
-- the ctid is a The physical location of the row version within its table.
-- Note that although the ctid can be used to locate the row version very quickly
DELETE FROM dummy_temp_em
WHERE
ctid
IN
(
SELECT row_ctid
FROM
(
SELECT ROW_NUMBER() OVER(PARTITION BY 	emp_name,
										emp_dept,
										salary
										) AS row_rank,
	*,
		ctid AS row_ctid -- internal id provided by postgres to main a row
FROM
dummy_temp_em
) AS inn_t
WHERE
inn_t.row_rank > 1
) ;

--- RANK
SELECT *, 
		RANK() OVER(ORDER  BY salary DESC ) AS rank_salary
FROM
dummy_temp_em;

SELECT *, 
		RANK() OVER(PARTITION BY  emp_dept ORDER  BY salary DESC ) AS rank_salary
FROM
dummy_temp_em;


-- find the third highest salary in each department
-- both ROW_NUMBER and RANK would not work


SELECT *
FROM
(
SELECT *, 
		RANK() OVER(PARTITION BY  emp_dept ORDER  BY salary DESC ) AS rank_salary
FROM
dummy_temp_em
) AS inn_tab
WHERE
	inn_tab.rank_salary = 3;



SELECT *
FROM
(
SELECT *, 
		DENSE_RANK() OVER(PARTITION BY  emp_dept ORDER  BY salary DESC ) AS rank_salary
FROM
dummy_temp_em
) AS inn_tab
WHERE
	inn_tab.rank_salary = 3;


SELECT *
FROM
(
SELECT * , 
		DENSE_RANK() OVER (PARTITION BY emp_dept ORDER BY doj ASC) AS rank_doj
FROM employee_revised
) AS inn_tab
WHERE
	inn_tab.rank_doj = 10


-- Newest employee in each department
SELECT *
FROM
(
SELECT * , 
		DENSE_RANK() OVER (PARTITION BY emp_dept ORDER BY doj DESC) AS rank_doj
FROM employee_revised
) AS inn_tab
WHERE
	inn_tab.rank_doj = 1;



SELECT * FROM dummy_temp_em ORDER BY salary DESC
LIMIT 1;

SELECT *
FROM
(
SELECT *, DENSE_RANK() OVER(ORDER BY salary DESC) AS sal_ran
FROM
dummy_temp_em
)
AS in_t
WHERE
in_t.sal_ran = 1;