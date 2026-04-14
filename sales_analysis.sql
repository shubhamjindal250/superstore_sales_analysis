USE superstore_sales;
CREATE TABLE sales_data (
    Row_ID INT,
    Order_ID VARCHAR(50),
    Order_Date VARCHAR(20),
    Ship_Date VARCHAR(20),
    Ship_Mode VARCHAR(50),
    Customer_ID VARCHAR(50),
    Customer_Name VARCHAR(100),
    Segment VARCHAR(50),
    Country VARCHAR(50),
    City VARCHAR(50),
    State VARCHAR(50),
    Postal_Code VARCHAR(20),
    Region VARCHAR(50),
    Product_ID VARCHAR(50),
    Category VARCHAR(50),
    Sub_Category VARCHAR(50),
    Product_Name TEXT,
    Sales DOUBLE,
    Quantity INT,
    Discount DOUBLE,
    Profit DOUBLE
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/superstore_data.csv'
INTO TABLE sales_data
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

SELECT * FROM sales_data;
SELECT *
FROM sales_data
WHERE 
    Sales IS NULL OR
    Profit IS NULL OR
    Quantity IS NULL;
    
SELECT 
    `Order_ID`, `Product_ID`, COUNT(*) AS count
FROM sales_data
GROUP BY `Order_ID`, `Product_ID`
HAVING count > 1;

DESCRIBE sales_data;
ALTER TABLE sales_data
ADD order_date_new DATE;
UPDATE sales_data
SET order_date_new = 
CASE 
    WHEN `Order_Date` LIKE '%/%' 
        THEN STR_TO_DATE(`Order_Date`, '%m/%d/%Y')
    WHEN `Order_Date` LIKE '%-%' 
        THEN STR_TO_DATE(`Order_Date`, '%d-%m-%Y')
END;

ALTER TABLE sales_data
ADD ship_date_new DATE;
UPDATE sales_data
SET ship_date_new = 
CASE 
    WHEN `Ship_Date` LIKE '%/%' 
        THEN STR_TO_DATE(`Ship_Date`, '%m/%d/%Y')
    WHEN `Ship_Date` LIKE '%-%' 
        THEN STR_TO_DATE(`Ship_Date`, '%d-%m-%Y')
END;

ALTER TABLE sales_data
DROP COLUMN Order_Date;

ALTER TABLE sales_data
DROP COLUMN Ship_Date;

ALTER TABLE sales_data
MODIFY COLUMN order_date_new DATE AFTER Order_ID;

ALTER TABLE sales_data
MODIFY COLUMN ship_date_new DATE AFTER order_date_new;

SELECT * FROM sales_data;

ALTER TABLE sales_data
ADD profit_margin FLOAT;
UPDATE sales_data
SET profit_margin = Profit / Sales;

ALTER TABLE sales_data
ADD delivery_days INT;
UPDATE sales_data
SET delivery_days = DATEDIFF(`ship_date_new`, `order_date_new`);

SELECT * FROM sales_data WHERE delivery_days<0;

ALTER TABLE sales_data
ADD invalid_delivery BOOLEAN;
UPDATE sales_data
SET invalid_delivery = 
    CASE 
        WHEN delivery_days < 0 THEN 1
        ELSE 0
    END;

SELECT * FROM sales_data;

ALTER TABLE sales_data
ADD clean_delivery_days INT;

UPDATE sales_data
SET clean_delivery_days = 
    CASE 
        WHEN invalid_delivery = 0 
        THEN DATEDIFF(`ship_date_new`, `order_date_new`)
        ELSE NULL
    END;
    
ALTER TABLE sales_data DROP COLUMN delivery_days;

SELECT COUNT(*) FROM sales_data;
SELECT * FROM sales_data;


SELECT *
INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/sales_cleaned.xlsx'
FIELDS TERMINATED BY '|'
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
FROM sales_data;

DESCRIBE sales_data;

ALTER TABLE sales_data 
MODIFY COLUMN Postal_Code int;

ALTER TABLE sales_data
MODIFY COLUMN Sales float;

SELECT Row_ID FROM sales_data WHERE Sales REGEXP "^[0-9]+$"
