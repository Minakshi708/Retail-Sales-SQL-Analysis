Create database retail_sales;
USE retail_sales;

-- Data Exploration AND Clean

SET SQL_SAFE_UPDATES = 0;

SELECT * FROM SALES;
SELECT Count(*) from sales;
SELECT count(distinct(customer_id)) from sales;
SELECT distinct category from sales;

SELECT * FROM sales
WHERE 
    sale_date IS NULL OR sale_time IS NULL OR customer_id IS NULL OR 
    gender IS NULL OR age IS NULL OR category IS NULL OR 
	quantiy is null or price_per_unit IS NULL OR cogs IS NULL;

DELETE FROM sales
WHERE 
    sale_date IS NULL OR sale_time IS NULL OR customer_id IS NULL OR 
    gender IS NULL OR age IS NULL OR category IS NULL OR 
	quantiy is null or price_per_unit IS NULL OR cogs IS NULL;
    

# Data Analysis and finding

 -- Write a SQL query to retrieve all columns for sales made on '2022-11-05:
 SELECT * FROM SALES 
 WHERE sale_date = 2022-11-05;
 
-- Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is less than 4 in the month of nov-2023:

SELECT * FROM sales 
WHERE 
	category = "Clothing" AND quantiy < 4 AND year(sale_date) = 2023 AND Month(sale_date) = 11;
    
-- Write a SQL query to calculate the total sales (total_sale) for each category.:

SELECT category, sum(total_sale) from sales 
Group by category;

-- Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.:

SELECT Category , Round(AVG(total_sale),2) from sales 
where category = "Beauty";

-- Write a SQL query to find all transactions where the total_sale is greater than 1000.:

SELECT * FROM SALES 
where total_sale > 1000;

-- Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.:

Select category, gender, count(*)
from sales 
group by 
	category,
    gender
order by 1;


-- Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
SELECT years, months, avg_sales
from 
	(SELECT 
		year(sale_date) as years , 
		month(sale_date) as months, 
		avg(total_sale) as avg_sales,
		RANK() OVER(PARTITION BY year(sale_date) ORDER BY AVG(total_sale) DESC) as ranks
	from sales
	group by 
		1,
		2) t
where ranks = 1;

 -- Write a SQL query to find the top 5 customers based on the highest total sales 
 select customer_id, sum(total_sale)  total_sales from sales 
 group by customer_id
 order by total_sales DESC
 LIMIT 5;
 
 
 -- Write a SQL query to find the number of unique customers who purchased items from each category.:
 
 SELECT category, count(Distinct(customer_id)) as customer_counts from sales
 group by category;
 
 -- Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17):
 
 WITH hourly_sale
AS
(
SELECT *,
    CASE
        WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END as shift
FROM sales
)
SELECT 
    shift,
    COUNT(*) as total_orders    
FROM hourly_sale
GROUP BY shift
 



