-- 1.) Show film ratings with average film length greater than 115 minutes.
SELECT rating
FROM film
GROUP BY rating
HAVING AVG(length) > 115;

-- 2.) Display months (from payment_date) with total revenue greater than 5000.
SELECT 
	EXTRACT(MONTH FROM payment_date) AS month,
    SUM(amount) AS total_revenue
FROM payment
GROUP BY month
HAVING SUM(amount) > 5000;

-- 3.) Show top 5 customers by total payment.
SELECT 
	c.customer_id,
	c.first_name || ' ' || c.last_name AS name,
	SUM(p.amount) AS total_payment
FROM customer c
JOIN payment p
	USING (customer_id)
GROUP BY c.customer_id 
ORDER BY total_payment DESC
LIMIT 5;

-- 4.) Show customers who rented films in more than 15 different categories.
SELECT 
	c.customer_id,
	c.first_name || ' ' || c.last_name AS name,
	COUNT(DISTINCT(fc.category_id)) AS total_rental_films
FROM customer c
	JOIN rental r USING (customer_id)
	JOIN inventory i USING (inventory_id)
	JOIN film f	USING (film_id)
	JOIN film_category fc USING (film_id)
GROUP BY c.customer_id
HAVING COUNT(DISTINCT(fc.category_id)) > 15
ORDER BY total_rental_films DESC;

-- 5.) Show customers who never made any payment.
SELECT 
	c.customer_id,
	c.first_name || ' ' || c.last_name AS name
FROM customer c
	LEFT JOIN payment p USING (customer_id)
WHERE p.amount IS NULL;

-- 6.) Display films that were never rented.
SELECT 
	f.film_id,
	f.title
FROM film f
	LEFT JOIN inventory i USING (film_id)
	LEFT JOIN rental r USING (inventory_id)
WHERE r.rental_id IS NULL;

-- 7.) Display films with total rental count greater than 10 ordered by rental count.
SELECT 
	f.film_id,
	f.title,
	COUNT(r.*) AS total_rental
FROM film f
	JOIN inventory i USING (film_id)
	JOIN rental r USING (inventory_id)
	GROUP BY f.film_id HAVING COUNT(r.rental_id) > 10;
	
-- 8.) Display category with highest total revenue.
SELECT 
	ca.category_id,
	ca.name,
	SUM(p.amount) AS total_revenue
FROM category ca
	JOIN film_category fc USING (category_id)
	JOIN film f USING (film_id)
	JOIN inventory i USING (film_id)
	JOIN rental r USING (inventory_id)
	JOIN payment p USING (rental_id)
GROUP BY ca.category_id
ORDER BY total_revenue DESC LIMIT 1;

-- 9.) Show top 3 most rented films.
SELECT 
	f.film_id,
	f.title,
	COUNT(r.*) AS total_rented_films
FROM film f
	JOIN inventory i USING (film_id)
	JOIN rental r USING (inventory_id)
GROUP BY f.film_id
ORDER BY total_rented_films DESC
LIMIT 3;

-- 10.) Display customers who rented films only from category 'Action'.
SELECT 
	c.customer_id,
	c.first_name || ' ' || c.last_name AS name
FROM customer c
	JOIN rental r USING (customer_id)
	JOIN inventory i USING (inventory_id)
	JOIN film f USING (film_id)
	JOIN film_category fc USING (film_id)
	JOIN category ca USING (category_id)
GROUP BY c.customer_id
HAVING COUNT(DISTINCT(ca.category_id)) = 1 AND MAX(ca.name) = 'Action'
ORDER BY c.first_name;

SELECT MAX('Action');

-- 11.) Display cities where total payment revenue is greater than 10,000.
SELECT 
	c.city_id,
	c.city,
	SUM(p.amount) AS total_payment_revenue
FROM city c
	JOIN address a USING (city_id)
	JOIN customer cu USING (address_id)
	JOIN payment p USING (customer_id)
GROUP BY c.city_id
HAVING SUM(p.amount) > 10000;

-- 12.) Show film titles, category, total rentals and total revenue per film.
SELECT 
	f.title,
	ca.name AS category,
	COUNT(r.rental_id) AS total_rentals,
	SUM(p.amount) AS total_revenue
FROM category ca
	JOIN film_category fc USING (category_id)
	JOIN film f USING (film_id)
	JOIN inventory i USING (film_id)
	JOIN rental r USING (inventory_id)
	JOIN payment p USING (rental_id)
GROUP BY f.film_id, ca.name
ORDER BY title DESC;


----
SELECT 
	f.title,
	COUNT(r.rental_id) AS total_rentals,
	SUM(p.amount) AS total_revenue
FROM film f 
	JOIN inventory i USING (film_id)
	JOIN rental r USING (inventory_id)
	JOIN payment p USING (rental_id)
GROUP BY f.film_id
ORDER BY title DESC;


-- 13.) Display customers, city, total rentals, total payment ordered by highest revenue
SELECT 
	c.customer_id,
	c.first_name || ' ' || c.last_name AS name,
	ci.city,
	COUNT(r.rental_id) AS total_rentals,
	SUM(p.amount) AS total_payment
FROM city ci
	JOIN address a USING (city_id)
	JOIN customer c USING (address_id)
	JOIN rental r USING (customer_id)
	JOIN payment p USING (rental_id)
GROUP BY c.customer_id, ci.city
ORDER BY total_payment DESC;
	