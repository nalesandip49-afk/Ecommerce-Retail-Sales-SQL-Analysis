drop table  if exists retails_sales;
CREATE TABLE retails_sales
(transactions_id INT PRIMARY KEY,
sale_date DATE,
sale_time TIME,
customer_id INT,
gender VARCHAR(15),
age INT,
category VARCHAR(50),
quantiy INT,
price_per_unit NUMERIC(10,2),
cogs NUMERIC(10,2),
total_sale NUMERIC(10,2)
);

SELECT * FROM RETAIL_SALES
LIMIT 10

SELECT COUNT(*) FROM RETAIL_SALES

--  Renaming the table 
alter table retails_sales
rename to retail_sales

--  Renaming quantity column name 
alter table retail_sales
rename column quantiy to quantity

SELECT * FROM RETAIL_SALES


--  View data
SELECT * FROM RETAIL_SALES
limit 10

--  Count total records
select count(*) as total_records
from retail_sales;

--  Check table structure

select 
	column_name,
	data_type
from information_schema.columns
where table_name='retail_sales'

-- Check Unique categories
select distinct(category)
from retail_sales;

--  Date range 
select
	min(sale_date)as first_sale_date,
	max(sale_date)as last_sale_date
from retail_sales;
---------------------------------------------------
--  Data Cleaning 
select * from retails_sales;

--  Checking missing values
select * from retail_sales
where transactions_id is null 
or sale_date is null 
or sale_time is null
or customer_id is null
or gender is null
or age is null
or category is null
or quantity is null
or price_per_unit is null
or cogs is null
or total_sale is null

--  Count null values 
select count (*) from retail_sales
where transactions_id is null 
or sale_date is null 
or sale_time is null
or customer_id is null
or gender is null
or age is null
or category is null
or quantity is null
or price_per_unit is null
or cogs is null
or total_sale is null

--  Remove null values from the table 
delete from retail_sales
where transactions_id is null 
or sale_date is null 
or sale_time is null
or customer_id is null
or gender is null
or age is null
or category is null
or quantity is null
or price_per_unit is null
or cogs is null
or total_sale is null

select count(*) from retail_sales

-- Check the duplicate values
select transactions_id, count(*) as duplicate_value
from retail_sales
group by transactions_id
Having count(*)>1;

--  After cleaning total records 
select count(*) as final_records
from retail_sales;

--  1) Find the total transactions
select count(*) as total_trasnactions 
from retail_sales;
-- 2) Find the total revenue
select sum(total_sale) as total_revenue
from retail_sales;

--  3) Total Unique customers
select count( distinct (customer_id)) as unique_customer 
from retail_sales;

--  4) Total quantity sold
select sum(quantity) as Total_quantity 
from retail_sales;
--  5) Find the highest and lowest trasactions 
select 
	max(total_sale) as Highest_transactions,
	min(total_sale) as lowest_transaction
from retail_sales;

-- 35 Business questions 
--  Level 1: Basic data exploration

-- 1) Review all the records 

select *
from retail_sales;

-- 2) Find the total number of trasactions 
select count(*)  as total_transactions 
from retail_sales;

-- 3) Find all the unique product category
select distinct(category) as unique_categories
from retail_sales;

-- 4) Find the total unique customers
select count( distinct(customer_id)) as unique_customers
from retail_sales;

--  5) Find the min and max customer age
select min(age) as min ,max(age) as max 
from retail_sales;

-- 6) Find the first and the last sale date
select 
	min(sale_date)as first_date , 
	max(sale_date)as last_date
from retail_sales;

-- 7) Find the highest transaction amount 
select max(total_sale) as highest_trasnaction
from retail_sales;

--  8) Find the lowest transaction amount 
select min(total_sale) as lowest_trasnaction
from retail_sales;

-- Level 2: Filtering and sorting
--  9) Find all transactions from the beauty category
select * from retail_sales
where category ='Beauty'

--  10) Find the customer older than 40
select *
from retail_sales
where age > 40;

--  11) Find the transactions where total sales greater than 1000

select * from retail_sales
where total_sale>1000;

-- 12) Find the transactions between two specific dates(2022-11-01) to (2022-11-31)
select * from retail_sales
where sale_date between '2022-11-01' and '2022-11-30';

--  13) Find the top 10 highest transactions 
 select * from retail_sales
 order by total_sale desc
 limit 10;

-- 14) Find the transaction where customers purchased more than 3 items 
select * from retail_sales
where quantity >3;

-- Level 3: Aggeregation and analysis 
-- 15) Find the total revenue 
select sum(total_sale) as total_revenue 
from retail_sales;
-- 16) Find the total revenue by category
select distinct(category) as category, sum(total_sale) as total_revenue
from retail_sales
group by category;

-- 17) Find the number of transactions by gender 
select gender,count(*) as number_transactions 
from retail_sales
group by gender;

-- 18)Find the average sale amount by category
select category, round(avg(total_sale),1) as category_average
from retail_sales
group by category;

--  19) Find the top 5 customers based on total spending
select customer_id,total_sale as Total_Spending from retail_sales
order by total_sale desc
limit 5;
--  20) Find the total profit by category
select category,sum(total_sale-(cogs)) as profit from retail_sales
group by category
order by profit desc

---------------------------------------------------------
--  Level 4: Case when and business analysis.
-- 21) Categorize transaction as high,medium,or low value
-- Rules:
	-- High: 1000 or above
	-- Medium: 500 to 999
	-- Low: Below 500
select transactions_id,total_sale,
case 
	when total_sale >= 1000 then 'High'
	when total_sale>=500  then 'Medium'
	when total_sale<500 then 'Low'
end as Categorization
from retail_sales;

-- 22) Find which age group generate the highest sale
	--  Young: Below 30
	--  Adult 30 to 50
	--  Senior above 50
	
Select 
case 
	when age >50 then 'Senior'
	when age between 30 and 50 then 'Adult'
	when age <30 then 'Young'
end as age_group,
sum(total_sale) as total_sales
from retail_sales
group by age_group


-- 23) Find which time of day generates the highest revenue
	-- Morning: Before 12 PM
	-- Afternoon: 12 PM to before 5 PM
	-- Evening: 5 PM onwards

select 
case 
when sale_time <'12:00:00' then 'Morning'
when sale_time <'17:00:00' then 'Afternoon'
else 'Evening'
end as time_of_day,
count(*) as  transactions_count,
sum(total_sale) as total_revenue
from retail_sales
group by time_of_day
order by total_revenue desc



-- 24) Analyze sales based on order size
	-- Small Order: 1–2 items
	-- Medium Order: 3–4 items
	-- Large Order: 5 or more items

select case
		when quantity >=5 then 'Large Order'
		when quantity between 3 and 4 then 'Medium Order'
		else 'Small Order'
end as order_size,
count(*) as order_count,
sum(total_sale) as total_revenue from retail_sales
group by order_size



-- 25) Identify the most profitable product category
select category,sum(total_sale-cogs) as profit
from retail_sales
group by category
order by profit desc
limit 1

-- BONUS BUSINESS ANALYSIS

-- 26) Find categories with more than 500 transactions
select category , count(*) as transactions
from  retail_sales
group by category
having count(*)>500

-- 27) Find customers whose total spending is greater than ₹5,000

select customer_id, sum(total_sale) as spending
from retail_sales
group by customer_id
having  sum(total_sale)> 5000

-- 28) Find monthly sales performance

--   Option 1
select To_char(sale_date,'Month') as month,sum(total_sale) as total_sale
from retail_sales
group by Month
order by Min(sale_date)

--  Option 2
 select extract( month from sale_date) as month,
 -- To_char(sale_date,'Month') as month,
 sum(total_sale) as total_sale
from retail_sales
group by Month
order by Min(sale_date)

-- 29) Find the average quantity purchased by each gender
 select gender,round(avg(quantity),2)as avg_quantity
 from retail_sales
 group by gender 

-- 30) Find the top 3 highest-selling categories
select category, sum(total_sale) as total_revenue
from retail_sales
group by category
order by total_revenue desc
limit 3

-- 31) Find total revenue generated each year
select extract(year from sale_date) as year, sum(total_sale) as revenue
from retail_sales
group by year

-- 32) Find the most popular category based on quantity sold
select category, sum(quantity) as total_qty 
from retail_sales
group by category
order by total_qty desc
limit 1

-- 33) Find the average profit per transaction by category
select category,round(avg(total_sale-cogs),2) as avg_profit
from retail_sales
group by category
order by avg_profit desc


-- 34) Find transactions where profit is above the average profit
select transactions_id, category,total_sale,cogs,
(total_sale-cogs) as profit
from retail_sales
where (total_sale-cogs) >(select avg(total_sale-cogs) from retail_sales);
 
-- 35) Create a complete sales summary
	-- Total transactions
	select
	count(*) as total_transactions, 
	-- Unique customers
	count(distinct(customer_id)) as unique_customers,
	-- Total quantity
	sum(quantity) as total_quantity,
	-- Total revenue
	sum(total_sale) as total_Sale,
	-- Total profit
	sum(total_sale-cogs) as total_profit,
	-- Average sale
	avg(total_sale) as avg_sale
	from retail_sales