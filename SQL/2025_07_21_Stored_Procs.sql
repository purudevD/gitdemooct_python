SELECT * FROM product_revised LIMIT 3;
SELECT * FROM orders_revised LIMIT 3;

-- HOW WILL i get the number of quantity sold for each product???

SELECT product_id, SUM(quantity) AS total_quantity
FROM
orders_revised
GROUP BY product_id
ORDER BY product_id;

-- add a column to the product_revised table-
ALTER TABLE product_revised ADD column total_quantity_sold INT NULL;

SELECT * FROM product_revised;

-- UPDATE The value in column name total_quantity_sold
UPDATE product_revised
SET total_quantity_sold  = sub_q.total_quantity_sold
FROM
(
SELECT product_id, SUM(quantity) AS total_quantity_sold
FROM
	orders_revised
GROUP BY product_id
) AS sub_q
WHERE
product_revised.prod_id = sub_q.product_id;


SELECT * FROM product_revised;

-- CTE 
WITH product_sold_count
AS
(
SELECT product_id, SUM(quantity) AS total_quantity_sold
FROM
	orders_revised
GROUP BY product_id
)

UPDATE  product_revised
SET 
	total_quantity_sold = product_sold_count.total_quantity_sold
FROM
	product_sold_count
WHERE
	product_revised.prod_id = product_sold_count.product_id;

-- The above scenario we update the table from a subquery or a CTE
SELECT * FROM product_revised FETCH FIRST 5 ROWS ONLY;

-- ADD a column called unit left 
ALTER TABLE product_revised ADD COLUMN units_left INT NOT NULL DEFAULT 10;

SELECT * FROM orders_revised LIMIT 5;

-- STORED PROCEDURE
CREATE OR REPLACE PROCEDURE pr_create_order()
LANGUAGE plpgsql -- sql, unsafe languages -- c , python
AS $$
		DECLARE
			v_units_left INT;
		BEGIN

		-- Check if the units_left for product id 4 is greater than 0
		SELECT units_left
		INTO v_units_left
		FROM product_revised
		WHERE
		prod_id = 4;

		-- CHECK if the value of the variable of v_units_left is > 0
		IF v_units_left = 0 THEN 
			RAISE NOTICE 'No Units left, Order cannot be placed.';
		ELSIF v_units_left > 0 THEN 
				INSERT INTO orders_revised
				(customer_id, product_id, quantity, discount, purchase_date)
				VALUES
				(249, 4, 1, 10, CURRENT_DATE );

				-- Go to the product_revised
				-- increment the total_quantity_sold by 1
				-- decrement the units_left by 1
				UPDATE product_revised
				SET 	total_quantity_sold = total_quantity_sold + 1,
						units_left = units_left - 1
				WHERE
						prod_id = 4;

				RAISE NOTICE 'Order has been placed!';
			END IF;
			

		END;
	$$

-- invoke the sp, also known as calling the sp

CALL pr_create_order();

SELECT * FROM product_revised;

SELECT * FROM orders_revised
where purchase_date = CURRENT_DATE
ORDER BY purchase_date DESC LIMIT 1;

--
do $LEARNING_IF_STATE$
	DECLARE v_a  INTEGER := 300;
			v_b INTEGER := 100;
	BEGIN
			IF v_a > v_b THEN
				RAISE NOTICE 'A is greater than B';
			ELSIF v_a = v_b THEN
				RAISE NOTICE 'A is equal to B';
			ELSE 
				RAISE NOTICE 'B is greater than  A';
			END IF;
	END;
	$LEARNING_IF_STATE$


	SELECT CURRENT_DATE

-- STORED PROC WITH USER  INPUT



-- STORED PROCEDURE
CREATE OR REPLACE PROCEDURE pr_create_order(p_product_name VARCHAR(100),
											p_units_buy INT)
LANGUAGE plpgsql -- sql, unsafe languages -- c , python
AS $$
		DECLARE
			v_units_left INT;
			v_product_id INT;
		BEGIN

		-- Check if the units_left for product id 4 is greater than 0

		SELECT prod_id
		INTO v_product_id
		FROM
		product_revised
		WHERE
		product_name = p_product_name;

		IF v_product_id IS NOT NULL THEN

			SELECT units_left
			INTO v_units_left
			FROM product_revised
			WHERE
			prod_id = v_product_id;
		END IF;
		
		-- CHECK if the value of the variable of v_units_left is > 0
		IF (v_units_left IS NOT NULL)  AND v_units_left = 0 THEN 
			RAISE NOTICE 'No Units left, Order cannot be placed.';
		ELSIF (v_units_left IS NOT NULL) AND (v_units_left - p_units_buy) >= 0 THEN
				INSERT INTO orders_revised
				(customer_id, product_id, quantity, discount, purchase_date)
				VALUES
				(249, v_product_id ,  p_units_buy , 10, CURRENT_DATE );

				-- Go to the product_revised
				-- increment the total_quantity_sold by 1
				-- decrement the units_left by 1
				UPDATE product_revised
				SET 	total_quantity_sold = total_quantity_sold + p_units_buy,
						units_left = units_left - p_units_buy
				WHERE
						prod_id = v_product_id;

				RAISE NOTICE 'Order has been placed!';
			ELSE
				RAISE NOTICE 'Cannot place order';
			END IF;
			

		END;
	$$


SELECT * FROM product_revised WHERE product_name =  'BarBirc';

CALL pr_create_order('BarBirc', 8);

-- Tomorrow we look at USER DEFINED FUNCTION, VARIABLES IN DEPTH, CONSTRAINTS