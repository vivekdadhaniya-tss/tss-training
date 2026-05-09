-- demo of an explicit cursor 
CREATE OR REPLACE FUNCTION GetFilmData(len INT)
RETURNS VOID
LANGUAGE plpgsql
AS $$
DECLARE 
	film_cursor CURSOR FOR
	SELECT title, release_year, length FROM film
	WHERE length > len
	ORDER BY length;

	film_record RECORD;
BEGIN
	OPEN film_cursor;

	LOOP
		FETCH NEXT FROM film_cursor INTO film_record;
		EXIT WHEN NOT FOUND;

		RAISE NOTICE '% is recorded in %  -   %', 
			film_record.title, film_record.release_year, film_record.length;
	END LOOP;

	CLOSE film_cursor;
END;
$$;

SELECT GetFilmData(180);

SELECT * FROM GetFilmData(180);

-- demo of an explicit cursor with table return
CREATE OR REPLACE FUNCTION GetFilmDataTable(len INT)
RETURNS TABLE (
	title VARCHAR,
	release_year INT,
	length INT
)
LANGUAGE plpgsql
AS $$
DECLARE 
	film_cursor CURSOR FOR
	SELECT f.title, f.release_year, f.length 
	FROM film f
	WHERE f.length > len
	ORDER BY length;

	film_record RECORD;
BEGIN
	OPEN film_cursor;

	LOOP
		FETCH NEXT FROM film_cursor INTO film_record;
		EXIT WHEN NOT FOUND;

		RAISE NOTICE '% is recorded in %  -   %', 
			film_record.title, film_record.release_year, film_record.length;

		title := film_record.title;
		release_year := film_record.release_year;
		length := film_record.length;

		RETURN NEXT;
	END LOOP;

	CLOSE film_cursor;
END;
$$;

SELECT GetFilmDataTable(180);

SELECT * FROM GetFilmDataTable(180);

-- with function
CREATE OR REPLACE FUNCTION GetFilmDataTable2(len INT)
RETURNS TABLE(title VARCHAR, release_year INT, length INT)
LANGUAGE SQL
AS $$
	SELECT title, release_year, length
	FROM film
	WHERE length > len
	ORDER BY length;
$$;

SELECT * FROM GetFilmDataTable(180);


-- 
CREATE OR REPLACE FUNCTION GetFilmDataTableAge(len INT)
RETURNS TABLE (
	title VARCHAR,
	release_year INT,
	length INT,
	film_age INT
)
LANGUAGE plpgsql
AS $$
DECLARE 
	film_cursor CURSOR FOR
	SELECT f.title, f.release_year, f.length 
	FROM film f
	WHERE f.length > len
	ORDER BY length;

	film_record RECORD;
	current_year INT;
BEGIN
	current_year := EXTRACT(YEAR FROM CURRENT_DATE);
	
	OPEN film_cursor;

	LOOP
		FETCH NEXT FROM film_cursor INTO film_record;
		EXIT WHEN NOT FOUND;

		film_age = current_year - film_record.release_year;

		RAISE NOTICE '% is recorded in %  - Length:  %  -  Age:  % years', 
			film_record.title, 
			film_record.release_year, 
			film_record.length,
			film_age;

		title := film_record.title;
		release_year := film_record.release_year;
		length := film_record.length;

		RETURN NEXT;
	END LOOP;

	CLOSE film_cursor;
END;
$$;

SELECT GetFilmDataTableAge(180);

SELECT * FROM GetFilmDataTableAge(80);


-- demo of an implicit cursor 
CREATE OR REPLACE FUNCTION DemoImplicitCursor()
RETURNS VOID
LANGUAGE plpgsql
AS $$
DECLARE
	rec RECORD;
	v_count INT := 0;
BEGIN
	FOR rec IN
		SELECT title FROM film LIMIT 5

	LOOP
		v_count := v_count + 1;
		RAISE NOTICE 'Row % => %', v_count, rec.title;
	END LOOP;
END;
$$;

SELECT * FROM DemoImplicitCursor();


---
-- demo of an implicit cursor 
CREATE OR REPLACE FUNCTION DemoImplicitCursor2()
RETURNS VOID
LANGUAGE plpgsql
AS $$
DECLARE
	rec RECORD;
	film_cursor CURSOR FOR
		SELECT title FROM film LIMIT 5;
	v_count INT := 0;
BEGIN
	FOR rec IN film_cursor

	LOOP
		v_count := v_count + 1;
		RAISE NOTICE 'Row % => %', v_count, rec.title;
	END LOOP;
END;
$$;

SELECT * FROM DemoImplicitCursor2();



-- 
DO $$
DECLARE
    rec RECORD;
BEGIN
    FOR rec IN
        SELECT title, release_year
        FROM film
    LOOP
        RAISE NOTICE '% - %', rec.title, rec.release_year;
    END LOOP;
END
$$;


--
CREATE OR REPLACE FUNCTION get_film_info(fid INT)
RETURNS VOID
LANGUAGE plpgsql
AS $$
DECLARE
    film_rec RECORD;
BEGIN
    SELECT title, length
    INTO film_rec
    FROM film
    WHERE film_id = fid;

    RAISE NOTICE '% - % minutes', film_rec.title, film_rec.length;
END;
$$;

SELECT get_film_info(1);


--
EXPLAIN ANALYZE
SELECT * FROM rental
WHERE rental_id = 17000;

SELECT * FROM rental
ORDER BY rental_id DESC;

SELECT * FROM payment
ORDER BY payment_id DESC;

EXPLAIN ANALYZE 
SELECT * FROM payment
WHERE payment_date = '';

EXPLAIN ANALYZE 
SELECT * FROM payment
WHERE rental_id = 14243;

-- 
