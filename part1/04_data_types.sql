DROP TABLE IF EXISTS first_schema.students;

CREATE TABLE first_schema.products (
   id SERIAL PRIMARY KEY,
   name VARCHAR(255) NOT NULL,
    price NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
    description TEXT,
    stock_quantity INT NOT NULL CHECK (stock_quantity >= 0) DEFAULT 0,
    --big integer data type is used to store large whole numbers
    total_views BIGINT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE, 
    created_at TIMESTAMP DEFAULT NOW()
);

--query to insert sample data into the products table

INSERT INTO first_schema.products (name, price, description, stock_quantity, total_views, is_active) VALUES
('Laptop', 999.99, 'A high-performance laptop for work and play.', 50, 0, TRUE),
('Smartphone', 699.99, 'A sleek smartphone with a powerful camera.', 100, 0, TRUE),
('Headphones', 199.99, 'Noise-cancelling headphones for immersive sound.', 200, 0, TRUE);