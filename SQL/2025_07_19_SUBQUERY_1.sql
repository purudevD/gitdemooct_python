SELECT * FROM employee_revised;
-- Find the name of person who earns the MAX salary in each department

-- How do I find the departments in the organization?
SELECT DISTINCT emp_dept FROM employee_revised;

-- How do I find the MAX salary in each department?
SELECT emp_dept, MAX(salary)
FROM
employee_revised
GROUP BY emp_dept;

-- How do I find the MIN salary in each department?
SELECT emp_dept, MIN(salary) AS min_salary
FROM
	employee_revised
GROUP BY
	emp_dept;

-- How do I get the Average salary in each department
SELECT emp_dept, AVG(salary) AS avg_salary
FROM
	employee_revised
GROUP BY
	emp_dept;

-- How do I get the Number of employee in each department
SELECT emp_dept, COUNT(*)  AS count_emp
FROM
employee_revised
GROUP BY
	emp_dept;

-- How do I get the name of the employee who earns the MAX salary ?
SELECT emp_dept, MAX(salary) AS max_salary
FROM
	employee_revised
GROUP BY
	emp_dept;

-- subquery using the above query

SELECT *
FROM
	employee_revised
INNER JOIN
(
SELECT emp_dept, MAX(salary) AS max_salary
FROM
	employee_revised
GROUP BY
	emp_dept
) AS inner_table
ON
	employee_revised.emp_dept = inner_table.emp_dept
AND
	employee_revised.salary = inner_table.max_salary;



-- subquery
SELECT * -- OUTER QUERY SELECT * FROM inner_tab;
FROM
(
SELECT emp_dept, MAX(salary) AS max_salary
FROM
	employee_revised
GROUP BY
	emp_dept
) AS inner_tab --> inner_tab is the result of a subquery;


-- get the name of the employees who earn the MIN salary ?


SELECT *
FROM
	employee_revised
INNER JOIN
(
SELECT emp_dept, MAX(salary) AS max_salary
FROM
	employee_revised
GROUP BY
	emp_dept
) AS inner_table
ON
	employee_revised.emp_dept = inner_table.emp_dept
AND
	employee_revised.salary = inner_table.max_salary;

-- employees who earn more than the average salary of their respective departments?
