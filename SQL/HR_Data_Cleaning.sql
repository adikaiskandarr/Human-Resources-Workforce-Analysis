-- HR DATA CLEANING

CREATE DATABASE projects;

USE projects;

SELECT *
FROM hr;

-- we want to rename column
ALTER TABLE hr
CHANGE COLUMN ï»¿id emp_id VARCHAR(15) NULL;

-- we want to check the data type for each column
DESCRIBE hr;

SELECT birthdate
FROM hr;

-- we can see that data type for birthdate column is in text, so we have to convert it to date data type
-- we also want to change the date format to %Y-%m-%d
-- so we do str_to_date in date_format, means we change the data type first, n then we change the format to %Y-%m-%d

-- UPDATE table
-- use case statements, SET the column name = CASE

SET sql_safe_updates = 0;  -- to allow sql to update

UPDATE hr
SET birthdate = CASE
	WHEN birthdate LIKE '%/%' THEN date_format(str_to_date(birthdate, '%m/%d/%Y'), '%Y-%m-%d')
    WHEN birthdate LIKE '%-%' THEN date_format(str_to_date(birthdate, '%m-%d-%Y'), '%Y-%m-%d')
    ELSE NULL
END;

SELECT birthdate
FROM hr;

-- change column birthday to date data type
ALTER TABLE hr
MODIFY COLUMN birthdate DATE;

-- we want to check the data type for each column agian
DESCRIBE hr;

SELECT hire_date
FROM hr;

-- now, we do for hire_date column
UPDATE hr
SET hire_date = CASE
	WHEN hire_date LIKE '%/%' THEN date_format(str_to_date(hire_date, '%m/%d/%Y'), '%Y-%m-%d')
    WHEN hire_date LIKE '%-%' THEN date_format(str_to_date(hire_date, '%m-%d-%Y'), '%Y-%m-%d')
    ELSE NULL
END;

ALTER TABLE hr
MODIFY COLUMN hire_date DATE;

SELECT hire_date
FROM hr;

-- we want to check the data type for each column agian
DESCRIBE hr;

SELECT termdate
FROM hr;

-- now, we do for termdate column
UPDATE hr
SET termdate = date(str_to_date(termdate, '%Y-%m-%d %H:%i:%s UTC'))
WHERE termdate IS NOT NULL AND termdate != '';

-- we want to change all the blank to null
UPDATE hr
SET termdate = NULL 
WHERE TRIM(termdate) = '';

SELECT termdate
FROM hr
WHERE TRIM(termdate)= '';

ALTER TABLE hr
MODIFY COLUMN termdate DATE;

-- now, we want to add age column
ALTER TABLE hr
ADD COLUMN age INT;

SELECT *
FROM hr;

-- we want calculate the age by using timestampdiff, which is current date minus birthdate
-- for current date, we use CURDATE()

UPDATE hr
SET age = timestampdiff(YEAR, birthdate, CURDATE());

SELECT birthdate, age
FROM hr;

-- we want ro check the minimum and maximum age
SELECT
	min(age) AS youngest,
    max(age) AS oldest
FROM hr;

-- we want to know how many employee are <18 age (make sense for youngest), so we can exclude them during analysis
SELECT count(age)
FROM hr
WHERE age < 18;
