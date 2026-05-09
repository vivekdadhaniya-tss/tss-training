-- 1. Function to find out total payment by a customer
CREATE OR REPLACE FUNCTION PaymentByCustomer(cust_id INT)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
DECLARE 
    totalPayment NUMERIC;
BEGIN 
    SELECT SUM(amount) INTO totalPayment 
    FROM payment
    WHERE customer_id = cust_id;

    RETURN totalPayment;
END;
$$;

-- 2. Function using direct RETURN with subquery
CREATE OR REPLACE FUNCTION PaymentByCustomer(cust_id INT)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
BEGIN 
    RETURN (
        SELECT SUM(amount)
        FROM payment
        WHERE customer_id = cust_id
    );
END;
$$;

-- 3. Wrong version (Missing RETURN statement)
CREATE OR REPLACE FUNCTION PaymentByCustomer(cust_id INT)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
BEGIN 
    SELECT SUM(amount) 
    FROM payment
    WHERE customer_id = cust_id;
END
$$;

-- 4. Function Calls
SELECT PaymentByCustomer(1);

SELECT PaymentByCustomer(5) AS total_payment;

SELECT PaymentByCustomer(cust_id := 2);

SELECT PaymentByCustomer(cust_id => 2);


-- 5. Count total rentals of a film
CREATE OR REPLACE FUNCTION total_rent_count_by_film_id(film_id_param INT)
RETURNS INT
LANGUAGE plpgsql
AS $$
DECLARE 
	totalRental INT;
BEGIN 
	SELECT COUNT(r.rental_id) INTO totalRental
	FROM inventory i
	JOIN rental r USING (inventory_id)
	WHERE i.film_id = film_id_param;

	RETURN totalRental;
END;
$$;

-- 6. Same function using direct RETURN
CREATE OR REPLACE FUNCTION total_rent_count_by_film_id(film_id_param INT)
RETURNS INT
LANGUAGE plpgsql
AS $$
	BEGIN 
		RETURN (
			SELECT COUNT(r.rental_id)
			FROM inventory i
			JOIN rental r USING (inventory_id)
			WHERE i.film_id = film_id_param
		);
	END;
$$;

-- 7. Function Call
SELECT total_rent_count_by_film_id(film_id_param => 2);

-- 8. Count number of films in a category
CREATE OR REPLACE FUNCTION film_by_category_id(cat_id INT)
RETURNS INT
LANGUAGE plpgsql
AS $$
	BEGIN
		RETURN(
			SELECT COUNT(film_id) 
			FROM category
			WHERE category_id = cat_id
		);
	END;
$$;

-- 9. Function Call
SELECT film_by_category_id(cat_id => 2);

-- 10. Check if film is highly rented or less rented
-- if film is watched > 10 times, return highly rented film 
-- else film rented very less
CREATE OR REPLACE FUNCTION check_commet_by_film_id(f_id INT, threashold INT)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
DECLARE 
    total_rentals INT;
BEGIN
    SELECT COUNT(r.rental_id) INTO total_rentals
    FROM inventory i
    JOIN rental r USING (inventory_id)
    WHERE i.film_id = f_id;

    IF total_rentals > threashold THEN 
        RETURN 'Highly rented film';
    ELSE 
        RETURN 'Less rented film';
    END IF;
END;
$$;

-- 11. Function Call
SELECT check_commet_by_film_id(f_id => 2, threashold=> 10);


-- 12. Categorize customer based on total rentals
-- Find out the total rental of films by a customer - and give the statius to the customer as 
-- VIP if films rented > 30 -> VIP 
-- if its is upto 10  status is -> Regular
-- else status -> New
CREATE OR REPLACE FUNCTION categorized_customer(cust_id INT)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
	DECLARE 
		total_rentals INT;
	BEGIN
		SELECT COUNT(*) INT INTO total_rentals
		FROM rental
		WHERE customer_id = cust_id;

		IF total_rentals >= 30 THEN 
			RETURN 'VIP';
		ELSIF total_rentals > 10 THEN
			RETURN 'REGULAR';
		ELSE 
			RETURN 'New';

		END IF;
	END;
$$;

-- 13. Function Calls
SELECT categorized_customer(cust_id => 1);
SELECT categorized_customer(cust_id => 2);


SELECT COUNT(rental_id)
FROM rental
WHERE customer_id = 2
HAVING COUNT(rental_id) BETWEEN 1 AND 27;


-- 14. Loop demo function
CREATE OR REPLACE FUNCTION loop_demo(num INT) 
RETURNS INT
LANGUAGE plpgsql
AS $$
	DECLARE 
		counter INT := 0;
	BEGIN
		LOOP 
			IF num = 0 THEN 
				EXIT;
			END IF;
			
			counter = counter + 1;
			num = num - 1;
		END LOOP;
		
		RETURN counter;
	END;
$$;

-- 15. Call
SELECT loop_demo(num => 5);


-- 16. Simple loop demo
CREATE OR REPLACE FUNCTION simple_loop_demo()
RETURNS VOID
LANGUAGE plpgsql
AS $$
DECLARE
    counter INT := 1;
BEGIN
    LOOP
		IF counter > 5 THEN
			EXIT;
		END IF;
		
        RAISE NOTICE 'Number: %', counter;
        counter := counter + 1;
    END LOOP;
END;
$$;

-- 17. Call
SELECT simple_loop_demo();

-- 18. Loop using EXIT WHEN
CREATE OR REPLACE FUNCTION simple_loop_demo2()
RETURNS VOID
LANGUAGE plpgsql
AS $$
DECLARE
    counter INT := 6;
BEGIN
    LOOP
	    EXIT WHEN counter > 10;
        RAISE NOTICE 'Number: %', counter;
        counter := counter + 1;
    END LOOP;
END;
$$;

-- 19. Call
SELECT simple_loop_demo2();


-- 20. Factorial using loop
CREATE OR REPLACE FUNCTION factorial(num INT)
RETURNs INT
LANGUAGE plpgsql
AS $$
	DECLARE 
		fac INT := 1;
	BEGIN
		LOOP
			EXIT WHEN num = 0;
	
			fac = fac * num;
			num = num - 1;
		END LOOP;
		RETURN fac;
	END;
$$;

-- 21. Call
SELECT factorial(num => 5);


-- 22. List films by category using RECORD
-- function to print the film name and length using loop
CREATE OR REPLACE FUNCTION list_film_by_category(cat_id INT)
RETURNS VOID
LANGUAGE plpgsql
AS $$
	DECLARE r Record;	-- r contains list of rows
	BEGIN
		FOR r IN -- FOR is used as FOR EACH i.e. use it when you want to perform the content of loop over each row
			SELECT * 
			FROM film_category
			JOIN film USING (film_id)
			WHERE category_id = cat_id;
		
		LOOP
			RAISE NOTICE '% (%minus)', r.title, r.length;
		END LOOP;
	END;
$$;

-- 23. Call
SELECT list_film_by_category(cat_id => 1);

-- 24. List films using %ROWTYPE
CREATE OR REPLACE FUNCTION list_film_by_category2(cat_id INT)
RETURNS VOID
LANGUAGE plpgsql
AS $$
	DECLARE r film%ROWTYPE;
	BEGIN
		FOR r IN
			SELECT f.* 
			FROM film_category
			JOIN film f USING (film_id)
			WHERE category_id = cat_id
		
		LOOP
			RAISE NOTICE '%  -  %', r.title, r.length;
		END LOOP;
	END;
$$;

-- 25. Call
SELECT list_film_by_category2(cat_id => 2);


-- ======================================================

-- 26. Function Using RETURNS TABLE
CREATE OR REPLACE FUNCTION get_customer_total_payment()
RETURNS TABLE(
    customer_id INT,
    full_name TEXT,
    total_amount NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY
    SELECT 
        c.customer_id,
        c.first_name || ' ' || c.last_name,
        SUM(p.amount)
    FROM customer c
    JOIN payment p 
        ON c.customer_id = p.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name;
END;
$$;

-- 27. Calls
SELECT * FROM get_customer_total_payment();
SELECT get_customer_total_payment();


-- 28. Using RETURNS SETOF
CREATE OR REPLACE FUNCTION get_films_by_year(year INT)
RETURNS SETOF film
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY
    SELECT * 
    FROM film
    WHERE release_year = year;
END;
$$;

-- 29. Call
SELECT * FROM get_films_by_year(year => 2006);