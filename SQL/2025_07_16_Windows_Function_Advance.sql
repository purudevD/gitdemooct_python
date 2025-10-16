-- LAG and LEAD
-- LAG , LEAD

SELECT * FROM employee_revised
ORDER BY emp_dept, doj;

WITH emp_doj
AS
(
SELECT *,
		DENSE_RANK() OVER(PARTITION BY emp_dept ORDER BY doj) AS emp_joing_rank
FROM
		employee_revised
)

SELECT p.emp_name AS prev_emp_name,
		p.emp_dept,
		p.doj AS prev_doj,
		p.salary AS prev_emp_sal,
		n.emp_name AS next_emp_name,
		
		n.doj AS next_doj,
		n.salary AS next_emp_sal,
	n.salary - p.salary AS sal_diff
FROM
emp_doj as p
INNER JOIN 
emp_doj as n
ON
p.emp_dept = n.emp_dept
AND
p.emp_joing_rank + 1 = n.emp_joing_rank
WHERE
n.salary - p.salary < 0;
-- to get all employees whose salary is greater than the next joined emp within the same department?

SELECT *,
			LAG(salary, 1) OVER(PARTITION BY emp_dept ORDER BY DOJ ) AS prev_salary
FROM
	employee_revised;


-- LAG and LEAD
SELECT *,
			LEAD(salary, 1) OVER(PARTITION BY emp_dept ORDER BY DOJ ) AS prev_salary
FROM
	employee_revised;



-- LAG and LEAD
SELECT *,
			LEAD(emp_name, 1) OVER(PARTITION BY emp_dept ORDER BY DOJ ) AS prev_salary
FROM
	employee_revised;


-- LAG and LEAD
SELECT *,
			LAG(emp_name, 1) OVER(PARTITION BY emp_dept ORDER BY DOJ ) AS prev_salary
FROM
	employee_revised;



SELECT * FROM employee_revised ORDER BY emp_dept;


-- get the MAX salary by department

SELECT *, MAX(salary) OVER(PARTITION BY emp_dept) AS max_sal
FROM
employee_revised

-- Step Number 2 change the MAX salary numerical value to a Name

WITH emp_de
AS
(
SELECT *, MAX(salary) OVER(PARTITION BY emp_dept) AS max_sal
FROM
employee_revised
)

SELECT ed.emp_id,
		ed.emp_name,
		ed.emp_dept,
		ed.doj,
		ed.salary,
		e.emp_name AS max_sal_emp
FROM emp_de AS ed
INNER JOIN
employee_revised AS e
ON
ed.emp_dept = e.emp_dept
AND
ed.max_sal = e.salary




-- windows function
SELECT *,
		first_value(emp_name)   OVER(PARTITION BY emp_dept
										ORDER BY salary DESC) AS max_sal_emp_name
FROM
	employee_revised;

-- windows function
SELECT *,
		first_value(doj)   OVER(PARTITION BY emp_dept
										ORDER BY salary DESC) AS max_sal_emp_name
FROM
	employee_revised;


SELECT *,
		last_value(emp_name)   OVER(PARTITION BY emp_dept
										ORDER BY salary DESC) AS min_sal_emp_name
FROM
	employee_revised;

-- FRAME (Complicated)

-- DEFAULT frame that PostGres


SELECT *,
		last_value(emp_name)   OVER(PARTITION BY emp_dept
										ORDER BY salary DESC
										RANGE BETWEEN
										UNBOUNDED PRECEDING
										AND
										CURRENT ROW) AS min_sal_emp_name
FROM
	employee_revised;

-- Change the default Frame

-- index 

SELECT *,
		last_value(emp_name)   OVER(PARTITION BY emp_dept
										ORDER BY salary DESC
										RANGE BETWEEN
										UNBOUNDED PRECEDING
										AND
										UNBOUNDED FOLLOWING) AS min_sal_emp_name
FROM
	employee_revised;



SELECT *,
		first_value(emp_name)   OVER(PARTITION BY emp_dept
										ORDER BY salary DESC
										RANGE BETWEEN
										UNBOUNDED PRECEDING
										AND
										UNBOUNDED FOLLOWING) AS min_sal_emp_name
FROM
	employee_revised;


SELECT *, MAX(salary) OVER(PARTITION BY emp_dept 
							RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW )
FROM employee_revised



SELECT *, MAX(salary) OVER(PARTITION BY emp_dept 
							RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING )
FROM employee_revised


--- LETS write a query with many windows funtion

SELECT emp_dept,
	MAX(salary) OVER(PARTITION BY emp_dept RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) 
			AS max_sal,
	MIN(salary) OVER(PARTITION BY emp_dept RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) 
			AS min_sal,
	AVG(salary) OVER(PARTITION BY emp_dept RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) 
			AS avg_sal,

	first_value(emp_name)   OVER(PARTITION BY emp_dept
										ORDER BY salary DESC
										RANGE BETWEEN
										UNBOUNDED PRECEDING
										AND
										UNBOUNDED FOLLOWING) AS max_sal_emp,

	last_value(emp_name)   OVER(PARTITION BY emp_dept
										ORDER BY salary DESC
										RANGE BETWEEN
										UNBOUNDED PRECEDING
										AND
										UNBOUNDED FOLLOWING) AS min_sal_emp
	FROM
	employee_revised

			

-- alias the PARTITION BY cluse and use the alias in the SELECT


SELECT emp_dept,
	MAX(salary) OVER w_part AS max_sal,
	MIN(salary) OVER w_part AS min_sal,
	AVG(salary) OVER w_part AS avg_sal,
	first_value(emp_name)   OVER w_part AS max_sal_emp,
	last_value(emp_name)   OVER w_part AS min_sal_emp
	FROM
	employee_revised
	WINDOW w_part AS (PARTITION BY emp_dept
										ORDER BY salary DESC
										RANGE BETWEEN
										UNBOUNDED PRECEDING
										AND
										UNBOUNDED FOLLOWING);

--  UNBOUNDED PRECEDING -->  FIRST ROW
--  CURRENT ROW --> CURRENT ROW IN THE RESULT SET
--  DEFAULT RANGE -- RANGE UNBOUNDED PRECEDING  AND CURRENT ROW
--  LAST_VALUE ==> RANGE UNBOUNDED PRECEDING AND CURRENT ROW
-- LAST_VALUE TO work --> RANGE UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
-- UNBOUNDED FOLLOWING is the last row of the Partition

-- Nth Value

SELECT emp_dept,
	MAX(salary) OVER w_part AS max_sal,
	MIN(salary) OVER w_part AS min_sal,
	AVG(salary) OVER w_part AS avg_sal,
	first_value(emp_name)   OVER w_part AS max_sal_emp,
	last_value(emp_name)   OVER w_part AS min_sal_emp,
	NTH_VALUE(emp_name, 2) OVER w_part AS second_highest_sal,
	NTH_VALUE(emp_name, 3) OVER w_part AS third_highest_sal
	FROM
	employee_revised
	WINDOW w_part AS (PARTITION BY emp_dept
										ORDER BY salary DESC
										RANGE BETWEEN
										UNBOUNDED PRECEDING
										AND
										UNBOUNDED FOLLOWING);


-- find the second highest sala and second lowest salary within the department
SELECT *
FROM(
SELECT *,
	DENSE_RANK() OVER(PARTITION BY emp_dept ORDER BY salary DESC) AS sal_rank
FROM
	employee_revised
) AS inn_ta
WHERE
inn_ta.sal_rank = 2

UNION
SELECT *
FROM(
SELECT *,
	DENSE_RANK() OVER(PARTITION BY emp_dept ORDER BY salary ASC) AS sal_rank
FROM
	employee_revised
) AS inn_ta
WHERE
inn_ta.sal_rank = 2;


-- find the second highest sala and second lowest salary within the department
SELECT *
FROM
(
SELECT *,
	nth_value(salary, 2) OVER(PARTITION BY emp_dept ORDER BY salary ASC
								 RANGE BETWEEN
										UNBOUNDED PRECEDING
										AND
										UNBOUNDED FOLLOWING) AS sal_rank
FROM
	employee_revised
) inn_tab
WHERE
inn_tab.salary = inn_tab.sal_rank

UNION


SELECT *
FROM
(
SELECT *,
	nth_value(salary, 2) OVER(PARTITION BY emp_dept ORDER BY salary DESC
								 RANGE BETWEEN
								UNBOUNDED PRECEDING
								AND
								UNBOUNDED FOLLOWING) AS sal_rank
FROM
	employee_revised
) inn_tab
WHERE
inn_tab.salary = inn_tab.sal_rank
ORDER BY emp_dept, sal_rank DESC


-- 9 pm tomorrow's class 17yh July 2025