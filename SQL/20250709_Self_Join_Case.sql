SELECT * FROM employees LIMIT 10;
---
-- I want all the employees who earn a salary > AVG salary of the organization to be classified as High Salary
-- and all the employees who earn a salary below the AVG salary of the organization to be classified as LOW SALARY

SELECT employee_name,
		employee_dept,
		salary,
		(SELECT AVG(salary) FROM employees) AS avg_sal,
		'High Salary' AS salary_class
FROM employees
WHERE
salary >=
(
SELECT AVG(salary)  FROM employees
)
UNION
SELECT  employee_name,
		employee_dept,
		salary,
		(SELECT AVG(salary) FROM employees) AS avg_sal,
		'Low Salary' AS salary_class
FROM employees
WHERE
salary <
(
SELECT AVG(salary) FROM employees
)
ORDER BY salary ;

SELECT employee_name,
		employee_dept,
		salary,
		(SELECT AVG(salary) FROM employees) AS avg_sal,
		CASE
			WHEN salary < (SELECT AVG(salary) FROM employees) THEN 'Low SALARY'
			WHEN salary = (SELECT CEIL(AVG(salary)) FROM employees) THEN 'Average Salary'
			ELSE 'High Salary'
		END AS salary_class
FROM
	employees
ORDER BY salary;

SELECT CEIL(10.0001)
SELECT FLOOR(10.99999)



SELECT employee_name,
		employee_dept,
		salary,
		(SELECT AVG(salary) FROM employees) AS avg_sal,
		
		CASE
			WHEN salary < (SELECT AVG(salary) FROM employees) THEN 'Low SALARY'
			WHEN salary = (SELECT CEIL(AVG(salary)) FROM employees) THEN 'Average Salary'
			ELSE 'High Salary'
		END AS salary_class,

		CASE 
			WHEN employee_dept LIKE '%Web%' THEN 'Web and Mobile Development'
			WHEN employee_dept LIKE '%Infra%' THEN 'Devops and Admin'
			WHEN employee_dept LIKE '%DB%' THEN 'Data Engineering and Database Development'
			WHEN employee_dept IS NULL THEN 'No Project Allocated'
			ELSE 'Reporting and Analytics'
		END AS department_description
FROM
	employees
ORDER BY salary;

-- if anyone salary is less than 80% of the average salary that person is low sal
-- if employee salary is between 80 to 135% of the average salary that person is avg sal
-- if employee salary is > 135% of avg sal then the employee is high sal


SELECT employee_name,
		employee_dept,
		salary,
		(SELECT AVG(salary) FROM employees) AS avg_sal,
		
		CASE
			WHEN salary < 0.8*(SELECT AVG(salary) FROM employees) THEN 'Low SALARY'
			WHEN salary > 1.35*(SELECT AVG(salary) FROM employees) THEN 'High Salary'
			ELSE 'Average Salary'
		END AS salary_class,

		CASE 
			WHEN employee_dept LIKE '%Web%' THEN 'Web and Mobile Development'
			WHEN employee_dept LIKE '%Infra%' THEN 'Devops and Admin'
			WHEN employee_dept LIKE '%DB%' THEN 'Data Engineering and Database Development'
			WHEN employee_dept IS NULL THEN 'No Project Allocated'
			ELSE 'Reporting and Analytics'
		END AS department_description
FROM
	employees
ORDER BY salary_class;



-- Solution Number 2
SELECT employee_name
		,employee_dept
		,salary
		,(SELECT AVG(salary) from employees) AS avg_salary
		,CASE
			WHEN salary < (SELECT 0.8*AVG(salary) FROM employees) THEN 'Low Salary'
			WHEN salary BETWEEN (SELECT 0.8*AVG(salary) FROM employees) 
						AND  (SELECT 1.35*AVG(salary) FROM employees) THEN 'Average Salary'
			ELSE 'High Salary'
		END AS salary_class
FROM
	employees
ORDER BY salary_class;

-- SELF JOIN
--  These join conditions are covered INNER JOIN, LEFT JOIN, RIGHT JOIN, OUTER JOIN

-- What is a Self Join?

DROP TABLE IF EXISTS employee_information_tab;
CREATE TABLE  employee_information_tab
(
employee_id INT PRIMARY KEY,
emp_name VARCHAR(100) NOT NULL,
dept_id VARCHAR(10),
manager_id INT,
salary INT)
;


INSERT INTO employee_information_tab VALUES (1, 'Hari Nath Nair', 'SD-Report', 15,  39594);
INSERT INTO employee_information_tab VALUES (2, 'Sandeepan Guna Nair', 'SD-DB', NULL,  35758);
INSERT INTO employee_information_tab VALUES (3, 'Murali Subodh Iyer', 'SD-Web', 15,  44208);
INSERT INTO employee_information_tab VALUES (4, 'Vaidhya Bhisth Shetty', 'SD-MOBILE', 12,  51087);
INSERT INTO employee_information_tab VALUES (5, 'Govind Guna Iyer', 'SD-DB', NULL,  34245);

INSERT INTO employee_information_tab VALUES (6, 'Lohith Nath Singh', 'SD-Web', 8,  47740);
INSERT INTO employee_information_tab VALUES (7, 'Vaidhya Kumar Pal', 'SD-Web', 8,  34346);
INSERT INTO employee_information_tab VALUES (8, 'Hari Guna Nair', 'SD-Web', 4,  45565);
INSERT INTO employee_information_tab VALUES (9, 'Om Guna Yadav', 'SD-Report', 4,  32309);
INSERT INTO employee_information_tab VALUES (10, 'Anubhav Nath Ahir', 'SD-Web', 8,  43256);
INSERT INTO employee_information_tab VALUES (11, 'Vaidhya Kumar Singh', 'SD-MOBILE', 12,  39690);
INSERT INTO employee_information_tab VALUES (12, 'Anubhav Subodh Gupta', 'SD-MOBILE', 12,  41611);

INSERT INTO employee_information_tab VALUES (13, 'Vaidhya Subodh Pal', 'SD-DB', 8,  38615);

INSERT INTO employee_information_tab VALUES (14, 'Govind Kumar Mudalirajan', 'SD-Report', NULL,  34181);

INSERT INTO employee_information_tab VALUES (15, 'Govind Guna Mukherjee', 'SD-Web', NULL,  49409);
INSERT INTO employee_information_tab VALUES (16, 'Kishor Nandh Nair', 'SD-Report', 4,  39531);
INSERT INTO employee_information_tab VALUES (17, 'Anubhav Bhisth Gupta', 'SD-MOBILE', 12,  30180);
INSERT INTO employee_information_tab VALUES (18, 'Vaidhya Nandh Singh', 'SD-Report', 8,  40466);
INSERT INTO employee_information_tab VALUES (19, 'Hari Kumar Kumaran', 'SD-Web', NULL,  32687);
INSERT INTO employee_information_tab VALUES (20, 'Hari Kumar Shetty', 'SD-Web', 15,  48051);
INSERT INTO employee_information_tab VALUES (21, 'Anubhav Nath Nair', 'SD-MOBILE', 15,  43516);

INSERT INTO employee_information_tab VALUES (22, 'Om Bhisth Mukherjee', 'SD-Report', 8,  46940);
INSERT INTO employee_information_tab VALUES (23, 'Om Nath Singh', 'SD-Web', NULL,  35956);
INSERT INTO employee_information_tab VALUES (24, 'Govind Bhisth Gupta', 'SD-Web', 4,  35355);
INSERT INTO employee_information_tab VALUES (25, 'Kishor Kumar Yadav', 'SD-DB', 12,  47456);
INSERT INTO employee_information_tab VALUES (26, 'Abhinav Gupt Pal', 'SD-MOBILE', 15,  35849);
INSERT INTO employee_information_tab VALUES (27, 'Krishna Nath Mudaliar', 'SD-DB', 8,  38412);
INSERT INTO employee_information_tab VALUES (28, 'Kishor Guna Singh', 'SD-DB', 8,  35731);
INSERT INTO employee_information_tab VALUES (29, 'Anubhav Guna Nair', 'SD-Web', 4,  36454);

INSERT INTO employee_information_tab VALUES (30, 'Murali Nath Singh', 'SD-DB', 12,  43509);

SELECT inner_tab.dept_id, MAX(inner_tab.salary) AS max_sal_dept
FROM
(
SELECT * FROM employee_information_tab
) AS inner_tab
GROUP BY
	inner_tab.dept_id
ORDER BY
	max_sal_dept;

-- self join

SELECT *
	FROM employee_information_tab AS e -- This is as a new table which is named e
	LEFT JOIN
			employee_information_tab AS m -- This is treated as a new table that is named m
	ON
			e.manager_id = m.employee_id;


-- fetch records where employee and manager are not from the same department


SELECT *
	FROM employee_information_tab AS e -- This is as a new table which is named e
	INNER JOIN
			employee_information_tab AS m -- This is treated as a new table that is named m
	ON
			e.manager_id = m.employee_id
	AND 
			e.dept_id != m.dept_id

SELECT *
	FROM employee_information_tab AS e -- This is as a new table which is named e
	INNER JOIN
			employee_information_tab AS m -- This is treated as a new table that is named m
	ON
			e.manager_id = m.employee_id
	AND 
			e.salary > m.salary;

SELECT inner_tab.employee_name,
		inner_tab.employee_dept,
		inner_tab.manager_name,
		inner_tab.manager_dept
FROM
(
SELECT e.emp_name AS employee_name,
		e.dept_id AS employee_dept,
		e.salary AS employee_salary,
		m.emp_name AS manager_name,
		m.dept_id AS manager_dept,
		m.salary AS manager_salary
	FROM employee_information_tab AS e -- This is as a new table which is named e
	LEFT JOIN
			employee_information_tab AS m -- This is treated as a new table that is named m
	ON
			e.manager_id = m.employee_id
			)
	AS inner_tab
	WHERE
		inner_tab.manager_name IS NOT NULL
	AND
		inner_tab.employee_dept <> inner_tab.manager_dept;



SELECT inner_tab.employee_name,
		inner_tab.employee_salary,
		inner_tab.manager_name,
		inner_tab.manager_salary
FROM
(
SELECT e.emp_name AS employee_name,
		e.dept_id AS employee_dept,
		e.salary AS employee_salary,
		m.emp_name AS manager_name,
		m.dept_id AS manager_dept,
		m.salary AS manager_salary
	FROM employee_information_tab AS e -- This is as a new table which is named e
	LEFT JOIN
			employee_information_tab AS m -- This is treated as a new table that is named m
	ON
			e.manager_id = m.employee_id
			)
	AS inner_tab
	WHERE
		inner_tab.manager_name IS NOT NULL
	AND
		inner_tab.employee_salary > inner_tab.manager_salary;
	
	

-- Homework - 1
--- Anyone who gets a salary > salary of manager is classified as over paid
--- Anyone who gets a salary <= salary of manager is right paid
--- Anyone who does not have a manager will be classified as Not Applicable?

-- Homework - 2 get the answer in a single query
-- What is the AVERAGE salary of people who earn more than their manager?
-- What is the Average salary of people who earn less than their manager?
