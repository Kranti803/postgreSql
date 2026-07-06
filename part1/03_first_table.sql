DROP TABLE IF EXISTS first_schema.students;

CREATE TABLE first_schema.students (
    -- create an auto incrementing primary key column
    -- primary key column is used to uniquely identify each row in the table    
    id SERIAL PRIMARY KEY,  
    name TEXT NOT NULL,
    age INT NOT NULL CHECK (age >= 18),   
    email TEXT UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

--insert some sample data into the students table

INSERT INTO first_schema.students (name, age, email) VALUES
('Alice Johnson', 20, 'alice.johnson@example.com'),
('Bob Smith', 22, 'bob.smith@example.com'),
('Charlie Brown', 19, 'charlie.brown@example.com');


