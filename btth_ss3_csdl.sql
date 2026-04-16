CREATE DATABASE btth_ss3_csdl;
USE btth_ss3_csdl;

CREATE TABLE products (
	pro_id CHAR (3) PRIMARY KEY,
    pro_name VARCHAR (50) NOT NULL,
    pro_size VARCHAR (5) NOT NULL CHECK (pro_size in('M', 'L', 'XL')),
    pro_price DECIMAL (10, 2) NOT NULL CHECK (pro_price > 0)
);

INSERT INTO products (pro_id, pro_name, pro_size, pro_price)
VALUE ('P01', 'Áo sơ mi trắng', 'L', 250000),
	  ('P02', 'Quần Jean xanh', 'M', 450000),
	  ('P03', 'Áo thun Basic', 'XL', 150000);
      
UPDATE products
SET pro_price = 400000
WHERE pro_id = 'PO2';

UPDATE products
SET pro_price = pro_price * 1.1;

DELETE FROM products
WHERE pro_id = 'PO3';

SELECT * FROM products;
SELECT pro_name, pro_size FROM products;
SELECT * FROM products
WHERE pro_price > 300000;