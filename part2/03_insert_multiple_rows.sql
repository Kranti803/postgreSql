drop table if exists products;
create table products (
    product_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    product_name TEXT NOT NULL,
    product_price NUMERIC(10, 2) NOT NULL DEFAULT 0.00 CHECK (product_price >= 0),
    stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
    sku TEXT UNIQUE NOT NULL,
    description TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT NOW() 
);
insert into products (product_name, product_price, stock, sku, description) values
('Product A', 49.99, 25, 'SKU001', 'Description for Product A'),
('Product B', 29.99, 50, 'SKU002', 'Description for Product B'),
('Product C', 39.99, 75, 'SKU003', 'Description for Product C'),
('Product D', 49.99, 25, 'SKU004', 'Description for Product D'),
('Product E', 59.99, 10, 'SKU005', 'Description for Product E'),
('Product F', 69.99, 5, 'SKU006', 'Description for Product F');

select * from products where sku in ('SKU002', 'SKU003', 'SKU006');

