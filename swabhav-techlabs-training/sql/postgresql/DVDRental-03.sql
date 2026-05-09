-- =========================
-- TABLE CREATION 
-- =========================

-- 1.) SELECT INTO - Create table for R-rated films with 5-day rental
SELECT film_id, title, rental_rate
INTO film_r
FROM film
WHERE rating = 'R' AND rental_duration = 5;

SELECT * FROM film_r;

-- 2.) SELECT INTO TEMP - Temporary table for films under 60 minutes
SELECT *
INTO TEMP TABLE short_film
FROM film
WHERE length < 60;

SELECT * FROM short_film;

-- 3.) CREATE TABLE AS - Action films with category_id = 1
CREATE TABLE action_film_category AS
SELECT 
    f.film_id,
    f.title,
    f.release_year,
    f.length,
    f.rental_rate
FROM film f
JOIN film_category fc 
    ON f.film_id = fc.film_id
WHERE fc.category_id = 1;

SELECT * FROM action_film_category;

-- 4.) CREATE TABLE IF NOT EXISTS - Film rating counts
CREATE TABLE IF NOT EXISTS film_rating (rating, film_count)
AS
SELECT
    rating,
    COUNT(film_id)
FROM film
GROUP BY rating;

SELECT * FROM film_rating;

-- 5.) CREATE TABLE - Action films with rating R
CREATE TABLE action_films_R AS
SELECT *
FROM film
WHERE rating = 'R';

SELECT * FROM action_films_R;

-- 6.) CREATE TABLE IF NOT EXISTS - Film rating starting with 'P'
CREATE TABLE IF NOT EXISTS film_rating_P AS
SELECT 
    rating,
    COUNT(film_id) AS film_count
FROM film
WHERE rating::text LIKE 'P%'
GROUP BY rating;

SELECT * FROM film_rating_P;

-- =========================
-- SEQUENCE
-- =========================

-- 1.) Create simple sequence starting 100 increment 5
CREATE SEQUENCE seq_simple_example 
    INCREMENT 5 
    START 100;

SELECT nextval('seq_simple_example');
DROP SEQUENCE seq_simple_example;

-- 2.) Create sequence if not exists with min 100 max 1000
CREATE SEQUENCE IF NOT EXISTS seq_min_max_example
    START WITH 100
    INCREMENT BY 5
    MINVALUE 100
    MAXVALUE 1000;

SELECT nextval('seq_min_max_example');

-- 3.) Sequence with cache 10
CREATE SEQUENCE IF NOT EXISTS seq_cache_example
    START 1
    INCREMENT 1
    CACHE 10;

SELECT nextval('seq_cache_example');

-- 4.) Sequence with cycle min 1 max 5
CREATE SEQUENCE IF NOT EXISTS seq_cycle_example
    START 1
    INCREMENT 1
    MINVALUE 1
    MAXVALUE 5
    CYCLE;

SELECT nextval('seq_cycle_example');