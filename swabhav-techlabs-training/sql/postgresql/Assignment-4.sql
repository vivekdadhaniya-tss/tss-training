-- Create a function that uses a cursor to generate a rental summary for each customer.
-- get_customer_rental_summary(p_customer_id INT)
-- The function should:
-- Accept customer_id as input.
-- Use a cursor to fetch all rentals for that customer.
-- For each rental:
-- Display
-- Rental ID
-- Film Title
-- Rental Date
-- Return Date
-- Calculate and return:
-- Total Rentals
-- Total Amount Paid

CREATE OR REPLACE FUNCTION get_customer_rental_summary(p_customer_id INT)
RETURNS VOID
LANGUAGE plpgsql
AS $$
DECLARE 
	rental_cursor CURSOR FOR
		SELECT 
			r.rental_id,
			f.title,
			r.rental_date,
			r.return_date,
			p.amount
		FROM film f
		JOIN inventory i USING (film_id)
		JOIN rental r USING (inventory_id)
		LEFT JOIN payment p USING (rental_id)
		WHERE r.customer_id = p_customer_id;

		rental_rec RECORD;

		total_rentals INT := 0;
		total_amount NUMERIC := 0;
BEGIN
	OPEN rental_cursor;

	LOOP
		FETCH rental_cursor INTO rental_rec;
		EXIT WHEN NOT FOUND;

		RAISE NOTICE 
        'Rental ID: %, Film: %, Rental Date: %, Return Date: %',
        rental_rec.rental_id,
        rental_rec.title,
        rental_rec.rental_date,
        rental_rec.return_date;

        total_rentals := total_rentals + 1;
        total_amount := total_amount + COALESCE(rental_rec.amount,0);
	END LOOP;

	CLOSE rental_cursor;

	RAISE NOTICE 'Total Rentals: %', total_rentals;
	RAISE NOTICE 'Total Amount Paid: %', total_amount;
END;
$$;

SELECT get_customer_rental_summary(1);


-- Create a function that loops through rentals and finds overdue movies.
/*
	get_overdue_rentals(p_days INT)
	The function should:
	Accept number of days as input.
	Use a cursor to retrieve rentals where:
	return_date IS NULL
	For each record:
	Calculate how many days the movie has been rented
*/

CREATE OR REPLACE FUNCTION get_overdue_rentals(p_days INT)
RETURNS TABLE (
    film_id INT,
    title VARCHAR,
    total_rental_days INT
)
LANGUAGE plpgsql
AS $$
DECLARE 
    rental_cur CURSOR FOR
        SELECT 
			r.rental_id, 
			f.film_id, 
			f.title, 
			r.rental_date
        FROM rental r
		JOIN inventory i USING (inventory_id)
        JOIN film f USING (film_id)
        WHERE r.return_date IS NULL;

    rec RECORD;
    rental_days INT;
BEGIN
    OPEN rental_cur;

    LOOP
        FETCH rental_cur INTO rec;
        EXIT WHEN NOT FOUND;

        rental_days := CURRENT_DATE - DATE(rec.rental_date);

        IF rental_days > p_days THEN
            film_id := rec.film_id;
            title := rec.title;
            total_rental_days := rental_days;

            RETURN NEXT;
        END IF;
    END LOOP;

    CLOSE rental_cur;
END;
$$;

SELECT * FROM get_overdue_rentals(7400);