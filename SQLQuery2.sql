USE [Practice Area]

SELECT *
FROM messy_ecommerce_sales_data

SELECT *
INTO ecommerce_sales_data
FROM messy_ecommerce_sales_data


SELECT * 
FROM ecommerce_sales_data

SELECT *,
	ROW_NUMBER() OVER(PARTITION BY ID, Order_Date, Product, Quantity, Price, Total
	ORDER BY ID) AS row_num
FROM ecommerce_sales_data;

WITH duplicate_cte AS (
SELECT *,
	ROW_NUMBER() OVER(PARTITION BY ID, Order_Date, Product, Quantity, Price, Total
	ORDER BY ID) AS row_num
FROM ecommerce_sales_data
)
SELECT *
INTO ecommerce_sales_data2
FROM duplicate_cte

SELECT *
FROM ecommerce_sales_data2

SELECT *
FROM ecommerce_sales_data2
WHERE row_num > 1;

SELECT *
FROM ecommerce_sales_data2
WHERE Order_Date = 'abc'

DELETE 
FROM ecommerce_sales_data2
WHERE Order_Date = 'abc'

SELECT * 
FROM ecommerce_sales_data2 
WHERE Order_Date = 'Jan 5 2023'

UPDATE ecommerce_sales_data2
SET Order_Date = '1/5/2023'
WHERE Order_Date = 'Jan 5 2023'

UPDATE ecommerce_sales_data2
SET Order_Date = TRY_CONVERT(DATE, Order_Date, 101);

ALTER TABLE ecommerce_sales_data2
ALTER COLUMN Order_Date DATE;

ALTER TABLE ecommerce_sales_data2
DROP COLUMN row_num

SELECT *
FROM ecommerce_sales_data2;

UPDATE ecommerce_sales_data2
SET [ Category] = CONCAT(
	UPPER(LEFT(LOWER(TRIM([ Category])),1)),
	SUBSTRING(LOWER(TRIM([ Category])),2)
)
WHERE [ Category] IS NOT NULL;

EXEC sp_rename 
    'ecommerce_sales_data2.[ Category]', 
    'Category', 
    'COLUMN';

SELECT Product, Category
FROM ecommerce_sales_data2
WHERE Product = 'Microwave'
OR Product = 'Lamp'

SELECT Product, Category
FROM ecommerce_sales_data2


BEGIN TRANSACTION 

UPDATE ecommerce_sales_data2
SET Category = CASE
		WHEN Product = 'Basketball' THEN 'Sports'
		WHEN Product = 'Biography' THEN 'Books'
		WHEN Product = 'Jeans' THEN 'Clothing'
		WHEN Product = 'Laptop' THEN 'Electronics'
		WHEN Product = 'Shoes' THEN 'Clothing'
		WHEN Product = 'Smartphone' THEN 'Electronics'
		WHEN Product = 'Vacuum' THEN 'Home'
		WHEN Product = 'Headphones' THEN 'Electronics'
		WHEN Product = 'Blender' THEN 'Home'
		WHEN Product = 'Lamp' THEN 'Home'
		WHEN Product = 'Microwave' THEN 'Home'
		WHEN Product = 'T-shirt' THEN 'Clothing'
		WHEN Product = 'Yoga Mat' THEN 'Sports'
	ELSE Category
END

COMMIT;

SELECT *
FROM ecommerce_sales_data2

BEGIN TRANSACTION
UPDATE ecommerce_sales_data2
SET Product = CONCAT(
	UPPER(LEFT(LOWER(TRIM(Product)),1)),
	SUBSTRING(LOWER(TRIM(Product)),2)
)
WHERE Product IS NOT NULL;

SELECT Product, Category, Quantity, Price, Total 
FROM ecommerce_sales_data2


UPDATE ecommerce_sales_data2
SET Price = '400.00'
WHERE Price = 'four hundred'

UPDATE ecommerce_sales_data2
SET Price = '300.01'
WHERE Price = '300$'

UPDATE ecommerce_sales_data2
SET Quantity = ABS(Quantity)

COMMIT;

UPDATE ecommerce_sales_data2
SET Price = ABS(Price)

BEGIN TRANSACTION

UPDATE ecommerce_sales_data2
SET Quantity = '1'
WHERE Quantity = '0'

SELECT Product, Category, Quantity, Price, Total 
FROM ecommerce_sales_data2

SELECT Product, Category, Quantity, Price, Total 
FROM ecommerce_sales_data2
WHERE Price = 'abd'
OR Price = ''
OR Price IS NULL

DELETE
FROM ecommerce_sales_data2
WHERE Price = 'abd'
OR Price = ''
OR Price IS NULL

SELECT Product, Category, Quantity, Price, Total 
FROM ecommerce_sales_data2
WHERE Price LIKE '-%'

UPDATE ecommerce_sales_data2
SET Price = 100
WHERE Price LIKE '-%'

SELECT Product, Category, Quantity, Price, Total 
FROM ecommerce_sales_data2

ALTER TABLE ecommerce_sales_data2
ALTER COLUMN Quantity INT;

ALTER TABLE ecommerce_sales_data2
ALTER COLUMN Price DECIMAL(10,2);

BEGIN TRANSACTION
UPDATE ecommerce_sales_data2
SET Total = Price * Quantity
WHERE Total = ''
OR TOTAL IS NULL
OR TOTAL LIKE '-%'
COMMIT

ALTER TABLE ecommerce_sales_data2
ALTER COLUMN Total DECIMAL(10,2);

SELECT *
FROM ecommerce_sales_data2