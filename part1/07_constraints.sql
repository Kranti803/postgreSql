-- NOT NULL,DEFAULT,UNIQUE,CHECK

DROP TABLE IF EXISTS first_schema.accounts;

CREATE TABLE first_schema.accounts (

    --SERIAL PRIMARY KEY creates an auto-incrementing integer column that serves as the primary key for the table.
    account_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    balance NUMERIC DEFAULT 0 CHECK (balance >= 0)
);

--query to insert a new account with a username and email, balance will default to 0
-- INSERT INTO first_schema.accounts (username, email) VALUES ('user1', 'user1@example .com');

-- some invalid inserts to demonstrate constraints
INSERT INTO first_schema.accounts (email) VALUES ( 'user2@example .com');