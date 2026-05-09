-- 1.) Display customer first name, last name and city.
-- (Tables: customer, address, city)
SELECT 
	c.first_name, 
	c.last_name, 
	ci.city
FROM customer c
INNER JOIN address a 
	ON c.address_id = a.address_id
INNER JOIN city ci 
	ON a.city_id = ci.city_id;

-- 2.) Show film title and category name ordered by category.
-- (Tables: film, film_category, category)
SELECT
	f.title,
	c.name
FROM film f
INNER JOIN film_category fc
	ON fc.film_id = f.film_id
INNER JOIN category c
	ON c.category_id = fc.category_id
ORDER BY c.name;

-- 3.) Display customer name and payment amount where amount between 5 and 10 ordered by amount descending.
SELECT 
	c.first_name || ' ' || c.last_name AS name,
	p.amount
FROM customer c
INNER JOIN payment p
	ON p.customer_id = c.customer_id
WHERE p.amount BETWEEN 5 AND 10
ORDER BY p.amount desc; 

-- 4.) Show films where rating IN ('PG','R') with category name ordered by rating.
SELECT 
	f.*, 
	c.name
FROM category c
INNER JOIN film_category fc
	ON fc.category_id = c.category_id
INNER JOIN film f
	ON f.film_id = fc.film_id
WHERE f.rating IN ('PG', 'R')
ORDER BY f.rating;

-- 4.1) Show films where rating IN ('PG','R') with category name ordered by rating.
SELECT 
	f.*, 
	c.name
FROM category c
INNER JOIN film_category fc
	USING (category_id)
INNER JOIN film f
	USING (film_id)
WHERE f.rating IN ('PG', 'R')
ORDER BY f.rating;

-- 5.) Display customer name and total number of rentals (use GROUP BY).
SELECT 
	c.first_name || ' ' || c.last_name AS name, 
	COUNT(r.rental_id) AS total_rentals
FROM customer c
INNER JOIN rental r
	ON r.customer_id = c.customer_id
GROUP BY c.customer_id
ORDER BY total_rentals DESC;

-- 5.1) Display customer name and total number of rentals (use GROUP BY).
SELECT 
	c.first_name || ' ' || c.last_name AS name, 
	COUNT(r.rental_id) AS total_rentals
FROM customer c
INNER JOIN rental r
	USING (customer_id)
GROUP BY c.customer_id
ORDER BY total_rentals DESC;

-- 6.)  Show category name and total number of films in each category ordered by total descending.
SELECT 
	c.name, 
	COUNT(fc.*) AS total_films
FROM category c
INNER JOIN film_category fc
	ON fc.category_id = c.category_id
GROUP BY c.category_id
ORDER BY total_films DESC;

-- 6.1)  Show category name and total number of films in each category ordered by total descending.
SELECT 
	c.name, 
	COUNT(fc.*) AS total_films
FROM category c
INNER JOIN film_category fc
	USING (category_id)
GROUP BY c.category_id
ORDER BY total_films DESC;

-- 7) Show distinct customer_ids from payment where amount IN (5,7,9).
SELECT DISTINCT 
	customer_id
FROM payment 
WHERE amount IN (5,7,9);

-- 8) Display distinct film lengths where rating IN ('PG','G').
SELECT DISTINCT 
	length
FROM film
WHERE rating IN ('PG','G');

-- 9) Show distinct districts where city_id IN (1,2,3,4)
SELECT DISTINCT
	district
FROM address
WHERE city_id IN (1,2,3,4);

-- 10) Show distinct payment amounts where amount between 2 and 8 AND staff_id IN (1,2) ordered descending.
SELECT DISTINCT 
	amount
FROM payment 
WHERE amount BETWEEN 2 AND 8
	 AND staff_id IN (1, 2)
ORDER BY amount DESC;

-- 11) Display distinct film lengths where length between 80 and 120 AND rating IN ('PG-13','R') ordered by length.
SELECT DISTINCT
	length
FROM film
WHERE length BETWEEN 80 AND 120 
	AND rating IN ('PG-13','R')
ORDER BY length;

-- 12) Show distinct customer_ids where customer_id between 50 and 150 AND store_id IN (1,2).
SELECT DISTINCT 
	customer_id
FROM customer
WHERE customer_id BETWEEN 50 AND 150 
	AND store_id IN (1,2);

-- 13) Display distinct districts where city_id between 1 and 100 ordered alphabetically.
SELECT DISTINCT
	district
FROM address 
WHERE city_id BETWEEN 1 AND 100
ORDER BY district;

-- 14) Display films where length between 60 and 80 OR rating = 'PG' ordered by length.
SELECT * FROM film
WHERE length BETWEEN 60 AND 80 
	OR rating = 'PG'
ORDER BY length;

-- 15) Show payments where amount between 2 and 4 OR customer_id = 10 ordered by amount descending.
SELECT * FROM payment
WHERE amount BETWEEN 2 AND 4
	OR customer_id = 10
ORDER BY amount DESC;

-- 16) Display rentals between two dates OR staff_id = 1 ordered by rental_date.
SELECT *
FROM rental
WHERE (rental_date BETWEEN '2005-05-24' AND '2005-05-31 24:00:00')
	OR staff_id = 1
ORDER BY rental_date;


-- 17) Show films where replacement_cost between 15 and 20 OR rental_rate = 0.99.
SELECT * 
FROM film 
WHERE replacement_cost BETWEEN 15 AND 20 
	OR rental_rate = 0.99;

-- 18) Display actors whose last_name between 'A' and 'F' OR first_name IN ('JOHN','MIKE').
SELECT *
FROM actor
WHERE last_name BETWEEN 'A' AND 'F'
   OR first_name IN ('JOHN', 'MIKE');


-- 19.) Retrieve the details of all films that have never been rented.
SELECT f.*
FROM film f
LEFT JOIN inventory i 
	ON i.film_id = f.film_id
LEFT JOIN rental r
	ON r.inventory_id = i.inventory_id
WHERE r.rental_id IS NULL;

SELECT f.*
FROM rental r
RIGHT JOIN inventory i 
	ON i.inventory_id = r.inventory_id
RIGHT JOIN film f
	ON i.film_id = f.film_id
WHERE r.rental_id IS NULL;
