Create database TineyToesBabyProductsdb;
use TineyToesBabyProductsdb;
Create Table Products(
Product_Id int primary key,
Product_Name varchar(50),
Category varchar(20),
Price decimal(7,2),
Stock_Quantity int);

Create Table Customers(
Customer_ID int primary key,
Product_ID int,
Customer_Name varchar(20),
Email_Id varchar(20),
Contact_No int unique,
City varchar(20),
State varchar(20), foreign key (Product_Id) 
references Products(Product_Id));

Create Table Orders(
Order_Id int primary key,
Product_id int,
Customer_Id int,
Order_Date date,
Quantity int,
Total_Amount Decimal(7,2),
Order_Details varchar(20), foreign key(Customer_Id) references Customers(Customer_Id));
Alter table orders drop column order_details;
Alter table orders add column Order_Status varchar(20);
Alter table orders drop column category;
Alter table orders add column Product_Name varchar(50);

Create table Transactions(
Product_Id int,
Transaction_Id int,
Payment_Mode varchar(15),
Amount decimal(7,2),
Customer_Id int,
Order_Id int,
Foreign key(Customer_Id) references Customers(Customer_Id),
Foreign key(Order_Id) references Orders(Order_Id));

Select * from transactions;
Alter table transactions drop column Product_Id;

Create table Suppliers(
Supplier_Id int,
Product_Id int,
Supplier_Name varchar(20),
QTY_Of_Order_Delivery int,
Amount decimal(7,2),
Contact_No varchar(20) unique,
City Varchar(20),
State Varchar(20),
Foreign Key (Product_Id) references Products(Product_Id));

Alter table customers drop column contact_No;
select * from customers;
Alter table customers add column Contact_No varchar(20);

INSERT INTO Products (Product_Id, Product_Name, Category, Price, Stock_Quantity) 
VALUES(101, 'Baby Diapers Pack (50)', 'Diapers', 450.00, 200),
(102, 'Baby Stroller', 'Gear', 5500.00, 25),
(103, 'Feeding Bottle Set (3)', 'Feeding', 750.00, 100),
(104, 'Baby Crib', 'Furniture', 8500.00, 10),
(105, 'Baby Wipes (100)', 'Hygiene', 250.00, 300),
(106, 'Baby Shampoo (200ml)', 'Care', 180.00, 150),
(107, 'Baby Blanket', 'Clothing', 600.00, 75),
(108, 'Pacifier Set (2)', 'Feeding', 120.00, 200),
(109, 'Baby Carrier', 'Gear', 3200.00, 40),
(110, 'Baby Lotion (400ml)', 'Care', 350.00, 120);

INSERT INTO Customers (Customer_Id, Product_Id, Customer_Name, Email_Id, Contact_No, City, State) 
VALUES(201, 101, 'Aarti Sharma', 'aarti@gmail.com', '9876543210', 'Mumbai', 'Maharashtra'),
(202, 102, 'Neha Verma', 'neha@yahoo.com', '9123456780', 'Pune', 'Maharashtra'),
(203, 103, 'Priya Nair', 'priya@gmail.com', '9988776655', 'Bengaluru', 'Karnataka'),
(204, 104, 'Kavita Joshi', 'kavita@gmail.com', '9765432109', 'Delhi', 'Delhi'),
(205, 105, 'Sneha Patil', 'sneha@gmail.com', '9812345678', 'Nagpur', 'Maharashtra'),
(206, 106, 'Ritika Mehta', 'ritika@gmail.com', '9955664433', 'Ahmedabad', 'Gujarat'),
(207, 107, 'Pooja Singh', 'pooja@gmail.com', '9090909090', 'Lucknow', 'Uttar Pradesh'),
(208, 108, 'Anjali Deshmukh', 'anjali@gmail.com', '9321654789', 'Aurangabad', 'Maharashtra'),
(209, 109, 'Rahul Kapoor', 'rahul@gmail.com', '9876501234', 'Chennai', 'Tamil Nadu'),
(210, 110, 'Amit Malhotra', 'amit@gmail.com', '9123409876', 'Jaipur', 'Rajasthan');
set sql_safe_updates=0;
delete from customers;
Select * from Customers;
alter table customers add column Gender Varchar(10);
UPDATE Customers SET Gender = 'Female' WHERE Customer_Id = 201;
drop table transactions;

UPDATE Customers SET Gender = 'Female' WHERE Customer_Id = 202;
UPDATE Customers SET Gender = 'Female' WHERE Customer_Id = 203;
UPDATE Customers SET Gender = 'Female' WHERE Customer_Id = 204;
UPDATE Customers SET Gender = 'Female' WHERE Customer_Id = 205;
UPDATE Customers SET Gender = 'Female' WHERE Customer_Id = 206;
UPDATE Customers SET Gender = 'Female' WHERE Customer_Id = 207;
UPDATE Customers SET Gender = 'Female' WHERE Customer_Id = 208;
UPDATE Customers SET Gender = 'Male'   WHERE Customer_Id = 209;
UPDATE Customers SET Gender = 'Male'   WHERE Customer_Id = 210;

INSERT INTO Orders (Order_Id, Product_Id, Customer_Id, Order_Date, Quantity, Total_Amount, Order_Status) 
VALUES(301, 101, 201, '2026-08-01', 2, 900.00, 'Shipped'),
(302, 102, 202, '2026-08-02', 1, 5500.00, 'Processing'),
(303, 103, 203, '2026-08-02', 1, 750.00, 'Delivered'),
(304, 104, 204, '2026-08-03', 1, 8500.00, 'Shipped'),
(305, 105, 205, '2026-08-03', 3, 750.00, 'Delivered'),
(306, 106, 206, '2026-08-04', 2, 360.00, 'Processing'),
(307, 107, 207, '2026-08-04', 1, 600.00, 'Delivered'),
(308, 108, 208, '2026-08-05', 2, 240.00, 'Shipped'),
(309, 109, 209, '2026-08-05', 1, 3200.00, 'Processing'),
(310, 110, 210, '2026-08-06', 1, 350.00, 'Delivered');
truncate table orders;
set sql_safe_updates=0;
truncate table orders;
Delete from orders;
drop table orders;
Select * from orders;
UPDATE Orders SET Product_Name = 'Baby Diapers Pack' WHERE Order_Id = 301;
UPDATE Orders SET Product_Name = 'Baby Stroller' WHERE Order_Id = 302;
UPDATE Orders SET Product_Name = 'Baby Crib' WHERE Order_Id = 304;
UPDATE Orders SET Product_Name = 'Baby Shampoo' WHERE Order_Id = 306;
UPDATE Orders SET Product_Name = 'Baby Blanket' WHERE Order_Id = 307;
UPDATE Orders SET Product_Name = 'Baby Carrier' WHERE Order_Id = 309;
UPDATE Orders SET Product_Name = 'Baby Lotion' WHERE Order_Id = 310;


alter table transactions drop column Product_Id;
set sql_safe_updates=0;
alter table transactions drop column Product_Id;

INSERT INTO Transactions (Product_Id, Transaction_Id, Payment_Mode, Amount, Customer_Id, Order_Id)
VALUES
(101, 401, 'UPI',          1200, 201, 301),
(102, 402, 'Credit Card',   850, 202, 302),
(103, 403, 'Cash',          NULL, 203, 303),         
(104, 404, NULL,           2400, 204, 304),           
(105, 405, 'Net Banking',  1750, 205, 305),
(106, 406, 'UPI',           NULL, 206, 306),          
(107, 407, 'Cash',          300, 207, 307),
(108, 408, 'Credit Card',  4500, 208, 308),
(109, 409, 'Debit Card',   NULL, 209, 309),          
(110, 410, 'UPI',          1250, 210, 310);


INSERT INTO Suppliers (Supplier_Id, Product_Id, Supplier_Name, QTY_Of_Order_Delivery, Amount, Contact_No, City, State) 
VALUES(501, 101, 'TinyCare', 200, 90000.00, '9876543210', 'Mumbai', 'Maharashtra'),
(502, 102, 'HappyBaby', 25, 95000.00, '9123456780', 'Pune', 'Maharashtra'),
(503, 103, 'LittleNest', 100, 75000.00, '9988776655', 'Bengaluru', 'Karnataka'),
(504, 104, 'CradleWorld', 10, 85000.00, '9765432109', 'Delhi', 'Delhi'),
(505, 105, 'PureHygiene', 300, 75000.00, '9812345678', 'Nagpur', 'Maharashtra'),
(506, 106, 'GentleCare', 150, 27000.00, '9955664433', 'Ahmedabad', 'Gujarat'),
(507, 107, 'SoftTouch', 75, 45000.00, '9090909090', 'Lucknow', 'Uttar Pradesh'),
(508, 108, 'BabyJoy', 200, 24000.00, '9321654789', 'Aurangabad', 'Maharashtra'),
(509, 109, 'SafeRide', 40, 95000.00, '9876501234', 'Chennai', 'Tamil Nadu'),
(510, 110, 'TenderSkin', 120, 42000.00, '9123409876', 'Jaipur', 'Rajasthan');

Select * from Suppliers;
Select * from orders;
Select * from Transactions;
Select * from customers;
Delete from transactions where Order_Id in(303, 305,308);
INSERT INTO Transactions(Transaction_Id, Payment_Mode, Customer_Id, Order_Id) 
VALUES(403, 'Cash', 203, 303),
(405, 'Net Banking', 205, 305),
(408, 'Credit Card', 208, 308);
alter table transactions add column Amount decimal(7,2);
Select * from Suppliers;
UPDATE Suppliers SET Supplier_Name = 'TinyCare' WHERE Supplier_Id = 503;
UPDATE Suppliers SET Supplier_Name = 'SoftTouch' WHERE Supplier_Id = 510;
UPDATE Suppliers SET Supplier_Name = 'GentleCare' WHERE Supplier_Id = 507;

#QUERIES EXECUTIONS
#List all orders from orders table sort by alphabetically from Total_amout:
select Order_ID, Order_Date, Total_Amount from orders order by Total_Amount desc;

#Display The Order ID From Order Tables Whose Order Status Is Shipped, Arranged In The Descending Order Of Total_amount
select Order_ID, order_Date, Total_Amount, Order_Status from orders where Order_Status = "Shipped" order by Total_Amount desc;

#Display orders from order table which product names system could not updated due to technical glitch
Select order_id, Order_date, total_amount, order_status, Product_Name from orders where Product_Name is null order by Order_Id;

# Display highest amount of amount by payment mode
Select max(Amount) Payment_Mode from Transactions group by Payment_Mode;
Select * from transactions;
Select * from suppliers;
#Display Highest Amount From Transactions By Amount: 
SELECT Payment_Mode, MAX(Amount) AS Max_Amount FROM Transactions GROUP BY Payment_Mode;

#Find the supplier names from suppliers table whose amount is greater than 80000
select max(amount), Supplier_name from suppliers group by Supplier_Name
having max(amount) > 80000;
#Display the Customer_name, Order_id, city and Total_amount For All Customers Who Have Placed an Order
SELECT o.Order_Id, c.Customer_Name, c.City, o.Total_Amount FROM Customers c INNER JOIN Orders o ON c.Customer_Id = o.Customer_Id;

SELECT o.Order_Id, c.Customer_Name, c.City, o.Total_Amount FROM Customers c Right JOIN Orders o ON c.Customer_Id = o.Customer_Id;

#Show the Customer_Name, Order_Id, and Quantity for customers who ordered more than 1 items.
SELECT c.Customer_Name, o.Order_Id, o.Quantity FROM Customers c Left JOIN Orders o ON 
sc.Customer_Id = o.Customer_Id WHERE o.Quantity > 1;

#Display the Customer_name For all customers who have placed an order.
SELECT O.Order_id, c.Customer_name, C.City, O.Total_amount from Customers C 
Inner Join Orders O ON C.Customer_id= O.Customer_id;

#Show the Customer_Name, Order_Id, and quantity for customers who ordered more than 2 items.
SELECT C.Customer_name, O.Order_id, O.Quantity from Customers C Left Join Orders O ON C.Customer_id = O.Customer_id where 
O.Quantity > 1;

#Display all the suppliers along with their product details : 
Select S.Supplier_id, S.Supplier_name, P.Product_id,P.Product_name, P.Category, P.Price,P.Stock_quantity,
s.Amount from suppliers s right join products p on s.Product_Id= P.Product_id;

#Display the maximum amount from orders table
Select Order_Id, Product_Name, Total_Amount from Orders where Total_Amount = (Select max(total_amount) from orders);

#Find the customers (Customer_Id) who placed orders with a quantity greater than the minimum quantity in the table
SELECT Customer_Id, Order_Id, Quantity from Orders where Quantity > (SELECT min(Quantity) from Orders);

#Rank suppliers based on the amount they supplied
Select Supplier_id, Supplier_name, Amount, rank() OVER (ORDER BY Amount DESC) AS Amount_Rank FROM Suppliers;

#Display suppliers ranked by Amount, but show ties with the same rank
Select Supplier_name, City, Amount, DENSE_RANK() OVER (ORDER BY Amount DESC) AS Dens_rank FROM Suppliers;

#Find the customer names along witSh  their city, state whose contact number last digit is 9
Select Contact_no, Customer_name, City, State, Contact_noFromCustomers Where Contact_no Like "%9";


#Find the email id whose first name starts with A:
Select Email_id,  Customer_name, City, State From Customers Where Email_id Like "A%";

#Find products that belong to the categories Feeding, Care, Diapers and Have Price > 300 : 
Select Product_name, Category, Price FROM Products where Category IN ('Feeding', 'Care', 'Diapers') AND Price > 300;

#Show the first 3 suppliers with the lowest amounts
select Amount, Supplier_Name, City, State from suppliers order by Amount asc limit 3;

#Display The Price, Product_name expensive products and then show the next 5 products and Category of products, 
#Sorted By highest Price First, But skip the top 2 most 
Select PRICE, Product_name, Category From Products Order By Price Desc Limit 5 Offset 2;























































