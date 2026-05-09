-- ================================
-- LOGICAL/BOOLEAN QUERIES
-- ================================

-- 1.) Simple true/false evaluation: 1 = 1
SELECT 1 = 1 AS result;

-- 2.) Logical AND: TRUE AND FALSE
SELECT TRUE AND FALSE AS result;

-- 3.) Logical AND: FALSE AND FALSE
SELECT FALSE AND FALSE AS result;

-- 4.) Logical AND: TRUE AND NULL
SELECT TRUE AND NULL AS result;

-- 5.) Logical AND: FALSE AND NULL
SELECT FALSE AND NULL AS result;

-- 6.) Logical AND: NULL AND NULL
SELECT NULL AND NULL AS result;

-- 7.) Logical OR: TRUE OR FALSE
SELECT TRUE OR FALSE AS result;

-- 8.) Logical OR: FALSE OR FALSE
SELECT FALSE OR FALSE AS result;

-- 9.) Logical OR: TRUE OR NULL
SELECT TRUE OR NULL AS result;

-- 10.) Logical OR: FALSE OR NULL
SELECT FALSE OR NULL AS result;

-- 11.) Logical OR: NULL OR NULL
SELECT NULL OR NULL AS result;


-- ================================
-- ACTOR QUERIES
-- ================================

-- 12.) Select all actors
SELECT * 
FROM actor;

-- 13.) Select first_name and last_name from actor
SELECT first_name, last_name 
FROM actor;

-- 14.) Concatenate first and last name
SELECT first_name || ' ' || last_name 
FROM actor;

-- 15.) Concatenate first and last name with alias full_name
SELECT first_name || ' ' || last_name AS full_name 
FROM actor;

-- 16.) Concatenate and order actors by first_name and last_name ascending
SELECT first_name || ' ' || last_name AS full_name 
FROM actor 
ORDER BY first_name, last_name;

-- 17.) Concatenate and order actors by first_name descending, last_name ascending
SELECT first_name || ' ' || last_name AS full_name 
FROM actor 
ORDER BY first_name DESC, last_name ASC;

-- 18.) Get current timestamp
SELECT now();


-- ================================
-- RENTAL QUERIES
-- ================================

-- 19.) Select all rentals
SELECT * FROM rental;

-- 20.) Select distinct customer_id from rental
SELECT DISTINCT customer_id FROM rental;

-- 21.) Rentals between '2005-05-01' and '2005-06-01'
SELECT * FROM rental WHERE rental_date BETWEEN '2005-05-01' AND '2005-06-01';

-- 22.) Rentals where rental_date >= '2005-05-01' and ordered by customer_id
SELECT * FROM rental WHERE rental_date >= '2005-05-01' AND '2005-05-01' <= rental_date ORDER BY customer_id;

-- 23.) Rentals for specific customers
SELECT * FROM rental WHERE customer_id IN (184, 185, 190, 1, 2) ORDER BY customer_id;

-- 24.) Rentals for all customers NOT in specific list
SELECT * FROM rental WHERE customer_id NOT IN (184, 185, 190, 1, 2) ORDER BY customer_id;


-- ================================
-- CUSTOMER QUERIES
-- ================================

-- 25.) Select all customers
SELECT * FROM customer;

-- 26.) Select customers with first_name = 'Jamie'
SELECT * FROM customer WHERE first_name = 'Jamie';

-- 27.) Select customers with first_name = 'Adam' OR last_name = 'Rodriguez'
SELECT * FROM customer WHERE first_name = 'Adam' OR last_name = 'Rodriguez';

-- 28.) Select customers with first_name ending with 'an'
SELECT * FROM customer WHERE first_name LIKE '%an';

-- 29.) Select customers with first_name of exactly 3 letters starting with 'A'
SELECT * FROM customer WHERE first_name LIKE 'A__';

-- 30.) Select customers with first_name starting with 'A' and length between 3 and 7
SELECT * FROM customer WHERE first_name LIKE 'A%' AND LENGTH(first_name) BETWEEN 3 AND 7;

-- 31.) Find customers created between '2006-01-01' and '2006-06-30' and address_id > 20
SELECT * FROM customer WHERE address_id > 20 AND create_date BETWEEN '2006-01-01' AND '2006-06-30' ORDER BY create_date;

-- 32.) Find customers who belong to store 1 or store 2 and have an email address
SELECT * FROM customer WHERE store_id IN(1,2) AND email IS NOT NULL;

-- 33.) Find customers whose first name starts with 'M', length between 4 and 6, and are active
SELECT * FROM customer WHERE first_name LIKE 'M%' AND LENGTH(first_name) BETWEEN 4 AND 6 AND activebool;

-- 34.) Find customers who do NOT have an email address, belong to store 1, and are active
SELECT * FROM customer WHERE email IS NULL AND store_id = 1 AND activebool;

-- 35.) Find customers not in store 1, 2, or 3 and are active
SELECT * FROM customer WHERE store_id NOT IN (1,2,3) AND activebool;

-- 36.) Select a single customer using offset
SELECT * FROM customer ORDER BY create_date DESC, first_name DESC LIMIT 1 OFFSET 2;


-- ================================
-- FILM QUERIES
-- ================================

-- 37.) Select all films
SELECT * FROM film;

-- 38.) Find the first 5 films sorted by film_id
SELECT * FROM film ORDER BY film_id LIMIT 5;

-- 39.) Retrieve 4 films starting from the fourth one ordered by film_id
SELECT * FROM film ORDER BY film_id LIMIT 4 OFFSET 3;

-- 40.) Retrieve the top 10 most expensive films by rental_rate
SELECT * FROM film ORDER BY rental_rate DESC LIMIT 10;

-- 41.) Retrieve the top 10 most expensive films by rental_rate (alternative syntax)
SELECT * FROM film ORDER BY rental_rate DESC FETCH FIRST 10 ROWS ONLY;

-- 42.) Select the first film (lowest film_id) from the film table
SELECT film_id, title FROM film ORDER BY film_id FETCH FIRST ROW ONLY;

-- 43.) Show films with rental_rate between 0.99 and 2.99 along with language name
SELECT f.title, f.rental_rate, l.name AS language_name
FROM film f
JOIN language l ON f.language_id = l.language_id
WHERE f.rental_rate BETWEEN 0.99 AND 2.99;


-- ================================
-- CUSTOMER RENTAL RELATIONSHIP QUERIES
-- ================================

-- 44.) Show customers who never rented a movie
SELECT customer.first_name || ' ' || customer.last_name AS full_name, rental.rental_id
FROM customer
LEFT JOIN rental ON customer.customer_id = rental.customer_id
WHERE rental.customer_id IS NULL;

-- 45.) Select customer name of all customers who have rented some movie
SELECT DISTINCT c.first_name || ' ' || c.last_name AS full_name
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id;

-- 46.) Display rentals between '2005-05-01' and '2005-05-31' with customer name ordered by rental_date
SELECT r.rental_date,
       c.first_name || ' ' || c.last_name AS customer_name
FROM rental r
JOIN customer c ON r.customer_id = c.customer_id
WHERE r.rental_date BETWEEN '2005-05-01' AND '2005-05-31'
ORDER BY r.rental_date;
