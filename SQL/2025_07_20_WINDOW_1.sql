-- WILL Show the first 10 rows of data in the table.
-- This will allow us to see the sample data
SELECT  * FROM employee_revised LIMIT 10;

-
SELECT e.*
FROM
	employee_revised AS e
INNER JOIN
(
SELECT emp_dept, MAX(salary) AS max_sal
FROM
	employee_revised
GROUP BY
	emp_dept
) AS tab_1
ON
	e.emp_dept = tab_1.emp_dept
AND
	e.salary = tab_1.max_sal ;


-- can I get the max salary along with the rows of a table without using a subquery?
-- I want to see the MAX salary of the organization?
-- because OVER() This means MAX salary is calculated over the entire table
SELECT  *,
		MAX(salary) OVER() AS max_sal_comp
FROM employee_revised;


-- get the max salary by department
SELECT  *,
		MAX(salary) OVER(PARTITION BY emp_dept) AS max_sal_dept
FROM employee_revised;


-- get the AVG salary by department
SELECT  *,
		AVG(salary) OVER(PARTITION BY emp_dept) AS max_sal_dept
FROM employee_revised;

-- CLASSIFY PEOPLE who are below average as LOW PAY employee
-- and people who are above average as High Pay Employee?

-- how do we write a CTE?
WITH emp_info_cte
AS
(
SELECT  *,
		AVG(salary) OVER(PARTITION BY emp_dept) AS avg_sal_dept
FROM employee_revised
)
SELECT *,
			CASE 
				WHEN salary < avg_sal_dept THEN 'Low Pay'
				ELSE 'High Pay'
			END AS salary_class
			FROM emp_info_cte ;

-- can you get the name of the employee who earns the MAX salary  using windows function?

WITH cte_max_sal 
AS
(
SELECT  *, MAX(salary) Over(partition BY emp_dept) as max_sal
FROM employee_revised
)
SELECT *, 
CASE WHEN salary = max_sal THEN 'Highest Salary'
ELSE 'Not Highest Salary' END AS salary_class
FROM cte_max_sal;

-- TRY again

WITH cte_max_sal 
AS
(
SELECT  *, MAX(salary) Over(partition BY emp_dept) as max_sal
FROM employee_revised
)
-- treat the CTE like how you would treat a table
SELECT * FROM cte_max_sal
WHERE
	salary = max_sal;

WITH cte_min_sal 
AS
(
SELECT  *, MIN(salary) Over(partition BY emp_dept) as min_sal
FROM employee_revised
)

SELECT * FROM cte_min_sal
WHERE
salary = min_sal;
-- I have to get the names of the people who earn either the MAX salary or Min salary?


-- the first common table expression will give the MAX salary
WITH cte_max_sal 
AS
(
SELECT  *, MAX(salary) Over(partition BY emp_dept) as max_sal
FROM employee_revised
)
,
-- WE Do not write the WITH statement for subsequent CTE
-- WE Start by writing the name of  the CTE
cte_min_sal 
AS
(
SELECT  *, MIN(salary) Over(partition BY emp_dept) as min_sal
FROM employee_revised
)
-- THIS query will get me the names of the people who earns the MAX salary
SELECT * FROM cte_max_sal
WHERE
	salary = max_sal

UNION

-- THIS query will get me the names of the people who earns the Min SALARY
SELECT * FROM cte_min_sal
WHERE
salary = min_sal
ORDER BY emp_dept, salary

-- within a department, I want to rank employees based on the salary

-- To understand how rank() works we have to rank people within the organization based on the salary
-- person who gets the highest rank will be given a salary of 1 and person who gets the lowest salry will get the last rank


SELECT *,
			RANK() OVER( ORDER BY salary DESC) AS salary_rank_org
FROM
	employee_revised;

-- get the name of the person who gets the 10th highest salary in the organization?

-- windows function cannot be used in a WHERE clause
-- The error that you will get is window functions are not allowed in WHERE

SELECT *,
			RANK() OVER( ORDER BY salary DESC) AS salary_rank_org
FROM
	employee_revised
WHERE
	RANK() OVER( ORDER BY salary DESC) = 10 ;

-- since the windows function cannot be used in the WHERE clause
SELECT
*
FROM
(
SELECT *,
			RANK() OVER( ORDER BY salary DESC) AS salary_rank_org
FROM
	employee_revised
) AS inn_tab -- INN_TAB IS treated like a table, and the inn_tab has a column called salary_rank_org
WHERE
	salary_rank_org = 10;
-- the ALIAS cannot be used in the WHERE clause
-- ALIAS can be used in the ORDER BY clause
SELECT emp_name , emp_dept, salary AS emp_sal
FROM employee_revised
ORDER BY emp_sal

-- where will rank not work?
INSERT INTO employee_revised
(emp_name, emp_dept, doj, salary)
VALUES('Suganya', 'Reporting', '2025-07-20', 338498),
		('Harish', 'Mobile', '2025-07-20', 338498);

-- Because there are three employee at RANK 9 hence the next rank is RANK 12
-- So there is no rank 10
SELECT * FROM
(
SELECT *,
			RANK() OVER( ORDER BY salary DESC) AS salary_rank_org
FROM
	employee_revised
) AS inn_tab
WHERE
inn_tab.salary_rank_org = 10;

-- How do we solve the above issue?
SELECT * FROM
(
SELECT *,
			DENSE_RANK() OVER( ORDER BY salary DESC) AS salary_rank_org
FROM
	employee_revised
) AS inn_tab
WHERE
inn_tab.salary_rank_org = 10;

-- How do we find the rank within a department


SELECT * FROM
(
SELECT *,
			DENSE_RANK() OVER(PARTITION BY emp_dept
								ORDER BY salary DESC) AS salary_rank_org
FROM
	employee_revised
) AS inn_tab
WHERE
inn_tab.salary_rank_org = 10;

-- get the AVG salary among the employees who get the 10th highest rank in each
-- department
SELECT AVG(salary)  FROM
(
SELECT *,
			DENSE_RANK() OVER(PARTITION BY emp_dept
								ORDER BY salary DESC) AS salary_rank_org
FROM
	employee_revised
) AS inn_tab
WHERE
inn_tab.salary_rank_org = 10;

-- I want to calculate the salary difference between an employee and the next employee who join after him
SELECT * , salary - next_emp_salary AS salary_difference
FROM
(
SELECT *,
	LEAD(salary) OVER() AS next_emp_salary
	FROM employee_revised
ORDER BY doj
) AS inn_tab

-- FIND only those employee who earn more than the next employee to join the organization
SELECT * , salary - inn_tab.next_emp_salary AS salary_difference
FROM
(
SELECT *,
	LEAD(salary) OVER(ORDER BY doj) AS next_emp_salary
	FROM employee_revised
) AS inn_tab
WHERE
	salary - inn_tab.next_emp_salary > 0
ORDER BY doj;


SELECT *,
		LEAD(salary) OVER(ORDER BY doj) AS next_emp_sal
FROM
	employee_revised

-- In the above query we are able to see salary of an employee and next emp salary
-- The inn_tab has two columns
-- one column is called as salary and the other column is called as next_emp_sal
-- treat the inn_tab as a table and this table has two columns called salary and next_emp_sal
-- to find the difference in salary salary - next_emp_sal
-- for the person to get more sal than the next employee the difference (salary - next_emp_sal) > 0 
SELECT *, 'Higher than next employee' AS emp_class
FROM
(
SELECT *,
		LEAD(salary) OVER(ORDER BY doj) AS next_emp_sal
FROM
	employee_revised
) AS inn_tab
WHERE
inn_tab.salary  - inn_tab.next_emp_sal > 0 

-- get the name of the people who get a salary less than the next emp salary

SELECT *, 'Less than next emp' AS emp_class
FROM
(
SELECT *,
		LEAD(salary) OVER(ORDER BY doj) AS next_emp_sal
FROM
	employee_revised
) AS inn_tab
WHERE
inn_tab.salary  - inn_tab.next_emp_sal<  0 

-- classify each employee and higher than or lower than next emp

SELECT *, 'Higher than next employee' AS emp_class
FROM
(
SELECT *,
		LEAD(salary) OVER(ORDER BY doj) AS next_emp_sal
FROM
	employee_revised
) AS inn_tab
WHERE
inn_tab.salary  - inn_tab.next_emp_sal > 0 

UNION

SELECT *, 'Less than next emp' AS emp_class
FROM
(
SELECT *,
		LEAD(salary) OVER(ORDER BY doj) AS next_emp_sal
FROM
	employee_revised
) AS inn_tab
WHERE
inn_tab.salary  - inn_tab.next_emp_sal<  0 
ORDER BY doj
