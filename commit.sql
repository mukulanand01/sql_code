-- Create the practice database (skipped if it already exists)
CREATE DATABASE IF NOT EXISTS funct;

-- Tell MySQL to use this database from now on
USE funct;

-- A small bank table to practise transactions on
CREATE TABLE bank_accounts (
    account_id INT PRIMARY KEY, -- unique number for each account
    account_holder VARCHAR(100) NOT NULL, -- name of the person, can't be empty
    balance DECIMAL(10, 2) NOT NULL -- money in the account, with 2 decimal places
);

-- Add five sample accounts so we have something to play with
INSERT INTO
    bank_accounts (
        account_id,
        account_holder,
        balance
    )
VALUES (1, 'Anand', 50000.00),
    (2, 'Rahul', 30000.00),
    (3, 'Priya', 40000.00),
    (4, 'Sneha', 60000.00),
    (5, 'Amit', 25000.00);

-- Take a look at the starting balances
SELECT * FROM bank_accounts;

-- Check whether autocommit is on
-- 1 = ON (every change is saved immediately)
-- 0 = OFF (changes wait until we say COMMIT or ROLLBACK)
SELECT @@autocommit;

-- Turn it off so we get to decide when to save
SET autocommit = 0;

-- This should now show 0
SELECT @@autocommit;

-- COMMIT example: keep the change

-- Change Rahul's balance to 900000 (not saved permanently yet)
UPDATE bank_accounts SET balance = 900000 WHERE account_id = 2;

-- We can already see the new value in our own session
SELECT * FROM bank_accounts;

-- Happy with it? Save it permanently
COMMIT;

-- Rahul's balance stays 900000
SELECT * FROM bank_accounts;

-- ROLLBACK example: undo the change

-- Change Anand's balance to 50, as if by mistake
UPDATE bank_accounts SET balance = 50 WHERE account_id = 1;

-- It shows 50 for now
SELECT * FROM bank_accounts;

-- Oops! Undo everything since the last COMMIT
ROLLBACK;

-- Anand is back to 50000
SELECT * FROM bank_accounts;

-- Turn autocommit back on, so things work normally again
SET autocommit = 1;

-- Confirm it shows 1
SELECT @@autocommit;