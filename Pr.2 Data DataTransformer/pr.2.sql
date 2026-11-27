create database  DataTransformer;

use  DataTransformer;

--- 1. Customer table ---
create table Customers(
 customer_id INT primary key,
 first_name varchar(50),
 last_name varchar(50),
 email varchar(100),
 RegistrationDate DATE
);

INSERT INTO Customers VALUES
(101, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
(201, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02');

insert into customers value
(301, 'Rahul', 'Gandhi', 'rahulgandhi@gmail.com','2021-11-21'),
(401, 'Priyansh', 'Patel', 'priyanshpatel@gmail.com','2021-1-1'),
(501,'Sahil','dolakiya', 'sahildolakiya@gmail.com','2021-1-2'),
(601, 'Rudra', 'Kalal', 'rudrakalal@gmail.com','2022-9-2'),
(701, 'Pujan', 'Jamaliya', 'pujanjamaliya@gmail.com','2025-9-7'),
(801, 'Darshil', 'Chill', 'darshilchill@gmail.com','2021-2-5');

select * from customers;


--- 2. Orders table ---
CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Order_Date DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID)
);

dROP TABLE orders;
set sql_safe_updates=0;


INSERT INTO Orders (Order_ID, Customer_ID, Order_Date, TotalAmount) VALUES
(101, 101, '2023-07-01', 150.50),
(102, 201, '2023-07-03', 200.75);

insert into orders value
(103, 301, '2024-05-11', 111.11),
(104, 401, '2024-07-01', 150.00),
(105, 501, '2025-01-09', 189.50),
(106, 601, '2022-09-01', 190.10),
(107, 701, '2022-04-04', 110.80),
(108, 801, '2024-08-08', 121.50);

select * from Orders;



-- 3. Employees Table
CREATE TABLE Employees (
    Employee_ID int,
    First_Name VARCHAR(50),
    Last_Name VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);
drop table employees;
INSERT INTO Employees VALUES
(101, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(201, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00);


insert into employees values
(301, 'Jon', 'tea', 'HR', '2022-06-20', 80000.00),
(401, 'Jonny', 'don', 'Sales', '2023-01-20', 95000.00),
(501, 'jane', 'hopper', 'HR', '2021-04-22', 51000.00),
(601, 'will', 'byers', 'Automation', '2021-06-21', 95000.00),
(701, 'mike', 'wheeler', 'Sales', '2021-07-20', 65000.00),
(201, 'dustin', 'henderson', 'Admin', '2021-07-24', 39000.00);

Select * from employees;

------ Queries ------

-- 1.

select *
from customers
inner join orders
on customers.customer_id = orders.customer_id;

-- 2.

select *
from customers
left join orders
on customers.customer_id = orders.customer_id;

-- 3.

SELECT *
from Customers
right join Orders
on Customers.customer_id = orders.customer_id;

-- 4.

SELECT *
FROM Customers
LEFT JOIN Orders
ON Customers.Customer_ID = Orders.Customer_ID

UNION

SELECT *
FROM Customers
RIGHT JOIN Orders
ON Customers.Customer_ID = Orders.Customer_ID;


-- 5.
Select *
from orders
where totalamount>(
	select avg(totalamount)
    from orders
);

-- 6. 

select *
from employees
where salary >(
   select avg(salary)
   from employees
);


-- 7.

select 
    order_id,
    year(order_date) as orderyear,
    month(order_date) as ordermonth
from orders;    


-- 8.

SELECT DATEDIFF(order_date, '2026-11-26') AS days_difference from orders;

-- 9.

select
 customer_id,
 date_format( RegistrationDate, '%d-%m-%y') as formatteddate
 from customers;
 
-- 10.
SELECT *,
    CONCAT(first_name, ' ', last_name) AS full_name
FROM customers;

-- 11.
select *,
        replace(first_name, 'John', 'Jonathan' )AS newname
from customers;

-- 12.
DESCRIBE employees;
SELECT
    UPPER(First_Name) AS UpperName,
    LOWER(Last_Name) AS LowerName
FROM employees;

-- 13.
SELECT 
TRIM(Email) AS CleanEmail
FROM customers;

-- 14.

SELECT *,
Order_ID,
TotalAmount,
SUM(TotalAmount) OVER (ORDER BY Order_ID) AS RunningTotal
FROM Orders;
-- 15.
SELECT *,
Order_ID,
TotalAmount,
RANK() OVER (ORDER BY TotalAmount DESC) AS OrderRank
FROM Orders;
  
-- 16.
select *,
order_id,
TotalAmount,
case
    when TotalAmount > 150 then '10% off'
    when TotalAmount > 100 then '5% off'
    else 'no discount'
 end as discount
 from orders;
 
 -- 17.
SELECT *,
CASE
    WHEN Salary > 80000 THEN 'High'
    WHEN Salary > 50000 THEN 'Medium'
    ELSE 'Low'
END AS Salary
FROM employees;
