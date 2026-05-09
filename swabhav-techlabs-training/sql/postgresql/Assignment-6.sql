/* =========================================================
   TABLE CREATION
   ========================================================= */

-- Create account table
-- CREATE TABLE account(
-- 	id SERIAL PRIMARY KEY,
-- 	name VARCHAR(100) NOT NULL,
-- 	balance NUMERIC NOT NULL
-- );

-- Log table
CREATE TABLE account_log (
    log_id SERIAL PRIMARY KEY,
    account_id INT,
    action TEXT,
    log_time TIMESTAMP DEFAULT NOW()
);



/* =========================================================
   EXERCISE 1
   Trigger to log NEW ACCOUNT CREATION
   ========================================================= */

CREATE OR REPLACE FUNCTION log_new_account()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN

    INSERT INTO account_log(account_id, action)
    VALUES (NEW.id, 'ACCOUNT CREATED');

    RETURN NEW;

END;
$$;

CREATE TRIGGER trg_log_new_account
AFTER INSERT ON account
FOR EACH ROW
EXECUTE FUNCTION log_new_account();



/* =========================================================
   EXERCISE 2
   Prevent deleting accounts with balance > 0
   ========================================================= */

CREATE OR REPLACE FUNCTION prevent_delete_account()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN

    IF OLD.balance > 0 THEN
        RAISE EXCEPTION 'Cannot delete account with balance greater than 0';
    END IF;

    RETURN OLD;

END;
$$;

CREATE TRIGGER trg_prevent_delete
BEFORE DELETE ON account
FOR EACH ROW
EXECUTE FUNCTION prevent_delete_account();



/* =========================================================
   EXERCISE 3
   Trigger to log ACCOUNT DELETION
   ========================================================= */

CREATE OR REPLACE FUNCTION log_account_delete()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN

    INSERT INTO account_log(account_id, action)
    VALUES (OLD.id, 'ACCOUNT DELETED');

    RETURN OLD;

END;
$$;

CREATE TRIGGER trg_log_delete
AFTER DELETE ON account
FOR EACH ROW
EXECUTE FUNCTION log_account_delete();



/* =========================================================
   EXERCISE 4
   Trigger to print notice when BALANCE changes
   ========================================================= */

CREATE OR REPLACE FUNCTION notify_balance_change()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN

    IF OLD.balance <> NEW.balance THEN
        RAISE NOTICE
        'Balance changed from % to % for account %',
        OLD.balance,
        NEW.balance,
        NEW.id;
    END IF;

    RETURN NEW;

END;
$$;

CREATE TRIGGER trg_balance_change
AFTER UPDATE ON account
FOR EACH ROW
EXECUTE FUNCTION notify_balance_change();


/* =========================================================
   TEST DATA
   ========================================================= */

-- Insert account (Exercise 1 trigger will log this)
INSERT INTO account(name, balance)
VALUES ('Vivek', 1000);

-- Update balance (Exercise 4 trigger will print notice)
UPDATE account
SET balance = 2000
WHERE id = 1;

-- Try deleting (should fail) (Exercise 2 will stop it)
DELETE FROM account
WHERE id = 1;

-- Set balance to zero so deletion becomes possible
UPDATE account
SET balance = 0
WHERE id = 1;

-- Now delete account (Exercise 3 trigger will log deletion)
DELETE FROM account
WHERE id = 1;

-- Check logs
SELECT * FROM account_log;