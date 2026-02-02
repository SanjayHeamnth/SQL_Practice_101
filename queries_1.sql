-- Write a SQL query to create a table with specific columns and constraints.
create table empp(
	Employee_id int primary key,
    Namess varchar (100) not null,
    age int check (age>0),
    Salary decimal(5,2)
);
-- Write a SQL query to add a new column to an existing table.
alter table empp
add Department varchar(50);
-- Write a SQL query to change the data type of an existing column in a table.
alter table empp
modify Salary int;
-- Write a SQL query to remove a column from an existing table.
alter table empp
drop Department;
-- Write a SQL query to add a unique constraint to a column in an existing table
alter table empp
add constraint uc_name unique  (Namess);
-- Write a SQL query to create a foreign key relationship between two tables.
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY, 
    DepartmentName VARCHAR(50) );
    
alter table empp
add department_id int,
add constraint FK_department foreign key(department_id) references Departments(DepartmentID);

-- Write a SQL query to permanently delete a table and all its data.
drop table Departments;

-- Write a SQL query to remove all rows from a table while retaining its structure.
truncate table empp;

--  Write a SQL query to create an index on a column to improve query performance.
create index inde_name on empp(Employee_id);

-- Write a SQL query to remove an index from a table.
drop index inde_name on empp;

-- Write a SQL query to rename an existing table.
alter table empp rename to staff;

-- Write a SQL query to assign a default value to a column in an existing table.
alter table staff 
alter column Salary set default 0;

-- Write a SQL query to remove a constraint from an existing table.
alter table staff
drop constraint uc_name;