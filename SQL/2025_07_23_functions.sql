CREATE OR REPLACE PROCEDURE pr_swap_emp_info(p_emp_1 INT,
											 p_emp_2 INT)
LANGUAGE plpgsql
AS $$
	DECLARE
			v_emp_1_id INT;
			v_emp_2_id INT;
			v_emp_1_sal INT;
			v_emp_2_sal INT;
			v_emp_1_dept VARCHAR(100);
			v_emp_2_dept VARCHAR(100);
			
	BEGIN
			-- Check if the sender or receiver are in the TABLE
			
			IF sender = receiver THEN
				RAISE NOTICE 'Sender and Receiver cannot be same';
			ELSE
			SELECT id  FROM  bank_accounts INTO v_sender_id WHERE
			id = sender;

			SELECT id FROM bank_accounts INTO v_rec_id WHERE id = receiver;

			IF (v_sender_id IS NULL) OR (v_rec_id IS NULL) THEN
					RAISE NOTICE 'Cannot go with the amount transer, sender/receiver incorrect';
			ELSE
					-- CHECK IF THE SENDER has sufficient balance balance >= amount_trans	
					SELECT balance
					FROM bank_accounts
					INTO v_sender_balance
					WHERE id = sender;

					IF (v_sender_balance IS NOT NULL) AND
						(v_sender_balance >= amount_trans) THEN
						-- This is the place where the amount should get transferred
						-- UPDATE THE balance of the received by adding the amount_trans
						UPDATE bank_accounts
						SET balance = balance + amount_trans
						WHERE
						id = receiver;

						UPDATE bank_accounts
						SET balance = balance - amount_trans
						WHERE
						id = sender;

						RAISE NOTICE 'Amount Transferred';

						
			-- UPDATE THE balance of the sender by substracting the amount_trans
					ELSE
						RAISE NOTICE 'Not sufficient Balance';
					END IF;
					
			END IF;
			-- CHECK IF THE SENDER has sufficient balance balance >= amount_trans
			-- UPDATE THE balance of the received by adding the amount_trans
			-- UPDATE THE balance of the sender by substracting the amount_trans
			END IF ;
	END;
$$


-- Answer -- Nikhil

CREATE OR REPLACE PROCEDURE pr_swap_dept_salary(
												id_1 INT,
												id_2 INT)
LANGUAGE plpgsql
AS $$
	DECLARE
			v_emp1_dept INT;
			v_emp2_dept INT;
			v_emp1_id INT;
			v_emp2_id INT;
			v_emp1_salary INT;
			v_emp2_salary INT;
	BEGIN
			-- Check if the sender or receiver are in the TABLE

			IF id_1 = id_2 THEN
				RAISE NOTICE 'Cannot swap the dept & salary';
			ELSE
			SELECT id  FROM  employee_information_tab INTO v_emp1_id WHERE
			id = id_1;

			SELECT id FROM employee_information_tab INTO v_emp2_id WHERE id = id_2;

			IF (id_1 IS NULL) OR (id_2 IS NULL) THEN
					RAISE NOTICE 'Cannot go with the swap';
			ELSE	UPDATE employee_information_tab
						SET v_emp1_salary = v_emp2_salary
						WHERE
						id = id_1;
						
						UPDATE bank_accounts
						SET v_emp2_salary = v_emp1_salary
						WHERE
						id = id_2;

						UPDATE employee_information_tab
						SET v_emp1_dept = v_emp2_id
						WHERE
						id = id_1;
						
						UPDATE bank_accounts
						SET v_emp2_dept = v_emp1_id
						WHERE
						id = id_2;

						RAISE NOTICE 'DEPT & SALARY swapped';

						
			-- UPDATE THE balance of the sender by substracting the amount_trans
					END IF;
					
			END IF;
			-- CHECK IF THE SENDER has sufficient balance balance >= amount_trans
			-- UPDATE THE balance of the received by adding the amount_trans
			-- UPDATE THE balance of the sender by substracting the amount_trans
			END;

				UPDATE employee_information_tab
						SET v_emp1_salary = v_emp2_salary
						WHERE
						id = id_1;
						
						UPDATE bank_accounts
						SET v_emp2_salary = v_emp1_salary
						WHE
						id = id_2;

						UPDATE employee_information_tab
						SET v_emp1_dept = v_emp2_id
						WHERE
						id = id_1;
						
						UPDATE bank_accounts
						SET v_emp2_dept = v_emp1_id
						WHERE
						id = id_2;

						RAISE NOTICE 'DEPT & SALARY swapped';

						
			-- UPDATE THE balance of the sender by substracting the amount_trans
					END IF;
					
			END IF;
			-- CHECK IF THE SENDER has sufficient balance balance >= amount_trans
			-- UPDATE THE balance of the received by adding the amount_trans
			-- UPDATE THE balance of the sender by substracting the amount_trans
			END;
$$

-- Answer - Bhavya

CREATE OR REPLACE PROCEDURE pr_swap_salary_dept(employee_1 INT,
												employee_2 INT)
LANGUAGE plpgsql
AS 
$$
	DECLARE
		v_emp1_id INT;
		v_emp2_id INT;
		v_emp1_dept VARCHAR(20);
		v_emp1_sal INT;
		v_emp2_dept VARCHAR(20);
		v_emp2_sal INT;
	BEGIN
		--check if employee1 and employee 2 are the same
		-- If the ids of both the emps is same then raise notice and do not proceed
		IF (employee_1 = employee_2) THEN
			RAISE NOTICE 'Cannot swap employee with same id';
		ELSE
			SELECT emp_id INTO v_emp1_id FROM employee_revised WHERE emp_id = employee_1;
			SELECT emp_id INTO v_emp2_id FROM employee_revised WHERE emp_id = employee_2;
			-- check both employee are present
			IF (v_emp1_id IS NULL) OR (v_emp2_id IS NULL) THEN
				RAISE NOTICE 'Incorrect input. One of the employee not found';
			ELSE
				-- save the employee department and salary for emp1 into two variable
				SELECT  emp_dept,
						salary INTO 
						v_emp1_dept,
						v_emp1_sal
				FROM employee_revised 
				WHERE emp_id = employee_1;

				-- save the employee department and salary for emp2 into two variable
				SELECT emp_dept,
						salary 
				INTO 
						v_emp2_dept,
						v_emp2_sal
				FROM 
						employee_revised 
				WHERE 
						emp_id = employee_2;

				UPDATE employee_revised
				SET 
					salary = v_emp2_sal,
					emp_dept = v_emp2_dept
				WHERE 
					emp_id = employee_1;

				UPDATE employee_revised
				SET 
				salary = v_emp1_sal, -- salary is now equal to the salary of emp1
				emp_dept = v_emp1_dept
				WHERE emp_id = employee_2;

				RAISE NOTICE 'Swap successful';
			END IF;
		END IF;
	END;
$$


SELECT * FROM employee_revised WHERE emp_id IN( 202, 203);

-- 202 159584 RE 203 56005  DEV
CALL pr_swap_salary_dept(202, 8575);



-- USER DEFINED FUNCTION

CREATE OR REPLACE FUNCTION fn_farenheit_celius(temp_f NUMERIC)
	RETURNS NUMERIC
	LANGUAGE plpgsql
	AS
	$$
		DECLARE
				v_temp_celcius NUMERIC;
		BEGIN
				-- ((f - 32) * (5/9))
				v_temp_celcius = ((temp_f - 32.000) * (5.00/ 9.00));
				RETURN ROUND(v_temp_celcius, 2);
		END;
	$$


	SELECT fn_farenheit_celius(100.84);

SELECT * FROM employee_revised LIMIT 1 ; -- INR and we want to convert this salary to Euro

SELECT *, salary / 101.43 AS sal_euro
FROM
employee_revised;

-- Can you create a function that takes the input in INR and converts the INR to euro?
-- and then use the function as part of the SELECT clause??

CREATE OR REPLACE FUNCTION fn_inr_euro(amount_inr NUMERIC)
	RETURNS NUMERIC
	LANGUAGE plpgsql
	AS
	$inr_euro_conversion$			
		BEGIN
				-- ((f - 32) * (5/9))
				RETURN ROUND(amount_inr / 101.45, 2);
		END;
	$inr_euro_conversion$

SELECT *,  fn_inr_euro(salary) AS sal_euro FROM employee_revised;

SELECT fn_inr_euro(47484) -- the output is lost as the output is displayed on your computer


do $$
	DECLARE 
			v_amt_euro NUMERIC;
	BEGIN
		SELECT fn_inr_euro(47484) INTO v_amt_euro;
		RAISE NOTICE 'The value of variable is %', v_amt_euro;
		RAISE NOTICE '%', CAST(v_amt_euro AS VARCHAR(20));
		
		-- The variable is further used in logic
		IF v_amt_euro > 2500 THEN
			RAISE NOTICE 'Salary is okay %', v_amt_euro;
		ELSE
			RAISE NOTICE 'Salary is not okay %', v_amt_euro;
		END IF;
	END;
$$


SELECT * FROM orders_revised; -- highest total sales between a date range

-- function to give to give me this Value?

SELECT * FROM product_revised;


-- JOIN THE Product and the orders table



CREATE OR REPLACE FUNCTION fn_highest_revenue_product(p_date_start DATE,
													  p_date_end DATE)
	RETURNS VARCHAR
	LANGUAGE plpgsql
	AS
	$highest_selling$
		DECLARE
			v_prod_name VARCHAR(100);
		BEGIN
			SELECT sub_q1.product_name INTO v_prod_name
				FROM
			(
			SELECT prod_id, 
					product_name, 
				((price * quantity) * ((100 - discount)/100.000)) AS sales_price,
				purchase_date
			FROM
			orders_revised
		LEFT OUTER JOIN
			product_revised
		ON
			orders_revised.product_id = product_revised.prod_id
		WHERE
		purchase_date BETWEEN p_date_start  AND p_date_end
	) AS sub_q1
	GROUP BY 
		prod_id, product_name
	ORDER BY 
		SUM(sales_price) DESC
	FETCH FIRST 1 ROWS ONLY;

		RETURN v_prod_name;
		END;
	$highest_selling$

SELECT fn_highest_revenue_product('2022-01-01', '2023-12-31');

-- 9 PM  1 hour,


SELECT sales_date,  quantity * price_per_unit AS total_sales
FROM sales_info ORDER BY sales_date, sales_id;
-- 313, 2393, 4093

--- get the date where the sale was highest compared to the previous date?
