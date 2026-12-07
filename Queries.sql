-- 1. CREATE TABLE

DROP TABLE IF EXISTS retail_sales;

CREATE TABLE retail_sales
(
	transaction_id INT PRIMARY KEY,
	sale_date DATE,
	sale_time TIME,
	customer_id INT,
	gender VARCHAR(15),
	age INT,
	category VARCHAR(15),
	price_per_unit FLOAT,
	quantity INT,
	cogs FLOAT,
	total_sale FLOAT
);

--	 2.DATA CLEANING
-- - Check records containing NULL values

SELECT * FROM retail_sales
	WHERE total_sale is NULL
		OR price_per_unit is NULL
		OR quantity is NULL
		OR cogs is NULL
		OR total_sale is NULL

-- Replace M with Male and F with Female

SELECT DISTINCT gender 
FROM retail_sales;

UPDATE retail_sales
SET gender='Male' 
WHERE gender='M';

UPDATE retail_sales
SET gender='Female' 
WHERE gender='F';

-- Verify cleaned data

SELECT * FROM retail_sales

-- 3. DATA ANALYSIS & BUSINESS QUESTIONS
-- Q1. Retrieve all columns for sales made on November 5, 2022.
		
SELECT * FROM retail_sales
	WHERE Sale_date = '2022-11-05';

-- Q2. Retrieve all transactions where the category is
-- - Clothing, quantity sold is greater than 10,
-- - and the transaction occurred in November 2022.

SELECT * FROM retail_sales
	WHERE Category = 'Clothing' 
	AND quantity>2
	AND sale_date>='2022-11-01'
	AND sale_date<='2022-11-30'

-- Q3. Calculate total sales krevenue and the total number of transactions for each product category.

SELECT DISTINCT category 
FROM retail_sales;

SELECT category,
	SUM(total_sale),
	Count(transaction_id)
	FROM retail_sales
	Group BY category;

-- Q4. Find the average age of customers who purchased
-- products from the Beauty category.

SELECT
	ROUND(AVG(age),2) as AVG_Customer_Age
	From retail_sales
	WHERE Category='Beauty';

-- Q5. Retrieve all transactions where total sales
-- exceeded 1000.

SELECT * FROM retail_sales
WHERE TOTAL_SALE > 1000;

-- Q6. Calculate the total number of transactions
-- made by each gender in each product category.

SELECT 
	gender, category,
	COUNT(transaction_id) as Total_Transaction
		FROM retail_sales
		GROUP BY gender, category

-- Q7. Calculate total monthly sales for each year
-- and identify the best-selling month in each year

WITH Monthly_Sales as (
	SELECT 
		Extract(YEAR from sale_date) as YEAR,
		Extract(Month from sale_date) as MONTH,
		SUM(total_sale) as total_sales,
		RANK() OVER( Partition by Extract (YEAR from sale_date) ORdER BY SUM(total_sale) DESC
					) as rnk
					FROM retail_sales
					Group by 1,2
					)
					SELECT * FROM
					monthly_sales
					Where rnk=1

-- - Q8. Identify the top 5 customers based on
-- - their highest total sales.

SElECT
	customer_id,
	SUM(total_sale) as total_sales
	FROM retail_sales
	GROUP BY customer_id
	ORDER BY total_sales DESC limit 5

-- - Q9. Calculate the number of unique customers
-- - who purchased products from each category.

SELECT 
	category,
	COUNT(DISTINCT customer_id) as unique_id
	FROM retail_sales
	GROUP BY category

-- Q10. Categorize transactions into Morning, Afternoon,
-- and Evening shifts and count the orders in each shift.
-- Morning: Before 12:00 PM
-- Afternoon: 12:00 PM to before 600 PM
-- Evening: 6:00 PM onward

WITH hourly_sales AS (
    SELECT
        *,
        CASE
            WHEN sale_time < '12:00:00' THEN 'Morning'
            WHEN sale_time BETWEEN '12:00:00' AND '18:00:00' THEN 'Afternoon'
            ELSE 'Evening'
        END AS shift
    FROM retail_sales
)
SELECT
    shift,
    COUNT(*) AS total_orders
FROM hourly_sales
GROUP BY shift
ORDER BY total_orders DESC;
