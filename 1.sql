-- SINGLE LINE COMMENT
/*
MULTI LINE COMMENT
*/
-- USED TO SELECT THE DATABASE
use mydatabase;

show tables;

SELECT 
    *
FROM
    customers;

SELECT 
    ID
FROM
    CUSTOMERS;

SELECT 
    *
FROM
    orders;

SELECT 
    first_name, country, score
FROM
    customers;

SELECT 
    *
FROM
    customers
WHERE
    first_name = 'maria';
SELECT 
    *
FROM
    customers
WHERE
    country = 'germany';
SELECT 
    first_name, country
FROM
    customers
WHERE
    country = 'germany';

SELECT 
    *
FROM
    customers
ORDER BY score DESC;
SELECT 
    *
FROM
    customers
ORDER BY score ASC;
SELECT 
    *
FROM
    customers
ORDER BY country , score DESC;
SELECT 
    first_name, country, score
FROM
    customers
WHERE
    score <> 0
ORDER BY score DESC;

SELECT 
    COUNT(*) AS no_of_customers
FROM
    customers;
SELECT DISTINCT
    country
FROM
    customers;
SELECT 
    SUM(score) AS total
FROM
    customers;

SELECT 
    AVG(score) AS avg_scores
FROM
    customers;
SELECT 
    MIN(score) AS min_scores
FROM
    customers;
SELECT 
    MAX(score) AS max_scores
FROM
    customers;

SELECT 
    country, SUM(score)
FROM
    customers
GROUP BY country;
SELECT 
    country, SUM(score)
FROM
    customers
GROUP BY country
HAVING SUM(score) > 800;
SELECT 
    country, AVG(score)
FROM
    customers
GROUP BY country
HAVING AVG(score) > 430;

SELECT 
    country, AVG(score)
FROM
    customers
WHERE
    score != 0
GROUP BY country
HAVING AVG(score) > 430;

SELECT 
    country, SUM(score)
FROM
    customers
WHERE
    score != 0
GROUP BY country
HAVING SUM(score) > 400;


SELECT 
    *
FROM
    customers
LIMIT 3;
SELECT 
    *
FROM
    customers
ORDER BY score DESC
LIMIT 3;

SELECT 
    *
FROM
    customers
ORDER BY score
LIMIT 2;


SELECT 
    country, AVG(score) as avg_score
FROM
    customers
WHERE
    score <> 0
GROUP BY country
HAVING AVG(score) > 430
ORDER BY AVG(score) desc
limit 2;

 
