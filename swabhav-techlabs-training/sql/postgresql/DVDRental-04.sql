/*============================================
				Sub Query
============================================*/

-- 1.) Display films whose rental rate is higher than the average rental rate of all films.
SELECT film_id, title, rental_rate
FROM film 
WHERE rental_rate > (SELECT AVG(rental_rate) FROM film);

-- 2.) Customers whose total payment is greater than the average total payment
SELECT c.customer_id, c.first_name || ' ' || AS c.last_name, SUM(p.amount) AS total_payment
FROM customer c
	JOIN payment p USING (customer_id)
GROUP BY customer_id
HAVING SUM(p.amount) > (
	SELECT AVG(total) 
	FROM (
		SELECT SUM(amount) AS total
		FROM payment
		GROUP BY customer_id
	) AS customer_totals
);

-- 3.) Display customers who live in the same city as customer with ID = 1
SELECT c.customer_id, c.first_name || ' ' || c.last_name AS customer_name, ci.city
FROM customer c
JOIN address a USING (address_id)
JOIN city ci USING (city_id)
WHERE ci.city_id = (
    SELECT a1.city_id
    FROM customer c1
    JOIN address a1 USING (address_id)
    WHERE c1.customer_id = 1
);

-- 4.) Show films that belong to the same category as the film titled 'Alien Center'.
SELECT f.film_id, f.title 
FROM film f
JOIN film_category fc USING (film_id)
WHERE fc.category_id = (
	SELECT fc.category_id
	FROM film f
	JOIN film_category fc USING (film_id)
	WHERE f.title = 'Alien Center'
);

-- 5.) Display actors who acted in films that are longer than 120 minutes.
SELECT DISTINCT
	a.actor_id,
	a.first_name || ' ' || a.last_name AS name
FROM actor a
JOIN film_actor fa USING (actor_id)
JOIN film f USING (film_id)
WHERE f.length > 120;

-- 6.) find out all films that have been rented more than average times of all films
SELECT 
	f.film_id,
	f.title, 
	COUNT(rental_id) AS rental_count
FROM film f
	JOIN inventory i USING (film_id)
	JOIN rental r USING (inventory_id)
GROUP BY f.film_id
HAVING COUNT(r.rental_id) > (
	SELECT 
		AVG(rental_count) 
	FROM (
		SELECT COUNT(r2.rental_id) AS rental_count
		FROM film f2
			JOIN inventory i2 USING (film_id)
        	JOIN rental r2 USING (inventory_id)
		GROUP BY f2.film_id
	) AS film_rentals
);
