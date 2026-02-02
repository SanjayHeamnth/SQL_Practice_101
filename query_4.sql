-- UNIon
--  From the following tables, write a SQL query to find all salespeople and customers located in the city of London.
select salesman_id as id , name
from salesman
where city = 'London'
union
(select customer_id, cust_name
from customers
where city = 'London'
);

-- From the following tables, write a SQL query to find distinct salespeople and their cities. Return salesperson ID and city.
select distinct(name), city
from salesman
union
select name, city
from salesman;

-- From the following table, create a view for those salespeople who belong to the city of New York. 
create view new_york
as select *
from salesman
where city = 'New York';

-- From the following table, create a view for all salespersons. Return salesperson ID, name, and city.  
create view salespersons
as select 
		salesman_id,
        name,
        city
from salesman;

-- Write a SQL statement to display specific columns such as names and commissions for all salespeople.  
select
	name,
    commission
from salesman;

-- Write a query to display the columns in a specific order, such as order date, salesman ID, order number, and purchase amount for all orders. 
select * 
from orders
order by ord_date asc;

-- write a SQL query to find the salespeople and customers who live in the same city. Return customer name, salesperson name and salesperson city.
select 
	salesman.name,
    salesman.city,
    customers.cust_name
from salesman inner join customers
	on salesman.city = customers.city;
    
--  write a SQL query to locate all the customers and the salesperson who works for them. Return customer name, and salesperson name.
select 
	salesman.name,
    customers.cust_name
from salesman, customers
where salesman.city = customers.city;

-- write a SQL query to find the details of those salespeople who come from the 'Paris' City or 'Rome' City. Return salesman_id, name, city, commission.
select
	name,
    salesman_id,
    city,
    commission
from salesman
where city like 'Paris' OR city = 'Rome';

--   write a SQL query to find the details of those salespeople who live in cities other than Paris and Rome. Return salesman_id, name, city, commission.  
select
	name,
    salesman_id,
    city,
    commission
from salesman
where city != 'Paris' OR city = 'Rome';
   
-- write a SQL query to determine the number of customers who received at least one grade for their activity.  
select count(grade)
from customers
where grade is not null;


--  write a SQL query to find the maximum purchase amount.
select max(purch_amt) as total_amt
from orders;

-- write a SQL query to select all the salespeople. Return salesman_id, name, city, commission with the percent sign (%).
select 
	salesman_id,
    name,
    city,
    '%',
    commission*100 as commision
from salesman;

--  write a SQL query to find the number of orders booked for each day. Return the result in a format like "For 2001-10-10 there are 15 orders".". 
select 
	'For',
    ord_date,
    'there are',
    count(ord_no),
    'orders'
from orders
group by ord_date;

-- write a SQL query to find customers whose grade is 200. Return customer_id, cust_name, city, grade, salesman_id.  
select
	customer_id, 
	cust_name, 
	city, grade, 
	salesman_id
from customers
where grade = 200;

-- write a SQL query to find orders that are delivered by a salesperson with ID. 5001. Return ord_no, ord_date, purch_amt.
select 
	ord_no,
	ord_date, 
	purch_amt
from orders
where salesman_id = 5001;
	

