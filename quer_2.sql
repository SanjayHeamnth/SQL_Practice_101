-- SQL Data Manipulation Language 
-- Write a SQL query to insert a single record into a table.
insert into staff (Employee_id, Namess, age, Salary)
values (1,'sanjay',27,35000);

-- Write a SQL query to update a single record in a table based on a specific condition.
update staff
set Salary = 50000
where Employee_id = 1;

-- Write a SQL query to update multiple records in a table based on a specific condition.
update staff
set Salary = Salary*1.10
where age>30;

-- Write a SQL query to delete a single record from a table based on a specific condition.
delete from	 staff
where Employee_id = 1;

-- Write a SQL query to insert a record into a table with default values for unspecified columns.
INSERT INTO staff (Employee_ID, Namess)
VALUES (5, 'Charlie Davis'); 

-- Write a SQL query to update records in a table using a subquery to determine the condition.



