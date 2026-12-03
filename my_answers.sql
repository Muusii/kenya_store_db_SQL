-- ============================================================
-- SQL Basics Practice Project — Kenya Online Store (PostgreSQL)
-- Write your query for each question below its comment.
--
-- Before you start: create the tables and import the data using
-- schema.sql, then write your answers here.
-- ============================================================

set search_path to kenya_online_store;
-- Q1: Select the full_name and county of all customers.

select 
	full_name,
	county
from customers;

-- Q2: List all customers from Nairobi.
--trying  to practice case in the naming incase it was a larger data set I can't scroll to confirm.
select *
from customers 
where county ilike 'Nairobi'
or county ilike 'NRB';


-- Q3: Show all orders with an amount greater than 5000, highest first.

select * from orders
where amount > 5000
order by amount desc;

-- Q4: Show the 5 largest orders (order_id, product, amount).

select 
	order_id,
	product,
	amount
from orders o 
order by amount desc 
limit 5;

/*What if I use CTE and windows and dense rank func to get the top 5 largest orders
without leaving the ties*/

with largest as (
	select 
		order_id,
		product,
		amount,
		dense_rank() over(
			order by amount desc	
		) as rnk
	from orders
)
select 
	order_id,
	product,
	amount,
	rnk
from largest
where rnk <=5
order by rnk;

-- Q5: List all orders with status 'Completed' paid by 'M-Pesa'.

select * from orders o 
where status = 'Completed'
and payment_method = 'M-Pesa';

-- Q6: How many DISTINCT counties do the customers come from?

select 
	count(distinct county) as No_of_Counties
from customers;

-- Q7: How many orders are in the orders table in total?

select 
	count(order_id) as total_orders
from orders;

-- Q8: What is the TOTAL revenue (sum of amount) across all orders?

select 
	sum(amount) as total_revenue
from orders;

--to check revenue for successfull orders only
select 
	sum(amount) as total_revenue
from orders
where status = 'Completed';

-- Q9: What is the AVERAGE order amount? Round it to 2 decimal places.

select 
	round(avg(amount),2) as average
from orders;

-- Q10: Count the number of orders for EACH payment method.

select 
	payment_method,
	count(*) as orders_per_paymentmethod
from orders o 
group by o.payment_method 
order by orders_per_paymentmethod desc; 

-- Q11: Count the number of customers in EACH county, most first.

select 
	county,
	count(*) as No_of_customers
from customers 
group by county 
order by No_of_customers desc;

-- Q12: What is the TOTAL amount of orders for EACH status?

select 
	status,
	sum(amount) as total_amt_of_orders
from orders
group by status 
order by total_amt_of_orders desc;
	
	
-- Q13: Which counties have MORE THAN 10 customers? (use HAVING)

select 
	county,
	count(*) as customerss
from customers
group by county
having count(*) > 10
order by customerss desc;


-- Q14: Show each order's order_id, product, amount, and the customer's
--      full_name and county. (JOIN orders to customers)

select 
	o.order_id,
	o.product,
	o.amount,
	c.full_name,
	c.county
from orders o
inner join customers c
	on o.customer_id = c.customer_id; 

-- Q15: What is the TOTAL amount spent by each customer? Show the
--      customer's name and their total, highest spender first.

--inner join could work better to show any customer with atleast one order
select
	c.full_name,
	sum(o.amount) as total_amount
from customers c
inner join orders o
	on o.customer_id=c.customer_id 
where status = 'Completed'
group by c.customer_id, c.full_name 
order by total_amount desc;