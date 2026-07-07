DROP TABLE IF EXISTS first_schema.sales;

CREATE TABLE first_schema.sales (
    sale_id INT PRIMARY KEY,
    title TEXT NOT NULL,
    sales_price NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    create_at TIMESTAMP NOT NULL DEFAULT NOW()
);

--queries

INSERT INTO first_schema.sales (sale_id, title, sales_price) VALUES
(1, 'Product A', 19.99),
(2, 'Product B', 29.99),
(3, 'Product C', 39.99);

-- SELECT * FROM first_schema.sales;
Select * from first_schema.sales where sale_id = 2;