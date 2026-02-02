SELECT * FROM practice101.customers;
--  Count Customers with at Least One Grade
select count(cust_name) as count
from customers
where grade is not null;
-- Find Highest Customer Grade in Each City
select city, max(grade)
from customers
group by city;


