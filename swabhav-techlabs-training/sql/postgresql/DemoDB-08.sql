-- ====================================================================
-- TRANSACTION
-- =====================================================================

-- Create a table named Account with auto-increment id
CREATE TABLE Account(
	id serial PRIMARY KEY,
	name varchar(100) NOT NULL,
	balance numeric NOT NULL
);

-- Insert first record (saved immediately because it is outside a transaction)
INSERT INTO account(name, balance)
VALUES('Bob',10000) ;

-- BEGIN;
-- Start a transaction block
START TRANSACTION;

-- Insert a new record inside the transaction
-- This change is temporary until COMMIT
INSERT INTO account(name, balance)
VALUES('Alice',10000) ;

-- View current data inside the transaction
-- Both Bob and Alice will be visible
SELECT * FROM Account;

-- Save the transaction permanently
COMMIT;

-- ======================================================
-- Start another transaction
START TRANSACTION;

-- Insert another record (temporary change)
INSERT INTO account(name, balance)
VALUES('Charlie',15000) ;

-- View data inside the transaction
-- Bob, Alice, and Charlie will appear
SELECT * FROM Account;

-- Cancel the transaction
-- Charlie will be removed because changes are rolled back
ROLLBACK;


-- saved point
START TRANSACTION;

INSERT INTO account(name, balance) VALUES ('David',10000);

SAVEPOINT sp1;

INSERT INTO account(name, balance) VALUES ('Emma',12000);

ROLLBACK TO SAVEPOINT sp1;

COMMIT;


-- Start a Transaction
START TRANSACTION;
	-- First Opration Committed
	INSERT into Account (name, balance) values ('Jack', 5000);
	-- Establish a Savepoint
	SAVEPOINT initial_balance_set;
	-- Second Operation Rolled Back
	Update Account Set Balance = 4000 Where name=' Jack';
	Insert into Account (name, balance) values ('Tim', 6000);
	-- Rollback to Savepoint
	ROLLBACK TO SAVEPOINT initial_balance_set;
	-- Third Operation Committed
	Update Account Set balance=4500 where name='Jack';
	-- Commit the TRansaction
COMMIT;


SELECT * FROM Account;


-- Start transaction
START TRANSACTION;

	-- First record inside transaction
	INSERT INTO account(name, balance)
	VALUES('Emma',12000);
	
	-- First savepoint
	SAVEPOINT sp1;
	
	-- Second record
	INSERT INTO account(name, balance)
	VALUES('Frank',15000);
	
	-- Second savepoint
	SAVEPOINT sp2;
	
	-- Third record
	INSERT INTO account(name, balance)
	VALUES('Grace',18000);
	
	-- View current table
	SELECT * FROM Account;
	
	-- Rollback to second savepoint (Grace will be removed)
	ROLLBACK TO SAVEPOINT sp2;
	
	-- View table again
	SELECT * FROM Account;

-- Commit remaining changes
COMMIT;

SELECT * FROM Account;


START TRANSACTION;
	INSERT INTO Account (name, balance)
	VALUES ('Paul', 3000);
	
	SAVEPOINT sp3;
	
	INSERT into Account (name, balance)
	VALUES ('Rim', 10000);
	
	RELEASE SAVEPOINT sp3;
COMMIT;

SELECT * FROM Account;


-- Isolation
START TRANSACTION;
	UPDATE Accounts
	SET balance = balance + 1000;

START TRANSACTION;
SELECT * FROM Account
WHERE name = 'Bob';
COMMIT;

/*

BEGIN / START TRANSACTION → Start transaction
SAVEPOINT → Create checkpoint
ROLLBACK → Undo transaction
ROLLBACK TO SAVEPOINT → Undo partial work
COMMIT → Permanently save changes

*/




--Create a Function that returns a Trigger
CREATE OR REPLACE FUNCTION notify_account_create()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    RAISE NOTICE 'Account created for %', NEW.name;
    RETURN NEW;
END;
$$;

--Create a Trigger
CREATE TRIGGER account_insert_trigger
AFTER INSERT
ON Account --Table name
FOR EACH ROW
EXECUTE FUNCTION notify_account_create();

--Insert one value in the Accounts table
INSERT INTO Account (name, balance) VALUES('John',3000);


-- for update
CREATE OR REPLACE FUNCTION prevent_negative_bal()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
	IF NEW.balance < 0 THEN
		RAISE EXCEPTION 'Balance cannot be negative';
	END IF;
	RETURN NEW;
END;
$$;

CREATE TRIGGER check_balance
BEFORE UPDATE
ON Account
FOR EACH ROW
EXECUTE FUNCTION prevent_negative_bal();

UPDATE Account SET balance = -9000
WHERE name = 'John';


-- delete
CREATE OR REPLACE FUNCTION Before_Delete_Accounts()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
	RAISE INFO 'Deleted Row with ID %', old.id;
	RETURN old;
End;
$$;

CREATE TRIGGER Before_Delete_Accounts_Trigger
BEFORE DELETE
ON Account
FOR EACH ROW
EXECUTE FUNCTION Before_Delete_Accounts();

DELETE FROM Account WHERE id = 1;


--
CREATE OR REPLACE FUNCTION Before_Delete_Accounts()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
	RAISE INFO 'Deleted Row with ID %', old.id;
	RETURN NEW;
End;
$$;

SELECT * FROM Account;
