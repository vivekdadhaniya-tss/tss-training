-- 1.) total number of customers
SELECT COUNT(customer_id) AS total_customers
FROM customer;

-- 2.) average payment amount made by customers
SELECT AVG(amount) AS average_payment
FROM payment;

-- 3.) total amount collected from all payments
SELECT SUM(amount) AS total_revenue
FROM payment;

-- 4.) smallest payment amount recorded
SELECT MIN(amount) AS minimum_payment
FROM payment;

-- 5.) highest payment amount recorded
SELECT MAX(amount) AS maximum_payment
FROM payment;

-- 6.) Select total payments made by each customer (customer_id only)
SELECT customer_id, SUM(amount) AS total_payment 
FROM payment
GROUP BY customer_id;

-- 7.) Select total payments made by each customer along with their full name
SELECT 
	c.customer_id, 
	c.first_name || ' ' || c.last_name AS name, 
	SUM(p.amount) AS total_payment 
FROM payment p
	JOIN customer c USING (customer_id)
GROUP BY c.customer_id;

-- 8.) Show category name and total number of films in each category, ordered by total descending
SELECT 
	c.name, 
	COUNT(f.*) AS total_films
FROM film f
	JOIN film_category fc USING (film_id)
	JOIN category c USING (category_id)
GROUP BY c.name
ORDER BY total_films DESC;

-- 9.) Count films per category that were never rented
SELECT 
    c.name, 
    COUNT(DISTINCT f.film_id) AS total_films
FROM category c
	JOIN film_category fc USING (category_id)
	JOIN film f USING (film_id)
	LEFT JOIN inventory i USING (film_id)
	LEFT JOIN rental r USING (inventory_id)
WHERE r.rental_id IS NULL
GROUP BY c.name
ORDER BY total_films DESC;

-- 10.) Select category names and count of films that were never rented, only showing categories with more than 10 such films
SELECT 
    c.name, 
    COUNT(DISTINCT f.film_id) AS total_films
FROM category c
	JOIN film_category fc USING (category_id)
	JOIN film f USING (film_id)
	LEFT JOIN inventory i USING (film_id)
	LEFT JOIN rental r USING (inventory_id)
WHERE r.rental_id IS NULL
GROUP BY c.name 
HAVING COUNT(DISTINCT f.film_id) > 10
ORDER BY total_films DESC;

-- 11.) Show films that have been rented, along with total times rented
SELECT 
    f.film_id,
    f.title,
    COUNT(r.rental_id) AS total_rented
FROM film f
	JOIN inventory i USING (film_id)
	JOIN rental r USING (inventory_id)
GROUP BY f.film_id
ORDER BY total_rented DESC;

-- 12.) Show films that have been rented more than 10 times
SELECT 
    f.film_id,
    f.title,
    COUNT(r.rental_id) AS total_rented
FROM film f
	JOIN inventory i USING (film_id)
	JOIN rental r USING (inventory_id)
GROUP BY f.film_id 
HAVING COUNT(*) > 10
ORDER BY total_rented DESC;

-- 13.) Display city name and number of customers in each city
SELECT 
    c.city,
    COUNT(cus.customer_id) AS total_customers
FROM city c
	JOIN address a USING (city_id)
	JOIN customer cus USING (address_id)
GROUP BY c.city_id
ORDER BY total_customers DESC;

-- 14.) Show staff name and total payment amount handled by each staff member
SELECT 
	s.first_name || ' ' || s.last_name AS name,
	SUM(p.amount) AS total_amount
FROM staff s
	JOIN payment p USING (staff_id)
GROUP BY s.staff_id;

-- 15.) Display customer names who made more than 30 rentals
SELECT 
	c.first_name || ' ' || c.last_name AS name
FROM customer c
	JOIN rental r USING (customer_id)
GROUP BY c.customer_id 
HAVING COUNT(*) > 30;

-- 16.) Show categories having more than 60 films
SELECT c.name
FROM category c
	JOIN film_category fc USING (category_id)
GROUP BY c.category_id 
HAVING COUNT(*) > 60;

-- 17.) Display film ratings with average rental rate greater than 2
SELECT 
    rating,
    AVG(rental_rate) AS average_rental_rate
FROM film
GROUP BY rating 
HAVING AVG(rental_rate) > 2
ORDER BY average_rental_rate DESC;

-- 18.) Show customers whose total payment is between 100 and 200
SELECT 
	c.first_name || ' ' || c.last_name AS name,
	SUM(p.amount) AS total_payment
FROM customer c
	JOIN payment p USING (customer_id)
GROUP BY customer_id 
HAVING SUM(p.amount) BETWEEN 100 AND 200;

-- 19.) Count total rentals per category
SELECT 
    c.name, 
    COUNT(r.rental_id) AS total_films
FROM category c
	JOIN film_category fc USING (category_id)
	JOIN film f USING (film_id)
	JOIN inventory i USING (film_id)
	JOIN rental r USING (inventory_id)
GROUP BY c.name
ORDER BY total_films DESC;

-- 20.) Count total films in each category that have never been rented
SELECT 
    c.name, 
    COUNT(f.film_id) AS total_films
FROM category c
	LEFT JOIN film_category fc USING (category_id)
	LEFT JOIN film f USING (film_id)
	LEFT JOIN inventory i USING (film_id)
	LEFT JOIN rental r USING (inventory_id)
WHERE r.rental_id IS NULL
GROUP BY c.name
ORDER BY total_films DESC;
