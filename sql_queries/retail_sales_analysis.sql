SELECT TOP 10 *
FROM superstore ;

/*how much total revenue did the company
generate ? */
SELECT 
SUM(Sales) AS total_sales
FROM superstore;

-- did the company actually make profit 
SELECT SUM(Profit) AS total_profit
FROM superstore;

-- Which product categories generate most revenue
SELECT
Category,
SUM(Sales) AS total_sales
FROM superstore
GROUP BY Category
ORDER BY total_sales DESC ;

-- which region performs best financially?
SELECT
Region,
SUM(Profit) AS total_profit
FROM superstore
GROUP BY Region
ORDER BY total_profit DESC ;

/* BUSINESS QUESTION --
who are the highest value customers */
SELECT
TOP 10
Customer_Name,
SUM(Sales) AS total_sales
FROM superstore
GROUP BY Customer_Name
ORDER BY total_sales DESC ;


-- WHICH PRODUCTS ARE CAUSING LOSS
SELECT 
Product_Name,
SUM(Profit) AS total_profit
FROM superstore
GROUP BY Product_Name
HAVING SUM(Profit) <0
ORDER BY total_profit;

-- HOW MUCH DISCOUNT COMPANY GIVES ON AVERAGE ?
SELECT
AVG(Discount) AS average_discount
FROM superstore ;

--HOW MANY TOTAL ORDERS EXIST ?
SELECT
COUNT(*) AS total_orders
FROM superstore ;
