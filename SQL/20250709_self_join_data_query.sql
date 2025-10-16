
--- SELF JOINS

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



SELECT  employee_id,
		emp_name,
		dept_id,
		manager_id
		FROM
employee_information_tab

-- self join is a join where I join the table with itself
SELECT *
FROM employee_information_tab AS employee
INNER JOIN -- fetch matching records
	employee_information_tab AS manager
ON
	employee.manager_id = manager.employee_id


-- Doing left join
--- get all the employees on the left hand side of the table
-- if that employee had a manager then show the manager on the right hand side 
-- of the table

SELECT employee.*,
		manager.emp_name AS [Manager Name],
		manager.dept_id [Manager Department],
		manager.salary [Manager Salary]
FROM employee_information_tab AS employee
LEFT OUTER JOIN -- BRING all the employees
-- and if the employee has a manager
-- then show the manager info on the right
	employee_information_tab AS manager
ON
	employee.manager_id = manager.employee_id;

-- Who are the employees who get a salary higher than a Manager
SELECT *
FROM
(
SELECT employee.*,
		manager.emp_name AS [Manager Name],
		manager.dept_id [Manager Department],
		manager.salary [Manager Salary]
FROM employee_information_tab AS employee
LEFT OUTER JOIN -- BRING all the employees
-- and if the employee has a manager
-- then show the manager info on the right
	employee_information_tab AS manager
ON
	employee.manager_id = manager.employee_id
) AS inn_tab
WHERE
	inn_tab.salary > inn_tab.[Manager Salary]
ORDER BY 
	inn_tab.salary DESC

-- find employees whose salary is
--  greater than the manager's salary
-- completely miss out on those people who do not have manager


SELECT *
FROM
	employee_information_tab AS employee
INNER JOIN
	employee_information_tab AS manager
ON
	employee.manager_id = manager.employee_id
AND
	employee.salary > manager.salary
ORDER BY 
	employee.salary DESC

-- SELF JOIN Joining the table with itself
SELECT *
FROM employee_information_tab AS blue
INNER JOIN
	employee_information_tab AS green
ON
	blue.manager_id = green.employee_id

-- Revising Joins one more Time

SELECT * FROM subjects

CREATE TABLE yealy_grades
(
	grade_id INT PRIMARY KEY IDENTITY(1,1)
	,student_name VARCHAR(40) NOT NULL
	,subject_id  INT NOT NULL
	,grades INT CHECK (grades >=0 AND grades <=100)
	);

INSERT INTO yealy_grades
VALUES
('Asutosh', 1, 99),
('Hyndavi', 14, 91),
('Asutosh', 2, 69),
('Hyndavi', 3, 89),
('Asutosh', 5, 49),
('Hyndavi', 8, 79),
('Hyndavi', 18, 91),
('Hyndavi', 20, 91);

SELECT * FROM yealy_grades

-- INNER JOIN
-- get matching records from both the tables
SELECT *
FROM 
subjects  INNER JOIN  yealy_grades
ON
subjects.subject_id = yealy_grades.subject_id


--LEFT JOIN

-- left join will fetch all the records from the subjects
-- and will fetch matching records from the yealy_grades

	SELECT * FROM
		subjects
	LEFT OUTER JOIN
		yealy_grades
	ON
		subjects.subject_id = yealy_grades.subject_id


-- what are the subjects where no student appeared for the exam
SELECT subjects.*
FROM
	subjects
LEFT OUTER JOIN
	yealy_grades
ON
	subjects.subject_id = yealy_grades.subject_id
WHERE
	yealy_grades.grade_id IS NULL

-- RIGHT OUTER JOIN
-- every thing selected from the right hand side table
-- and matching records from the left hand side table
SELECT subjects.subject_name
,yealy_grades.student_name
,yealy_grades.subject_id
, yealy_grades.grades
	FROM
		subjects RIGHT JOIN yealy_grades
	ON
		subjects.subject_id = yealy_grades.subject_id

-- all the sujects where the student appeared for exam
-- but the subjects are not part of the subjects table
SELECT subjects.subject_name
,yealy_grades.student_name
,yealy_grades.subject_id
, yealy_grades.grades
	FROM
		subjects RIGHT JOIN yealy_grades
	ON
		subjects.subject_id = yealy_grades.subject_id
	WHERE
	subjects.subject_id IS NULL

-- FULL OUTER JOIN
SELECT 
subjects.subject_id
,subjects.subject_name
,yealy_grades.student_name
,yealy_grades.subject_id
, yealy_grades.grades
	FROM
		subjects FULL OUTER JOIN yealy_grades
	ON
		subjects.subject_id = yealy_grades.subject_id

-- GET all the non matching records
-- From both sides tables
SELECT 
subjects.subject_id
,subjects.subject_name
,yealy_grades.student_name
,yealy_grades.subject_id
, yealy_grades.grades
	FROM
		subjects FULL OUTER JOIN yealy_grades
	ON
		subjects.subject_id = yealy_grades.subject_id
	
	-- GET records where the subject exists
	-- but students have not appeared for the exam
	WHERE
		yealy_grades.grade_id IS NULL
	OR	
		-- GET THE grades where subject does not exists
		subjects.subject_id IS NULL;



-- group by operations
SELECT TOP 10 * FROM employee_information_tab
-- get the average salary by department
SELECT dept_id, AVG(salary) AS avg_sal
FROM employee_information_tab
GROUP BY dept_id;

-- min salary in each department
SELECT dept_id, MIN(salary) AS min_sal
FROM
	employee_information_tab
GROUP BY
	dept_id;

--- find the employee in each department who gets the min salary
-- we are using the output of a query as a table
SELECT * FROM employee_information_tab AS e
INNER JOIN
(
SELECT dept_id, MIN(salary) AS min_sal
FROM
	employee_information_tab
GROUP BY
	dept_id
) AS inn_t
ON
	e.dept_id = inn_t.dept_id
AND
	e.salary = inn_t.min_sal

-- MAX salary by department
SELECT dept_id, MAX(salary) AS max_sal
FROM
	employee_information_tab
GROUP BY 
	dept_id

-- find the emps who get the max salary in each department
SELECT e.*
FROM
employee_information_tab AS e
INNER JOIN
(
SELECT dept_id, MAX(salary) AS max_sal
FROM
	employee_information_tab
GROUP BY 
	dept_id
) AS inn_t
ON
	e.dept_id = inn_t.dept_id
AND
	e.salary = inn_t.max_sal



--- CASE statement
SELECT * FROM employee_information_tab
ORDER BY salary

-- ANY Employee who salary is between 30000 and 40000 is Underpaid
-- any employee whose salary is between 40001 and 50000 is Average Paid
-- any employee whose salary is greater than 50000 is highly


SELECT *
,
	CASE
		WHEN Salary  BETWEEN 0 and 40000 THEN 'Low Salary'
		WHEN salary  BETWEEN 40000 AND 50000 THEN 'Avg Salary'
		ELSE  'High Salary'
	END -- this is where the CASE statement ends
FROM
employee_information_tab


-- when you have to give the case and alias name
SELECT *
,
	CASE
		WHEN Salary  BETWEEN 0 and 40000 THEN 'Low Salary'
		WHEN salary  BETWEEN 40000 AND 50000 THEN 'Avg Salary'
		ELSE  'High Salary'
	END AS salary_class
FROM
	employee_information_tab


-- INSERT PRIMARY KEY, NOT NULL DEFAULT, CHECK, UNIQUE
-- FOREIGN KEY
-- SELECT BETWEN, LIKE, >= <=
-- WHERE
-- GROUP BY 
-- HAVING
-- AS
-- JOIN, INNER, OUTER, FULL OUTER, LEFT JOIN, RIGHT
-- SUBQUERY, SCALAR, NON SCALAR, SUBQUERY AS A TABLE
-- WINDOWS, RANK, DENSE_RANK, REMOVE DUPLICATES, ROW_NUMBER
-- SELF JOIN
-- UNION , UNION ALL, 
-- CASE END
