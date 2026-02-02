-- write a SQL query to find the salesperson and customer who reside in the same city. Return Salesman, cust_name and city.
select salesman.name as Salesmen , customers.cust_name, customers.city
FROM salesman
INNER JOIN customers
ON salesman.city = customers.city;

-- From the following tables write a SQL query to find those orders where the order amount exists between 500 and 2000. Return ord_no, purch_amt, cust_name, city.
select 
	orders.ord_no,
    orders.purch_amt as order_amt,
    customers.cust_name,
    customers.city
from 
	orders
    inner join 
	customers
    on orders.customer_id = customers.customer_id
where orders.purch_amt between 500 and 2000;

-- From the following tables write a SQL query to find the salesperson(s) and the customer(s) he represents. Return Customer Name, city, Salesman, commission.
select 
	customers.cust_name,
    customers.city,
    salesman.name,
    salesman.commission
from
	customers
    inner join
    salesman
    on customers.salesman_id = salesman.salesman_id;

-- From the following tables write a SQL query to find salespeople who received commissions of more than 12 percent from the company. 
-- Return Customer Name, customer city, Salesman, commission. 
select 
	customers.cust_name,
    customers.city,
    salesman.name,
    salesman.commission
from
	customers
    inner join
    salesman
    on customers.salesman_id = salesman.salesman_id
where salesman.commission> 0.12;
