
-- AS creates an alias for the output of that column name
-- makes the col name easier to read

-- select * from products;

SELECT 
  product_name,
  product_price AS selling_price,
  stock AS available_quantity
FROM products;