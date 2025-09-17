USE sakila;

-- WHERE
SELECT actor_id, first_name, last_name 
FROM actor
WHERE actor_id <= 10;
-- ORDER BY last_name

-- NOVA COLUNA COM CÁLCULO
SELECT
	customer_id,
    amount,
    amount - (amount * 0.10) AS '10% descount'
FROM payment
WHERE customer_id = 1;

-- AND / OR
SELECT * FROM payment
-- WHERE staff_id = 1 AND amount = 0.99
WHERE staff_id = 1 OR amount = 0.99;

-- IN
SELECT * FROM address
WHERE district IN ('Texas', 'Alberta', 'California')
ORDER BY district ASC;

-- BETWEEN
SELECT * FROM payment
WHERE amount BETWEEN 1.99 AND 3.99;

-- LIKE
SELECT * FROM actor
WHERE first_name LIKE 'A%';

-- LIKE
SELECT * FROM actor
WHERE first_name LIKE '%C';

-- IS NULL
SELECT * FROM address
WHERE address2 IS NULL;

-- LIMIT
SELECT * FROM actor
LIMIT 99, 10;

-- LIMIT
SELECT * FROM actor
ORDER BY first_name ASC
LIMIT 5, 10;

-- REGEXP = REGULAR EXPRESSIONS
SELECT * FROM actor
WHERE first_name REGEXP '^a|^d';

-- REGEXP = REGULAR EXPRESSIONS
SELECT * FROM actor
WHERE first_name REGEXP '^[ger]a';

SELECT 
	cus.customer_id, cus.first_name, cus.last_name, 
    pay.rental_id, pay.amount
FROM customer AS cus
JOIN payment AS pay
ON cus.customer_id = pay.customer_id;

SELECT 
	cus.customer_id, cus.first_name, cus.last_name,
    adr.address,
    pay.rental_id, pay.amount
FROM customer AS cus
JOIN payment AS pay
	ON cus.customer_id = pay.customer_id
JOIN address AS adr
	ON cus.address_id = adr.address_id;
    
INSERT INTO language
VALUES (DEFAULT, 'Portuguese', DEFAULT);

INSERT INTO language
VALUES 
	(DEFAULT, 'Spanish', DEFAULT),
	(DEFAULT, 'Polish', DEFAULT);
    
INSERT INTO country
VALUES
	(DEFAULT, 'Brasil2', DEFAULT);
    
INSERT INTO city
VALUES
	(DEFAULT, 'São Paulo 2', last_insert_id(), DEFAULT);
    
CREATE TABLE payment_backup
SELECT * FROM payment;

UPDATE payment
SET
	amount = 15.99
WHERE payment_id = 1;

DELETE FROM language
WHERE language_id = 9;