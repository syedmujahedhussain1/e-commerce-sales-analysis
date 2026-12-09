create database ecommerce_sales_Analysis_project;
use ecommerce_sales_Analysis_project;

CREATE TABLE sales (
  order_id VARCHAR(20) PRIMARY KEY,
  order_date DATE,
  customer_id VARCHAR(20),
  seller_id VARCHAR(20),
  product_name VARCHAR(50),
  category VARCHAR(30),
  quantity INT,
  unit_price DECIMAL(10,2),
  discount_pct INT,
  sales_amount DECIMAL(12,2),
  cost_amount DECIMAL(12,2),
  profit DECIMAL(12,2),
  region VARCHAR(20),
  city VARCHAR(30),
  payment_method VARCHAR(30),
  sales_channel VARCHAR(20),
  order_status VARCHAR(20)
);

select * from sales;

select count(*) as total_rows from sales;

select count(*) as orders,round(sum(sales_amount),1) as sales,round(sum(profit),2) as profit
from sales;

select round(sum(profit)/sum(sales_amount)*100,2) as profit_margin
from sales;

select category , sum(sales_amount) as sales_category
from sales
group by category;

select product_name,sum(quantity) as top_5_selling
from sales
group by product_name
order by top_5_selling desc
limit 5;

select region , sum(sales_amount) as sales
from sales
group by region
order by sales desc
limit 5;

select city,round(sum(sales_amount),2) as sales
from sales
group by city
order by sales desc
limit 5;

select * from sales;

select payment_method,count(payment_method) as use_most
from sales
group by payment_method
order by use_most desc
limit 5;

select date_format(order_date,'%y-%m')as month,round(sum(sales_amount),2) as sales
from sales
group by month
order by month asc;

select order_status,count(*) as orders 
from sales 
group by order_status
order by orders desc ;

select sales_channel,round(sum(sales_amount),2) as sales_amount
from sales 
group by sales_channel 
order by sales_amount desc;
