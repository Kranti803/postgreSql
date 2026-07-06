-- null - means unknown or missing value
-- empty string - means known value but no characters
-- zero - means known value and numeric value of zero

DROP TABLE IF EXISTS first_schema.test_null_empty_zero;

CREATE TABLE first_schema.test_null_empty_zero (
    id SERIAL PRIMARY KEY,
    nickname TEXT,
    bio TEXT,
    score INTEGER
);

INSERT INTO first_schema.test_null_empty_zero (nickname, bio, score) VALUES
('Alice', 'Loves programming', 10),
('Bob', NULL, 20),
('Charlie', '', 0),
('David', 'Enjoys hiking', NULL),
('Eve', NULL, NULL),
('Frank', '', 30),
('Grace', 'Passionate about AI', 0);    

-- Query to select rows where bio is NULL
-- SELECT * FROM first_schema.test_null_empty_zero WHERE bio IS NULL;

-- Query to select rows where bio is not null
SELECT * FROM first_schema.test_null_empty_zero WHERE bio IS NOT NULL;




