-- 1.) finding films with a rental rate below the avg rate
-- scalar subquery - return one value
SELECT 
	film_id,
	title,
	rental_rate
FROM film
WHERE rental_rate < (
	SELECT AVG(rental_rate)
	FROM film
)
ORDER BY film_id;

-- 2.) Films in 'Action' category
-- Row Subquery - single column, multiple rows
SELECT 
	film_id,
	title
FROM film
WHERE film_id IN (
	SELECT film_id
	FROM film_category
	JOIN category USING (category_id)
	WHERE name = 'Action'
);

-- 3.) find out all customer who lived in postal code 52137
-- Table Subquery
SELECT 
	customer_id,
	first_name || ' ' || last_name AS name
FROM customer
WHERE customer_id IN (
	SELECT customer_id
	FROM customer
	JOIN address USING (address_id)
	WHERE postal_code = '52137'
);

-- 4.) find the film with higher lengths then avg for their respective ratings
-- Correlated Subquery
SELECT 
	film_id,
	title,
	length,
	rating
FROM film f
WHERE f.length > (
	SELECT AVG(length)
	FROM film
	WHERE rating = f.rating
);


-- 5.) find out all film having length greater than avg length of all films
SELECT 
	film_id,
	title,
	length,
	rating
FROM film f
WHERE f.length > (
	SELECT AVG(length)
	FROM film
);

-- 6.) Show payments that are greater than  customer's average payment. (Correlated Subquery)
EXPLAIN ANALYZE
SELECT 
	p.customer_id,
	p.payment_id,
	p.amount
FROM Payment p
WHERE amount > (
	SELECT AVG(amount)
	FROM payment p1
	WHERE p1.customer_id = p.customer_id
);

SELECT 
	customer_id,
	payment_id,
	amount
FROM (
	SELECT
	FROM 
	WHERE p1.customer_id = p.customer_id
);


-- ====================
-- EXISTS
-- ====================

-- Customers with any payment > 11
SELECT 
	first_name,
	last_name
FROM customer c
WHERE EXISTS (
	SELECT 
		1
	FROM payment p
	WHERE p.customer_id = c.customer_id
	AND amount > 11
);


-- ====================
-- NOT EXISTS
-- ====================

-- Customers with no payment > 11
SELECT 
	first_name,
	last_name
FROM customer c
WHERE NOT EXISTS (
	SELECT 
		1
	FROM payment p
	WHERE p.customer_id = c.customer_id
	AND amount > 11
);




-- EXISTS with dummy subquery (returns all rows if subquery returns any row)
SELECT 
	first_name,
	last_name
FROM customer
WHERE EXISTS (
	SELECT NULL
)
ORDER BY first_name, last_name;

-- Films never rented
SELECT 
	title
FROM film f
WHERE NOT EXISTS (
	SELECT 1
	FROM inventory i
	JOIN rental r USING(inventory_id)
	WHERE i.film_id = f.film_id
);

-- Show customers who have never made any payment.
SELECT 
	c.customer_id,
	c.first_name || ' ' || c,last_name AS name
FROM customer c
WHERE NOT EXISTS (
	SELECT 1 
	FROM payment p
	WHERE p.customer_id = c.customer_id
);

-- Show actors who have never acted in a film with rating 'R'.
SELECT 
	a.actor_id,
	a.first_name || ' ' || a.last_name AS name
FROM actor a
WHERE NOT EXISTS (
	SELECT 1 FROM film_actor fc
	JOIN film f USING (film_id)
	WHERE fc.actor_id = a.actor_id AND f.rating = 'R'
);



-- =====================
-- Subquery in FROM
-- =====================

-- Display the top 5 customers who paid the highest total amount.
SELECT first_name, last_name
FROM (
    SELECT first_name, last_name, customer_id, SUM(amount) AS total
    FROM customer
    INNER JOIN payment USING(customer_id)
    GROUP BY customer_id
) AS partquery
ORDER BY total DESC
LIMIT 5;
 
-- Finding Maximum Rentals Per Customer
SELECT MAX(rental_count)
FROM (
    SELECT customer_id, COUNT(*) AS rental_count
    FROM rental
    GROUP BY customer_id
) AS customer_rentals;

SELECT customer_id, COUNT(*) AS rental_count
FROM rental
GROUP BY customer_id
ORDER BY rental_count DESC
LIMIT 1;

-- Calculate Average Film Replacement Cost by Category
SELECT category_id, category_name, avg_replacement_cost
FROM (
    SELECT 
        fc.category_id,
        c.name AS category_name,
        AVG(f.replacement_cost) AS avg_replacement_cost
    FROM film f
    JOIN film_category fc USING (film_id)
    JOIN category c USING (category_id)
    GROUP BY fc.category_id, c.name
) AS category_avg
ORDER BY avg_replacement_cost DESC;



-- ==========================
-- Subquery in SELECT
-- ==========================

-- Display each customer along with their total payment amount (using subquery in SELECT instead of JOIN).
SELECT 
	c.customer_id, 
	c.first_name, 
	c.last_name,
	(
		SELECT SUM(p.amount)
		FROM payment p
		WHERE p.customer_id = c.customer_id
	) AS total_payment
FROM customer c;

-- Display each film along with the number of times it has been rented.
SELECT 
	f.film_id,
	f.title,
	(
		SELECT COUNT(*)
		FROM inventory i
		JOIN rental r USING (inventory_id)
		WHERE f.film_id = i.film_id
		GROUP by i.film_id
	) rental_count
FROM film f
ORDER BY rental_count DESC;