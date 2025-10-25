/* IMPORTANT INSTRUCTIONS FOR LEARNERS
1) DO NOT CHANGE THE ORDER OF COLUMNS.
2) YOUR QUERY SHOULD DISPLAY COLUMNS IN THE SAME ORDER AS MENTIONED IN ALL QUESTIONS.
3) YOU CAN FIND THE ORDER OF COLUMNS IN QUESTION TEMPLATE SECTION OF EACH QUESTION.
4) USE ALIASING AS MENTIONED IN QUESTION TEMPLATE FOR ALL COLUMNS
5) DO NOT CHANGE COLUMN NAMES*/
    use northwind;               
-- Question 1 (Marks: 2)
-- Objective: Retrieve data using basic SELECT statements
-- List the names of all customers in the database.
-- Question Template: Display CustomerName Column

-- Write your SQL solution here
select CustomerName
from customers;
-- Question 2 (Marks: 2)
-- Objective: Apply filtering using the WHERE clause
-- Retrieve the names and prices of all products that cost less than $15.
-- Question Template: Display ProductName Column

-- Write your SQL solution here
select ProductName
from products
where Price < 15;
-- Question 3 (Marks: 2)
-- Objective: Use SELECT to extract multiple fields
-- Display all employees first and last names.
-- Question Template: Display FirstName, LastName Columns

-- Write your SQL solution here
select FirstName,LastName
from employees;
-- Question 4 (Marks: 2)
-- Objective: Filter data using a function on date values
-- List all orders placed in the year 1997.
-- Question Template: Display OrderID, OrderDate Columns

-- Write your SQL solution here
select OrderID,OrderDate
from orders
where year(OrderDate) = 1997;
-- Question 5 (Marks: 2)
-- Objective: Apply numeric filters
-- List all products that have a price greater than $50.
-- Question Template: Display ProductName, Price Column

-- Write your SQL solution here
select ProductName,Price
from products
where Price > 50;

-- Question 6 (Marks: 3)
-- Objective: Perform multi-table JOIN operations
-- Show the names of customers and the names of the employees who handled their orders.
-- Question Template: Display CustomerName, FirstName, LastName Columns
 
-- Write your SQL solution here
select a.CustomerName,c.FirstName,c.LastName
from customers a
join orders b
on a.CustomerID = b.CustomerID
join employees c 
on b.EmployeeID = c.EmployeeID;
-- Question 7 (Marks: 3)
-- Objective: Use GROUP BY for aggregation
-- List each country along with the number of customers from that country.
-- Question Template: Display Country, CustomerCount Columns

-- Write your SQL solution here
select Country,count(CustomerID) as CustomerCount
from customers
group by Country;
-- Question 8 (Marks: 3)
-- Objective: Group data by a foreign key relationship and apply aggregation
-- Find the average price of products grouped by category.
-- Question Template: Display CategoryName, AvgPrice Columns

-- Write your SQL solution here
select c.CategoryName,avg(p.Price) as AvgPrice
from categories c 
join products p 
on c.CategoryID = p.CategoryID
group by 1;
-- Question 9 (Marks: 3)
-- Objective: Use aggregation to count records per group
-- Show the number of orders handled by each employee.
-- Question Template: Display EmployeeID, OrderCount Columns

-- Write your SQL solution here
select emp.EmployeeID,count(o.orderID) as OrderCount
from employees emp
left join orders o 
on emp.EmployeeID = o.EmployeeID
group by 1;
-- Question 10 (Marks: 3)
-- Objective: Filter results using values from a joined table
-- List the names of products supplied by "Exotic Liquids".
-- Question Template: Display ProductName Column

-- Write your SQL solution here
select p.ProductName
from products p
join suppliers s 
on p.SupplierID = s.SupplierID
where s.SupplierName = 'Exotic Liquids';

-- Question 11 (Marks: 5)
-- Objective: Rank records using aggregation and sort
-- List the top 3 most ordered products (by quantity).
-- Question Template: Display ProductID, TotalOrdered Columns

-- Write your SQL solution here
select p.ProductID,sum(o.Quantity) as TotalOrdered
from orderdetails o 
join products p 
on o.ProductID = p.ProductID
group by 1
order by TotalOrdered desc
limit 3;
-- Question 12 (Marks: 5)
-- Objective: Use GROUP BY and HAVING to filter on aggregates
-- Find customers who have placed orders worth more than $10,000 in total.
-- Question Template: Display CustomerName, TotalSpent Columns

-- Write your SQL solution here
select c.CustomerName,sum(p.Price * od.Quantity) as TotalSpent
from customers c
join orders o on c.CustomerID = o.CustomerID
join orderDetails od on o.OrderID = od.OrderID
join products p on od.ProductID = p.ProductID
group by c.CustomerName
having TotalSpent > 10000;
-- Question 13 (Marks: 5)
-- Objective: Aggregate and filter at the order level
-- Display order IDs and total order value for orders that exceed $2,000 in value.
-- Question Template: Display OrderID, OrderValue Columns

-- Write your SQL solution here
select o.OrderId,sum(p.Price*od.Quantity) as OrderValue
from orders o
join orderdetails od
on o.OrderID = od.OrderID
join products p 
on od.ProductID = p.ProductId
group by 1
having OrderValue > 2000;
-- Question 14 (Marks: 5)
-- Objective: Use subqueries in HAVING clause
-- Find the name(s) of the customer(s) who placed the largest single order (by value).
-- Question Template: Display CustomerName, OrderID, TotalValue Column

-- Write your SQL solution here
select c.CustomerName,o.OrderID,sum(p.Price*od.Quantity) as TotalValue
from customers c
join orders o
on c.CustomerID = o.CustomerID
join orderdetails od
on o.OrderID = od.OrderID
join products p 
on p.ProductID = od.ProductID
group by 1,2
having TotalValue = (select max(TOD)
from ( select sum(pr.Price*ord.Quantity) as TOD
from orderdetails ord 
join products pr
on pr.ProductID = ord.ProductID
group by ord.OrderId) as ordertotal
);
-- Question 15 (Marks: 5)
-- Objective: Identify records using NOT IN with subquery
-- Get a list of products that have never been ordered.
-- Question Template: Display ProductName Columns

-- Write your SQL solution here
select ProductName
from products
where ProductId not in (select distinct(ProductId) from orderdetails);

