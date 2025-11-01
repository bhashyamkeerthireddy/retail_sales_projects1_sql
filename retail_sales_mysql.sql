create database Retail_Sales_Analysis_utf ;
use Retail_Sales_Analysis_utf;
show databases;
select * from 
RetailSalesAnalysis_utf ; 
select * from RetailSalesAnalysis_utf
where  sale_date is null or sale_time is null or customer_id is null or gender is null or age is null or category is null or quantiy is null 
or price_per_unit is null or cogs is null or total_sale is null;

SELECT COUNT(*) as total_sale FROM RetailSalesAnalysis_utf;
select  count( distinct customer_id) as total_sales from RetailSalesAnalysis_utf;
-- Data Analysis & Business Key Problems & Answers

-- My Analysis & Findings
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

 # Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
 select * from RetailSalesAnalysis_utf;
 select * from RetailSalesAnalysis_utf
 where sale_date='2022-11-05';
 
 -#  Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and 
 # the quantity sold is more than 10 in the month of Nov-2022
 select * from RetailSalesAnalysis_utf
 where 
( category ='Clothing' 
 and quantiy >=4) 
 and (sale_date between '2022-11-01'and '2022-11-30' );
 
SELECT 
  *
FROM RetailSalesAnalysis_utf
WHERE 
    category = 'Clothing'
    AND 
     DATE_FORMAT(sale_date, '%Y-%m') = '2022-11'
    AND
    quantiy >= 4;
     # Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
     SELECT 
  *
FROM RetailSalesAnalysis_utf;
select category,sum(total_sale) as total_sale from RetailSalesAnalysis_utf
group by 
category;
# -- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.

select avg(age) as avg_age from RetailSalesAnalysis_utf
where category = 'Beauty';

#- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
 SELECT 
  *
FROM RetailSalesAnalysis_utf
where total_sale >1000;

-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category
select  gender, count(gender) as total_transactions,category 
from RetailSalesAnalysis_utf
group by 
gender,category
ORDER BY category;

SELECT 
    category,
    gender,
    COUNT(*) as total_trans
FROM RetailSalesAnalysis_utf
GROUP 
    BY 
    category,
    gender
ORDER BY category;
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
SELECT 
  *
FROM RetailSalesAnalysis_utf;
select avg(total_sale) as avg_sales ,DATE_FORMAT(sale_date, '%Y-%m') as each_month
from  RetailSalesAnalysis_utf
group by 
DATE_FORMAT(sale_date, '%Y-%m')
order by avg_sales desc
;



SELECT 
    year,
    month,
    avg_sale
FROM 
(    
    SELECT 
        EXTRACT(YEAR FROM sale_date) AS year,
        EXTRACT(MONTH FROM sale_date) AS month,
        AVG(total_sale) AS avg_sale,
        RANK() OVER (
            PARTITION BY EXTRACT(YEAR FROM sale_date)
            ORDER BY AVG(total_sale) DESC
        ) AS rank_
    FROM RetailSalesAnalysis_utf
    GROUP BY 1, 2
) AS t1
WHERE rank_ = 1;











 
 