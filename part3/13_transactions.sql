-- A transaction is a group of one or more SQL statements that are executed as a single unit. 
-- A transaction is used to ensure data integrity and consistency in a database. 
-- It follows the ACID properties: Atomicity, Consistency, Isolation, and Durability.

--used when: placing an order, transferring money between accounts, updating multiple related records, creating payment records, reducing stock of that product, creating user records with related profile data, etc.

BEGIN;

UPDATE posts
SET status = 'publiished'
WHERE title = 'How to create a transaction in Postgres'
  AND status = 'draft';

UPDATE posts
SET views = views + 1
WHERE title = 'How to create a transaction in Postgres';

SELECT *
FROM posts
WHERE title = 'How to create a transaction in Postgres';

COMMIT;

-- the sql is completed successfully, only after the COMMIT statement, the changes made by the transaction are saved to the database. If any error occurs before the COMMIT, you can use ROLLBACK to undo all changes made in the transaction.  