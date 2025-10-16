SELECT * FROM employee_revised;

-- AVG salary of the employees and then employees who got less than 80% of the average sal were classified as low paid
-- 80% to 150% of the average salary - medium salary employee
-- 150% or above the average salary was classifed as high paid?


-- ASK SQL to put employees into categories based on SALARY ( buckets or BINS)

SELECT *,
		NTILE(3) OVER (ORDER BY salary DESC) AS class_val
FROM
	employee_revised;

-- sql will try to put equal nuber of employee in each bin
-- 300 , 100 employee in each bin
-- 301, bin number 1 will always have 1 employee more
SELECT class_val, COUNT(*) AS emp_count
FROM
(

SELECT *,
		NTILE(3) OVER (ORDER BY salary DESC) AS class_val
FROM
	employee_revised
	) AS inn_tab
GROUP BY  class_val;


SELECT *,
			CASE
					WHEN  class_val = 1 THEN 'Low Paid'
					WHEN  class_val = 2 THEN 'Average Paid'
					ELSE 'High Paid'
			END AS salary_classification,

			AVG(salary) OVER(PARTITION BY class_val) AS avg_sal_class
FROM
(

SELECT *,
		NTILE(3) OVER (ORDER BY salary DESC) AS class_val
FROM
	employee_revised
	) AS inn_tab

SELECT emp_dept, class_val, COUNT(*) AS number_of_emps
FROM
(
SELECT *,
		NTILE(3) OVER (PARTITION BY emp_dept ORDER BY salary DESC) AS class_val
FROM
	employee_revised
) AS inn_tab
GROUP BY 
		emp_dept, class_val 
ORDER BY emp_dept, class_val;


-- find the top 10% of the employees in an organization based on the salary
SELECT *
FROM
(
SELECT *,
		CUME_DIST() OVER(ORDER BY salary DESC) * 100 AS cum_dist
FROM
	employee_revised
	) AS inner_tab
WHERE
	inner_tab.cum_dist <= 10 ;


-- between  top 20 and 30% based on salary
SELECT  emp_name, emp_dept,
		salary,
		ROUND(CAST(cum_dist AS NUMERIC), 3) AS cum_dist_num
FROM
(
SELECT *,
		
				CUME_DIST() OVER(ORDER BY salary DESC)  * 100 AS cum_dist
FROM
	employee_revised
	) AS inner_tab
WHERE
	inner_tab.cum_dist BETWEEN 40 AND 70 ;


SELECT *,
		
				CUME_DIST() OVER( PARTITION BY emp_dept
								 ORDER BY salary DESC)  * 100 AS cum_dist
FROM
	employee_revised


-- percent rank

select count(*) from employee_revised

-- (row number - 1) /(total number of rows -1)

SELECT *,
		(ROW_NUM_VAL -1.0)/ (count_val - 1.0)  * 100.000  AS calculate_per_rank
FROM
(SELECT *,
			PERCENT_RANK() OVER (ORDER BY salary DESC ) AS per_rank,
			ROW_NUMBER() OVER( ORDER BY salary DESC) AS row_num_val,
			COUNT(*) OVER () AS count_val
			
FROM
	employee_revised)
AS
inner_tab




SELECT COUNT(*) FROM customer_revised;
SELECT COUNT(*) FROM product_revised;
SELECT COUNT(*) FROM orders_revised;


-- views
SELECT * FROM  customer_revised limit  5;

SELECT * FROM product_revised LIMIT 5 ;

SELECT * FROM orders_revised LIMIT 5;

-- SUMMARY Report 
-- i want to see the customer , product, total 
CREATE OR REPLACE VIEW sales_report
AS
SELECT 
	cust_name,
		email,
		address,
		product_name,
		brand_name,
		purchase_date,
		price * quantity * (( 100.0000 - discount)/100) AS sales_price
		
FROM
customer_revised
INNER JOIN
orders_revised
ON
customer_revised.customer_id = orders_revised.customer_id
INNER JOIN
product_revised
ON
product_revised.prod_id = orders_revised.product_id;



SELECT * FROM sales_report
WHERE
	address LIKE 'A%'
ORDER BY sales_price;

-- View do not store any data
-- View stores the underlying query structure
-- we cannot change the column names of the view
-- cannot change name of view column "address" to "customer_address"
-- cannot change the data type of a column of an existing view
-- ERROR:  cannot change data type of view column "sales_price" from numeric to character varying(30) 

CREATE OR REPLACE VIEW sales_report
AS
SELECT 
	cust_name,
		email,
		address AS address,
		product_name,
		brand_name,
		purchase_date,
		CAST(price * quantity * (( 100.0000 - discount)/100) AS VARCHAR(30)) AS sales_price
		
FROM
customer_revised
INNER JOIN
orders_revised
ON
customer_revised.customer_id = orders_revised.customer_id
INNER JOIN
product_revised
ON
product_revised.prod_id = orders_revised.product_id;


-- cannot change name of view column "sales_price" to "listed_price_mrp"
CREATE OR REPLACE VIEW sales_report
AS
SELECT 
	cust_name,
		email,
		address AS address,
		product_name,
		brand_name,
		purchase_date,
		price * quantity AS listed_price_mrp, -- adding a new column to the view
		price * quantity * (( 100.0000 - discount)/100) AS sales_price
		
FROM
customer_revised
INNER JOIN
orders_revised
ON
customer_revised.customer_id = orders_revised.customer_id
INNER JOIN
product_revised
ON
product_revised.prod_id = orders_revised.product_id;



-- add a new column at the end of all existing column
CREATE OR REPLACE VIEW sales_report
AS
SELECT 
	cust_name,
		email,
		address AS address,
		product_name,
		brand_name,
		purchase_date,
		
		price * quantity * (( 100.0000 - discount)/100) AS sales_price,
		price * quantity AS listed_price_mrp-- adding a new column to the view
		
FROM
customer_revised
INNER JOIN
orders_revised
ON
customer_revised.customer_id = orders_revised.customer_id
INNER JOIN
product_revised
ON
product_revised.prod_id = orders_revised.product_id;


SELECT * FROM sales_report;

CREATE OR REPLACE VIEW vw_dummy_em
AS
SELECT * FROM dummy_temp_em;

-- Query the newly created view
SELECT * FROM vw_dummy_em;


CREATE OR REPLACE VIEW vw_dummy_em
AS
SELECT emp_name, emp_dept, salary FROM dummy_temp_em;


-- I cannot change the datatype of an underlying column of a view that is created
CREATE OR REPLACE VIEW vw_dummy_em
AS
SELECT emp_name, emp_dept, salary * 0.08 AS salary FROM dummy_temp_em;



ALTER TABLE dummy_temp_em ADD designation VARCHAR(30) NOT NULL DEFAULT 'Software Developer';

SELECT * FROM vw_dummy_em;-- columns that were associated with the views were
							-- emp_name, emp_dept and salary

-- recreate the view so that the view can reflect the new column
CREATE OR REPLACE VIEW vw_dummy_em
AS
SELECT *  FROM dummy_temp_em;

SELECT * FROM vw_dummy_em;

ALTER TABLE dummy_temp_em ADD COLUMN office_loc VARCHAR(30) NOT NULL DEFAULT 'Chandigarh';


SELECT * FROM vw_dummy_em;

-- alter the column name in a view
ALTER VIEW vw_dummy_em RENAME COLUMN designation TO emp_title;

-- the underlying table column do not change
SELECT * FROM dummy_temp_em ;

-- the column name of the view has changed

SELECT * FROM vw_dummy_em;
SELECT * FROM vw_dummy_em;

-- rename the view
ALTER VIEW vw_dummy_em RENAME TO vw_employee_info_summary;

SELECT * FROM vw_employee_info_summary

-- DROP A VIEW
-- annot drop table dummy_temp_em because other objects depend on it
-- view vw_employee_info_summary depends on table dummy_temp_em 
DROP TABLE dummy_temp_em;

DROP VIEW IF EXISTS vw_employee_info_summary;

-- update or insert data into the table using the view
-- THIS view vw_dummy_em --> is created using how many tables? 1 table
UPDATE vw_dummy_em
SET emp_title = 'Senior Software Developer',
	salary  = salary * 1.2
WHERE
emp_name = 'Amit'
AND
emp_dept  = 'IT';


SELECT * FROM dummy_temp_em;

-- the sales_report view was created using multiple tables

SELECT * FROM sales_report FETCH FIRST 5 ROWS ONLY;

-- Views that do not select from a single table or view are not automatically updatable. 
-- postgres will not allow me to update underlying data using the view
UPDATE sales_report SET brand_name = 'Tata Motors';


SELECT * FROM vw_dummy_em

CREATE OR REPLACE VIEW vw_dummy_em
AS
SELECT
		DISTINCT emp_name,
					emp_dept,
					salary,
					designation AS emp_title,
					office_loc
		FROM
			dummy_temp_em;


SELECT * FROM vw_dummy_em;

-- Views containing DISTINCT are not automatically updatable
UPDATE vw_dummy_em
SET emp_title = 'Senior Data Engineer'
WHERE
emp_dept =  'IT';



CREATE OR REPLACE VIEW vw_emp_dept_avg_sal
AS
SELECT
		
					emp_dept,
					ROUND(AVG(salary), 2) AS avg_sal
					
		FROM
			dummy_temp_em
		GROUP BY emp_dept;

SELECT * FROM vw_emp_dept_avg_sal

-- View created by using a GROUP BY clause in the underlying table
-- the data of the underlying table cannot be updated using the view

UPDATE vw_emp_dept_avg_sal
SET emp_dept = 'Non Tech'
WHERE
emp_dept = 'NonIT';

-- CAN views improve the performance of the query?
-- MATERIALIZED VIEWS - That can improve the performance of a query