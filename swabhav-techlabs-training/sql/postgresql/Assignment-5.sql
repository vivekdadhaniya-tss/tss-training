/*

1.) Create a stored procedure that performs a DVD rental transaction.
	1. Start transaction
	2. Check if a film copy is available
	3. Insert a record into rental
	4. Update the inventory status
	5. Commit transaction
	6. If inventory not available → rollback.

*/
CREATE OR REPLACE PROCEDURE rent_film(
p_film_id INT, 
p_customer_id INT, 
p_staff_id INT)
LANGUAGE plpgsql
AS $$
DECLARE 
    v_available BOOLEAN;
    v_inventory_id INT;
BEGIN

    -- Find available inventory copy for the film
    SELECT i.inventory_id
	FROM inventory i
	WHERE i.film_id = p_film_id
	AND NOT EXISTS (
	    SELECT 1
	    FROM rental r
	    WHERE r.inventory_id = i.inventory_id
	    AND r.return_date IS NULL
	)
	LIMIT 1;

    -- Check availability
    v_available := v_inventory_id IS NOT NULL;

    IF v_available THEN

        INSERT INTO rental (
            rental_date,
            inventory_id,
            customer_id,
            staff_id
        )
        VALUES (
            NOW(),
            v_inventory_id,
            p_customer_id,
            p_staff_id
        );

		UPDATE inventory SET last_update = NOW()
		WHERE inventory_id = v_inventory_id;

        RAISE NOTICE 'Rental successful';

    ELSE
        RAISE NOTICE 'Film copy not available';

    END IF;
END;
$$;

START TRANSACTION;
CALL rent_film(5, 3, 1);
COMMIT;

SELECT r.rental_id
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
WHERE i.film_id = 5
AND r.customer_id = 3
AND r.return_date IS NULL;

/*

2.) Use SAVEPOINT and ROLLBACK TO SAVEPOINT.
	1. Start transaction
	2. Update return_date in rental
	3. Create SAVEPOINT payment_step
	4. Insert payment into payment
	5. If payment fails → rollback to savepoint
	6. Commit transaction

*/
CREATE OR REPLACE PROCEDURE return_film_with_payment(
    p_rental_id INT,
    p_amount NUMERIC,
    p_staff_id INT
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_customer_id INT;
BEGIN

    -- Step 1: Update return date
    UPDATE rental
    SET return_date = NOW()
    WHERE rental_id = p_rental_id
    RETURNING customer_id INTO v_customer_id;

    BEGIN
        -- Step 2: Insert payment
        INSERT INTO payment(
            customer_id,
            staff_id,
            rental_id,
            amount,
            payment_date
        )
        VALUES(
            v_customer_id,
            p_staff_id,
            p_rental_id,
            p_amount,
            NOW()
        );

        RAISE NOTICE 'Payment successful';

    EXCEPTION
        WHEN OTHERS THEN
            RAISE NOTICE 'Payment failed, rental return still saved';
    END;

END;
$$;

START TRANSACTION;
CALL return_film_with_payment(16051,100,1);
COMMIT;

/*
BEGIN
   SAVEPOINT implicit_savepoint
   run INSERT payment
EXCEPTION
   rollback to implicit_savepoint
END
*/


/*

3.) Generate report + transactional logging.
	1. Start transaction
	2. Insert report metadata into report_log
	3. Generate report showing
	4. film title
	5. number of rentals
	6. total revenue
	7. Commit transaction
*/
CREATE TABLE report_log (
    log_id SERIAL PRIMARY KEY,
    report_time TIMESTAMP DEFAULT NOW(),
    description TEXT
);

CREATE OR REPLACE PROCEDURE generate_film_report(p_film_id INT)
LANGUAGE plpgsql
AS $$
DECLARE
	v_title TEXT;
	v_rental_count INT;
	v_total_revenue NUMERIC;
BEGIN
	-- Insert metadata into report_log
	INSERT INTO report_log(report_time, description)
	VALUES (NOW(), 'Film report generated');

	-- Generate report data
	SELECT 
		f.title,
		COUNT(r.rental_id),
		COALESCE(SUM(p.amount), 0)
	INTO
		v_title,
		v_rental_count,
		v_total_revenue
	FROM film f
	JOIN inventory i USING (film_id)
	LEFT JOIN rental r USING (inventory_id)
	LEFT JOIN payment p USING (rental_id)
	WHERE f.film_id = p_film_id
	GROUP BY f.title;

	-- Display report
	RAISE NOTICE 'Film Title: %', v_title;
    RAISE NOTICE 'Total Rentals: %', v_rental_count;
    RAISE NOTICE 'Total Revenue: %', v_total_revenue;
END;
$$;

START TRANSACTION;
CALL generate_film_report(5);
COMMIT;