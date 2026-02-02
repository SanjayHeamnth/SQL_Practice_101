SELECT * FROM practice101.orders;
-- 1. Calculate Total Purchase Amount of All Orders
select sum(purch_amt)as sum
from orders;
-- 2. Calculate Average Purchase Amount of All Orders
select avg(purch_amt)as avarage_purch_amt
from orders;
-- 3. Count the Number of Unique Salespeople
select count(distinct(salesman_id)) as number_of_sale_person
from orders;
-- 4. Count the Number of Customers
select count(distinct(customer_id)) as Number_of_Customers
from orders;
-- Find Maximum Purchase Amount
select max(purch_amt) as max
from orders;
-- Find Minimum Purchase Amount
select min(purch_amt) as min
from orders;
-- Find Highest Purchase Amount Ordered by Each Customer
select max(purch_amt), customer_id
from orders
group by customer_id ;
-- Highest Purchase by Customer on Date
select max(purch_amt), customer_id, ord_date
from orders
group by customer_id, ord_date ;