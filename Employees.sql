
------1.	Create a table named "Employees" with columns for ID (integer), Name (varchar), and Salary (decimal).
create table Employees (
ID int,
Name varchar(250),
Salary decimal(9,2)
)
GO
------2.	Add a new column named "Department" to the "Employees" table with data type varchar(50).
alter table Employees add Department varchar(100)
GO
------3.	Remove the "Salary" column from the "Employees" table.
alter table Employees drop column Salary
GO
------4.	Rename the "Department" column in the "Employees" table to "DeptName".
exec sp_rename 'Employees.Department', 'DeptName', 'column'
GO
------5.	Create a new table called "Projects" with columns for ProjectID (integer) and ProjectName (varchar).
create table Projects (
ProjectID int,
ProjectName varchar(150)
)
GO
------6.	Add a primary key constraint to the "Employees" table for the "ID" column.

alter table Employees alter column ID int not null
alter table Employees add constraint pk_Emp_ID primary key (ID)
GO

------7.	Create a foreign key relationship between the "Employees" table (referencing "ID") and the "Projects" table 
--------    (referencing "ProjectID").

alter table Projects alter column ProjectID int not null
alter table Projects add constraint pk_proj_projID primary key (ProjectID)
alter table Employees add projID int
alter table Employees add constraint FK_Employees_Projects foreign key (projID) references Projects(ProjectID)
alter table Projects add EmpID int 
alter table Projects add constraint FK_Projects_Employees foreign key (EmpID) references Employees(ID)
GO
------8.	Remove the foreign key relationship between "Employees" and "Projects."
alter table Employees drop constraint FK_Employees_Projects
alter table Projects drop constraint FK_Projects_Employees
GO
------9.	Add a unique constraint to the "Name" column in the "Employees" table.
alter table Employees add constraint UQ_Employees_Name unique (name)
GO
------10.	Create a table named "Customers" with columns for CustomerID (integer), FirstName (varchar), LastName (varchar),
--------    and Email (varchar), and Status (varchar).
create table Customers (
CustomerID int,
FirstName varchar(60),
LastName varchar(60),
Email varchar(250),
Status varchar(8)
)
GO
------11.	Add a unique constraint to the combination of "FirstName" and "LastName" columns in the "Customers" table.
alter table Customers add constraint UQ_Customers_FName_LName unique (FirstName,LastName)
GO
------12.	Add a default value of 'Active' for the "Status" column in the "Customers" table, where the default value 
--------    should be applied when a new record is inserted.
alter table Customers add constraint DF_Customer_Status default 'Active' for Status
GO
------13.	Create a table named "Orders" with columns for OrderID (integer), CustomerID (integer), OrderDate (datetime),
--------    and TotalAmount (decimal).
create table Orders (
OrderID int,
CustomerID int,
OrderDate datetime,
TotalAmount decimal(10,2)
)
GO
------14.	Add a check constraint to the "TotalAmount" column in the "Orders" table to ensure that it is greater than zero.
alter table Orders add constraint chk_OrdersTotalAmount check (TotalAmount>0)
GO
------15.	Create a schema named "Sales" and move the "Orders" table into this schema.
create schema Sales 
GO
alter schema Sales transfer dbo.Orders
GO
------16.	Rename the "Orders" table to "SalesOrders."
exec sp_rename 'Sales.Orders', 'SalesOrders'
GO