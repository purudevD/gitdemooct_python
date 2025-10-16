USE sql_20250627;



SELECT employees.*
FROM
employees
INNER JOIN
(
SELECT employee_dept, MIN(salary) AS min_salary
FROM
employees
GROUP BY employee_dept
) 	AS inner_tab
ON
	employees.employee_dept = inner_tab.employee_dept
AND
	employees.salary = inner_tab.min_salary;

-- find all the employees who earn more than the AVERAGE salary

-- Step 1 >
SELECT *
FROM
employees

INNER JOIN
(
SELECT employee_dept, AVG(salary) AS avg_salary
FROM
employees
GROUP BY employee_dept
) AS inner_tab
ON
employees.employee_dept = inner_tab.employee_dept
AND
employees.salary > inner_tab.avg_salary
WHERE
	(employees.employee_name LIKE 'A%')
	AND
	(employees.employee_dept IN ('SD-WEB' , 'SD-DB'))
	;

-- In the AND conditions all the conditions must be True
-- Since the first condition is FALSE the second condition is not evaluated

SELECT * FROM employees
WHERE
employee_name LIKE 'Z%' --- False
AND
salary < 200000 ;--- False



SELECT *FROMemployeesINNER JOIN(SELECT employee_dept, AVG(salary) AS avg_salaryFROMemployeesGROUP BY employee_dept) AS inner_tabONemployees.employee_dept = inner_tab.employee_deptANDemployees.salary < inner_tab.avg_salary;-- Find the difference between the emp salary and the avg salary of their department
SELECT employees.employee_name,		employees.employee_dept,		employees.salary,		inner_tab.avg_salary,		ABS(employees.salary - inner_tab.avg_salary) AS sal_diffFROMemployeesINNER JOIN(SELECT employee_dept, AVG(salary) AS avg_salaryFROMemployeesGROUP BY employee_dept) AS inner_tabONemployees.employee_dept = inner_tab.employee_deptANDemployees.salary < inner_tab.avg_salary;-- Relational Databases RDBMS-- 
SELECT *
FROM
employees

INNER JOIN
(
SELECT employee_dept, AVG(salary) AS avg_salary
FROM
employees
GROUP BY employee_dept
) AS inner_tab
ON
employees.employee_dept = inner_tab.employee_dept
AND
employees.salary < inner_tab.avg_salary;


SELECT employee_dept, MAX(salary) AS max_sal
FROM
employees
GROUP BY employee_dept;

-- I want to see each emp record and also the MAX salary of his/her repective department
SELECT *
FROM employees AS e
INNER JOIN
(
SELECT employee_dept, MAX(salary) AS max_sal
FROM
employees
GROUP BY employee_dept
) AS inner_tab
ON
e.employee_dept = inner_tab.employee_dept
;-- Get me all the employee records and each record should also have the -- MAX salary in the organizationSELECT  TOP 1 * FROM employees;SELECT MAX(salary) FROM employees;SELECT * , (SELECT MAX(salary) FROM employees) AS max_salaryFROM employees;-- windows function-- Applying the MAX salary OVER the WINDOWSELECT MAX(salary) OVER () AS max_sal_comp, -- THE MAX salary will be calculated over the entire table			* FROM employees;-- Windows function-- Applying the MAX salary OVER the WINDOWSELECT MAX(salary) OVER () AS max_sal_comp, -- THE MAX salary will be calculated over the entire table	   AVG(salary) OVER () AS avg_sal_comp,	   MIN(salary) OVER () AS min_sal_comp,	   COUNT(*) OVER () AS total_emp_count_comp	   ,* FROM employees;-- I want to see the record of all the employees and-- the max salary in their respective departmentsSELECT MAX(salary) OVER(PARTITION BY employee_dept) AS max_sal_dept,employees.employee_dept,employees.employee_name,employees.salaryFROMemployeesSELECT MAX(salary) OVER (PARTITION BY employee_dept),
	employees.employee_dept
AS max_sal_dept
FROM
employees;SELECT * FROM employeesORDER BY employee_dept-- Windows Function and Also CTE Common Table Expression-- Common Interview Questions