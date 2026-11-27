Data Transformer
Data Transformer is a comprehensive SQL project designed to enhance practical knowledge of advanced SQL operations. This project demonstrates how SQL can be used to retrieve, transform, analyze, and manipulate data for reporting and decision-making.The project simulates a Corporate Data Analysis System using three main tables: Customers, Orders, and Employees.It covers essential and advanced SQL concepts, including Joins, Subqueries, Date and String Manipulation Functions, Window Functions, and CASE Expressions.

Queries Implemented:-
The following 17 SQL tasks are completed in this project:
i)Retrieve all orders and customer details using INNER JOIN.
ii)Retrieve all customers and their corresponding orders using LEFT JOIN.
iii)Retrieve all orders and their corresponding customers using RIGHT JOIN.
iv)Retrieve all customers and orders using FULL OUTER JOIN.
v)Find customers whose orders are greater than the average order amount.
vi)Find employees earning above the average salary.
vii)Extract the year and month from OrderDate.
viii)Calculate the difference between two dates.
ix)Format OrderDate into DD-MMM-YYYY format.
x)Concatenate FirstName and LastName to generate full names.
xi)Replace a part of a string using REPLACE().
xii)Convert FirstName into uppercase and lowercase.
xiii)Remove extra spaces from the Email field using TRIM().
xiv)Calculate the running total of TotalAmount for each order.
xv)Rank orders based on TotalAmount using RANK().
xvi)Assign discounts based on order amounts:Above 1000: 10% discount.Above 500: 5% discount.
xvii)Categorize employee salaries into High, Medium, and Low using CASE.

SQL Queries – Explanation
1. INNER JOIN – Retrieve Orders and Customer Details
Combines the Customers and Orders tables using CustomerID. It displays only customers who have placed orders along with their order details.
2. LEFT JOIN – Retrieve All Customers and Their Orders
Displays all customers, including those who have not placed any orders. If a customer has no matching order, the order details will appear as NULL.
3. RIGHT JOIN – Retrieve All Orders and Customer Details
Displays all orders along with their corresponding customer information. It also includes orders even if no matching customer record exists.
4. FULL OUTER JOIN – Retrieve All Customers and Orders
Combines all records from both Customers and Orders tables. It displays matching records as well as unmatched records from both tables.
5. Subquery – Find Customers with Above-Average Orders
Uses a subquery to calculate the average order amount. It retrieves customers whose order amount is greater than the calculated average.
6. Subquery – Find Employees with Above-Average Salary
Calculates the average salary of all employees using a subquery. It displays only employees whose salary is higher than the average salary.
7. Extract Year and Month from OrderDate
Uses date functions to extract the year and month from the OrderDate column. This helps analyze orders based on monthly and yearly transactions.
8. Calculate Difference Between Two Dates
Calculates the number of days between the order date and the current date. It helps determine how much time has passed since an order was placed.
9. Format OrderDate into DD-MMM-YYYY
Converts the OrderDate into a more readable date format. It improves the presentation of dates in reports and outputs.
10. Concatenate FirstName and LastName
Uses the CONCAT() function to combine the first and last names of customers or employees. It displays both names together as a single full name.
11. Replace Part of a String
Uses the REPLACE() function to replace a specific word or character in a string. For example, it replaces 'John' with 'Jonathan'.
12. Convert FirstName into Uppercase and Lowercase
Uses UPPER() and LOWER() functions to change the case of employee or customer names. It converts text into uppercase and lowercase formats.
13. Remove Extra Spaces from Email
Uses the TRIM() function to remove unnecessary spaces from the beginning and end of email addresses. It helps maintain clean and properly formatted data.
14. Calculate Running Total of TotalAmount
Uses the SUM() window function with OVER() to calculate the cumulative total of order amounts. It shows how the total sales amount increases with each order.
15. Rank Orders Based on TotalAmount
Uses the RANK() window function to arrange orders according to their total amount. Orders with higher amounts receive better rankings.
16. Assign Discounts Based on Order Amount
Uses the CASE expression to assign discounts according to order values. Orders above 1000 receive a 10% discount, while orders above 500 receive a 5% discount.
17. Categorize Employee Salaries
Uses the CASE expression to classify employee salaries into High, Medium, and Low categories. It makes salary comparison and employee analysis easier.
