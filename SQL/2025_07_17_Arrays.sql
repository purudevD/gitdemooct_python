-- task -- Completing a project, ['backend logic in sql', 'processing logic in python', 'test my application',
-- documentation for the app that I am developing, deploy my application]

-- Table Design, 1st Normal form.

CREATE TABLE things_to_do
(
	task_id SERIAL NOT NULL PRIMARY KEY,
	task VARCHAR(100) NOT NULL,
	requirements VARCHAR(200) NOT NULL
);


INSERT INTO things_to_do
(task, requirements) VALUES('Data Engg Project','backend logic in SQL, 
					processing logic in Python, test, documentation, deploy CI/CD');


INSERT INTO things_to_do
(task, requirements) VALUES('Be fit','Eat healthy|Sleep well|Exercise');


SELECT * FROM things_to_do;


INSERT INTO things_to_do_arr
(task, requirements) VALUES('WEB DEV Project',
						ARRAY['backend logic in SQL', 
								'processing logic in Python',
								'interface logic in JS',
								'automation test Selenium',
								'test',
								'documentation',
								'deploy CI/CD']);

-- ARRAY

CREATE TABLE things_to_do_arr
(
	task_id SERIAL NOT NULL PRIMARY KEY,
	task VARCHAR(100) NOT NULL,
	requirements VARCHAR(200) ARRAY NOT NULL
);




INSERT INTO things_to_do_arr
(task, requirements) VALUES('Data Engg Project',
						ARRAY['backend logic in SQL', 
						'processing logic in Python',
						'test',
						'documentation',
						'deploy CI/CD']);

SELECT *  FROM things_to_do_arr;


INSERT INTO things_to_do_arr
(task, requirements) VALUES('Be fit',ARRAY['Eat healthy','Sleep well',
				'Exercise']);

-- Number of subtasks
SELECT *,
		ARRAY_LENGTH(requirements, 1) AS number_of_subtask -- column requirements is a 1 d array
FROM things_to_do_arr
ORDER BY number_of_subtask;



SELECT *, requirements[1] AS most_imp_subtask, requirements[2] AS second_imp_subtask
FROM
	things_to_do_arr



SELECT requirements,
			requirements[1:2] AS slice_req
FROM
	things_to_do_arr;

SELECT requirements,
			requirements[2:] AS slice_req -- get all the subtask from position 2 all the way upto the end
FROM
	things_to_do_arr;

SELECT requirements,
			requirements[:2] AS slice_req -- get all the subtask from POSITION 1 to position number 2
FROM
	things_to_do_arr;



SELECT requirements,
			requirements[4:] AS slice_req -- get all the subtask from POSITION 1 to position number 2
FROM
	things_to_do_arr;


-- query an array

-- any one of the requirements should be of type test
SELECT *
FROM
things_to_do_arr
WHERE 'test' = ANY(requirements)
	

INSERT INTO things_to_do_arr
(task, requirements) VALUES('Weekend Plan',
						ARRAY['Sleep all the time']);


UPDATE things_to_do_arr
SET requirements = ARRAY['Eat healthy','Sleep well',
				'Exercise', 'Sleep all the time']
WHERE
task = 'Be fit';



SELECT * FROM things_to_do_arr;


SELECT *
FROM
things_to_do_arr
WHERE 'Sleep all the time' = ANY(requirements)



SELECT *
FROM
things_to_do_arr
WHERE 'Sleep all the time' = ALL(requirements)


-- Find all the task that have the word sleep as a subtask
-- THIS CODE will not work
SELECT *
FROM
things_to_do_arr
WHERE '%Sleep%' LIKE ANY(requirements)


-- unnest cannot be part of the WHERE clause
SELECT *, 
	UNNEST(requirements) AS requirement_un
FROM 
			things_to_do_arr
WHERE
	UNNEST(requirements) LIKE '%Sleep%';

WITH requirement_explode
AS
(
SELECT *, 
	UNNEST(requirements) AS requirement_un
FROM 
			things_to_do_arr

)

SELECT DISTINCT 
			task_id, task, requirements
FROM requirement_explode
WHERE
		requirement_un LIKE '%Python%';



-- you have to wrote the UNNEST logic after the table name
SELECT *
FROM
	things_to_do_arr,
	UNNEST(requirements) AS re_un


-- then you can use the alias for UNNEST as a column in the WHERE clause
SELECT *
FROM
	things_to_do_arr,
	UNNEST(requirements) AS re_un
WHERE
	re_un LIKE '%Python%';

--


UPDATE things_to_do_arr
SET requirements[1] = 'API Development'
WHERE
task = 'WEB DEV Project';

SELECT * FROM things_to_do_arr

-- Add an element to the array
SELECT ARRAY_APPEND(ARRAY['SUBQUERY'], 'Joins')

SELECT ARRAY_APPEND(ARRAY['Soumanti', 'Aryan'], 'Nida')

UPDATE things_to_do_arr
SET requirements = ARRAY_APPEND(requirements, 'Meeting friends')
WHERE
task = 'Weekend Plan';


-- Remove an element
UPDATE things_to_do_arr
SET requirements = ARRAY_REMOVE(requirements, 'Sleep all the time')
WHERE
task = 'Be fit';

SELECT * FROM things_to_do_arr

-- Remove an element
UPDATE things_to_do_arr
SET requirements = ARRAY_REMOVE(requirements, 'test')


-- SUBQUERY -- CORRELATED subquery, windows , n-tile, dist,
-- views - 1-2 
-- stored procs
-- user defined functions
-- table design - 1st, 2nd , 3rd normal form
-- indexes