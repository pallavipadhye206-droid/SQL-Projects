create database Bankingdb;
use Bankingdb;
show databases;
create table customers(
customer_id int primary key,
firstname varchar(50) not null,
lastname varchar(50) not null,
phone int unique,
email varchar(100),
occupation varchar(50),
salary decimal(5,2));
desc customers;
drop table customers;
#Alter
alter table customers add column creation_date date not null;
alter table customers drop column occupation;
alter table customers modify column salary decimal(7,2);

create table accounts(
accountID int primary key,
account_type varchar(100),
balance decimal(7,2),
customer_id int, foreign key(customer_id) references customers(customer_id));
alter table accounts add constraint fk_accounts foreign key(customer_id) references customers(customer_id);
desc accounts;

create table loans1(
loans1ID int primary key,
loanamount decimal(10,2),
interestrate decimal(5,2));

select * from loans;
drop table loans;
drop table loans1;

create table loans(
loanID int,
 loanamount decimal (7,2),
 loan_type varchar (20),
 interestrate decimal (5,2),
 start_date date,
 end_date date,
 gender varchar(10));
 
INSERT INTO loans(loanID, loanamount, loan_type, interestrate, start_date, end_date, gender)
VALUES(101, 50000.00, 'Home Loan', 7.50, '2026-01-01', '2036-01-01', 'Female'),
(102, 80000.00, 'Car Loan', 8.25, '2026-02-15', '2031-02-15', 'Male'),
(103, 90000.00, 'Personal Loan', 12.00, '2026-03-10', '2029-03-10', 'Female'),
(104, 75000.00, 'Education Loan', 6.75, '2026-04-01', '2030-04-01', 'Other'),
(105, 65000.00, 'Business Loan', 9.50, '2026-05-20', '2036-05-20', 'Male');
 


show tables;
desc loans;


create table branches(
branch_id int,
branch_name varchar(50),
branch_address varchar(50),
city varchar(15));
select * from branches;

create table transactions(
transaction_id int,
transaction_date date,
amount decimal(10,2),
transaction_type varchar(20));
alter table transactions add column loan_type varchar (20);
alter table transactions drop column loan_type;
alter table transactions add column customer_id int;




select * from customers;
select * from transactions;

insert into customers(customer_id, firstname, lastname, email, salary, creation_date) 
values (101, "Pallavi", "Manerikar", "pal_123@gmail.com", 20000.00, "2026-07-21"), 
(102, "Shikha", "Singh", "shikhs213@gmail.com", 50000.00, "2026-07-22");
insert into customers(customer_id, firstname, lastname, email, salary, creation_date)
values(104, "Saurav", "Hansada", "Saurav123@gmail.com", 30000.00, "2026-07-23");
insert into customers(customer_id, firstname, lastname,email,salary,creation_date)
values(105, "Jainish", "Jain", "Jainish123@gmail.com", 22000.00,"2026-07-021");
delete from customers where customer_id = 105;
alter table customers modify column phone varchar(50);
delete from customers where customer_id = 104;
insert into customers(customer_id, firstname, lastname, email, phone, salary, creation_date)
values( 104, "Saurav", "Hansada", "Saurav123@gmail.com", "9930993012", "30000.00", "2026-07-23");
insert into customers(customer_id, firstname, lastname, email, phone, salary, creation_date)
values(105, "Alia", "Bhat", "Alia123@gmail.com", "9833301234", 50000.00, "2026-07-23");
insert into customers(customer_id, firstname, lastname, email, phone, salary, creation_date)
values(106, "Deepika", "Padukon", "Deepika123@gmail.com", "9923123720", 65000.00, "2026-07-20");
insert into customers(customer_id, firstname, lastname, email, phone, salary, creation_date)
values(107, "Priyanka", "Chopra", "Priyanka123@gmail.com", "9877325325", 75000.00, "2026-07-19");
insert into customers(customer_id, firstname, lastname, email, phone, salary, creation_date)
values(108, "Mrunal", "Seth", "Mrunal123@gmail.com", "9960993302", 70000.00, "2026-07-18");
insert into customers(customer_id, firstname, lastname, email, phone, salary, creation_date)
Values(109, "Sharvari", "Wagh", "Sharwari123@gmail.com", "7730235789", 60000.00, "2026-07-15");
insert into customers(customer_id, firstname, lastname, email, phone, salary, creation_date)
Values(110, "Madhuri", "Dixit", "Madhuri123@gmail.com", "8766345678", 85000.00, "2026-07-12");


insert into accounts(accountID, account_type, balance, customer_id)
values(00121, "Saving_Account", 10000.00,101),(00122, "Saving_Account", 20000.00, 102);
insert into accounts(accountID, account_type, balance, customer_id)
Values(00123, "Current_Account", 50000.00,103),(00124, "Salary_Account", 30000.00, 104);
insert into accounts(accountID, account_type, balance, customer_id)
values(00125, "FD_Account", 35000.00,105),(00126, "RD_Account", 20000.00, 106), (00127, "Salary_Account", 45000.00, 107), (00128, "Saving_Account", 25000.00, 108), (00129, "RD_Account", 25000.00, 109), (00130, "FD_Account", 37000.00, 110); 

insert into loans(loanID, loanamount, interestrate, start_date, end_date,gender)
values(111, "20000.00", "235.25", "2025-01-01", "2025-06-30", "male");
insert into loans(loanID, loanamount, interestrate, start_date, end_date,gender)
values(112, "21000.00", "237.75", "2025-01-02", "2025-07-01", "male");
insert into loans(loanID, loanamount, interestrate, start_date, end_date,gender)
values(113, "22000.00", "239.65", "2025-01-03", "2025-07-02", "male"), (114, "23000.00", "240.50", "2025-01-04", "2025-07-03", "male");
insert into loans(loanID, loanamount, interestrate, start_date, end_date,gender)
values(115, "25000.00", "242.55", "2025-01-05", "2025-07-04", "female"), (116, "26000.00", "245.55", "2025-01-06", "2025-07-05", "female"), (117, "27000.00", "249.55", "2025-01-07", "2025-07-06", "female");
insert into loans(loanID, loanamount, interestrate, start_date, end_date,gender)
values(118, "28000.00", "250.95", "2025-06-01", "2025-12-31", "male"), (119, "29000.00", "252.75", "2025-06-02", "2026-01-01", "male"), (120, "30000.00", "300.25", "2025-06-03", "2026-01-02", "male");


insert into transactions(transaction_id, transaction_date, amount, transaction_type)
values(170121, "2026-07-01", 70000.00, "NEFT");
insert into transactions(transaction_id, transaction_date, amount, transaction_type)
values(170122, "2026-07-02", 90000.00, "RTGS"), (170123, "2026-07-03", 50000.00, "Cash Deposit"),
(170124, "2026-07-04", 57000, "Net Banking");
insert into transactions(transaction_id, transaction_date, amount, transaction_type)
values(170125, "2026-07-05", 50000.00, "Cash Withdrawal"), (170126, "2026-07-06", 40000.00, "UPI"),
(170127, "2026-07-07", 57000, "Net Banking");
insert into transactions(transaction_id, transaction_date, amount, transaction_type)
values(170128, "2026-07-08", 35000.00, "Card"), (170129, "2026-07-09", 20000.00, "Cheque Desposit"),
(170130, "2026-07-10", 25000, "DD");

insert into branches(branch_id, branch_name, branch_address, city)
values(0071231, "bandra", "3rd lane linking road", "Mumbai");
insert into branches(branch_id, branch_name, branch_address, city)
values(0071232, "churchgate", "opp to curchgate station", "Mumbai");
insert into branches(branch_id, branch_name, branch_address, city)
values(0071233, "shivajinagar", "simla office chowk", "Pune"), (0071234, "majestic", "kanakpura road", "Bangalore"),
(0071235, "dadar", "siddhivayak Road", "Mumbai"), (0071236, "deccan", "law college road", "Pune"),
(0071237, "panchvati", "nashik Road", "Nashik"), (0071238, "andheri", "kalina university road", "Mumbai"),
(0071239, "charni road", "bhai jivanji lane", "Mumbai"), (0071240, "grant road", "j.s.s. road", "Mumbai");


#Update
update accounts set balance = 30000.00 where accountID= 00121;
set sql_safe_updates=0;


update customers set lastname= "Padhye" where customer_id = "101";
desc customers;
Select * from customers;
update customers set lastname = "Manerikar" where customer_id = "101";
update customers set phone = "9867673032" where customer_id = "103";
update customers set email = "Disha123@gmail.com" where customer_id = "103";
update customers set phone = "9604123414" where customer_id = 101;
update customers set phone = "9939994832" where customer_id = 102;
update customers set email = "-" where customer_id = 109;
update transactions set customer_id = 101 where transaction_id = 170121;
set sql_safe_updates=0;
update transactions set customer_id = 102 where transaction_id = 170122;
update transactions set customer_id = 103 where transaction_id = 170123;
update transactions set customer_id = 104 where transaction_id = 170124;
update transactions set customer_id = 105 where transaction_id = 170125;
update transactions set customer_id = 106 where transaction_id = 170126;
update transactions set customer_id = 107 where transaction_id = 170127;
update transactions set customer_id = 108 where transaction_id = 170128;
update transactions set customer_id = 109 where transaction_id = 170129;
update transactions set customer_id = 110 where transaction_id = 170130;

insert into transactions(transactionID, transactiondate, amount, transactiontype,creation_date)
values (100010101011, 2026-07-15, 50000.00, "NEFT" "2026-07-22");
select * from customers;
select * from accounts;
select * from branches;
select * from transactions;
select * from loans;


insert into customers (customer_id, firstname, lastname, phone, salary, creation_date)
values (103, "Disha", "Hardikar", "9003030235", 20000.00, "2026-07-24");
alter table customers modify column phone varchar(50);


#DELETE
delete from customers where customer_id = 103;
delete from customers;
set sql_safe_updates = 0;
delete from accounts;

#Truncate
truncate table accounts;
truncate table branches;

#DQL
select * from customers;
select phone from customers where customer_id = 103;
select firstname, phone from customers where customer_id = 103;
select firstname, lastname, email from customers where customer_id = 105;

select * from customers;
select firstname, email from customers where customer_id = 101;

select * from accounts;
select * from loans;
select loanamount from loans where loanID = 112;
select loan_type from loans where loanID=101;
select account_type from accounts where accountID = 00121;
select accountID,balance from accounts where balance > 10000.00;
select loanID, loanamount from loans where loanamount < 25000;
select max(balance) from accounts;
select max(loanamount) from loans;
select avg(amount) from transactions;
select min(amount) from transactions;
select balance from accounts order by balance;
select amount from transactions order by amount;
select amount from transactions order by amount desc;
select amount from transactions order by amount asc;
select loanamount from loans order by loanamount;
select balance from accounts order by balance desc;
select balance from accounts order by balance desc limit 1;
select amount from transactions order by amount desc limit 3;
select amount from transactions order by amount asc limit 2;
select balance from accounts order by balance desc limit 1 offset 1;
select salary from customers order by salary asc limit 2 offset 3;
select salary from customers order by salary desc limit 3 offset 2;
select * from customers;
select balance from accounts order by balance desc limit 1 offset 2;
select balance from accounts order by balance asc;

select loanID, interestrate from loans where interestrate > 250;
select max(amount) from transactions;
select amount from transactions order by amount desc limit 1;
select min(amount) from transactions;
select amount from transactions order by amount limit 1;
select sum(amount) from transactions;
select count(transaction_type) from transactions;
select avg(amount) from transactions;
select max(loanamount) from loans;
select loanamount from loans order by loanamount limit 1;
select loanamount from loans order by loanamount desc limit 1;
select min(loanamount) from loans;

#Group By
select * from accounts;
select max(balance), account_type from accounts group by account_type;
select account_type from accounts group by account_type;
select distinct account_type from accounts;

#Like Operator with variations
select * from customers;
select firstname from customers where firstname like "s%";
select lastname from customers where lastname like "%a";
select email from customers where email like "d%";
select phone from customers where phone like"8%";
select phone from customers where phone like "%9";
select lastname, phone, email from customers where lastname like "%da%";
select lastname, phone, email from customers where lastname like "__g%";
select account_type, accountID from accounts where account_type like "%ry%";

#Logical Operator 
select customer_id, firstname from customers where salary > 60000;
select customer_id, firstname from customers where salary > 60000 and creation_date > "2026-07-17";
select customer_id, firstname from customers where salary > 60000 or creation_date > "2026-07-17";
select transaction_id transaction_type from transactions where amount > 25000 and transaction_date > "2026-07-03" and transaction_type = "Net Banking";
select accountID, balance, account_type from accounts where balance > 40000 and account_type != "Current_Account";

select transaction_id, transaction_type amount from transactions where amount between 20000 and 30000;
select * from transactions;
select account_type, customer_id from accounts where balance between 30000 and 40000;
select accountID, balance from accounts 
where account_type in ("Saving_Account", "RD_Account", "FD_Account");

select * from accounts;
select * from transactions;
select * from customers;

#Having
select max(balance), account_type from accounts group by account_type
having max(balance) > 30000;
select max(amount), transaction_type from transactions group by transaction_type
having max(amount) > 20000;

select firstname, lastname, ifnull(email, "not available") from customers;

update customers set phone = "-" where customer_id = 106;
select firstname, lastname, ifnull(phone, "not available") from customers;

update customers set phone = null where firstname = "Pallavi";
set sql_safe_updates = 0;

#Inbuild Fuctions in SQL
select upper("Pallavi");
select upper(firstname), upper(lastname) from customers;
select lower(firstname), lower(lastname) from customers;
select concat(firstname, " ", lastname) from customers;
select left(phone,4) from customers;
select right(lastname,4) from customers;
#Combining the functions
select concat(upper (firstname), " ", upper(lastname)) from customers;
select upper(concat(firstname, " ", lastname)) from customers;
select lower(concat(firstname, " ", lastname)) from customers;

#Math Functions
select 10+2, 6-4, 4*8, 8/2, 9%2;
select * from accounts;
update accounts set balance= balance+20000 where customer_ID = 104;
update accounts set balance= balance-1000 where accountID = 121;
select round(235.7569);
select truncate(235.7500,2);
select ceil (777.656), floor(777.656);
select power(4,4), sqrt(64), abs(-222);
select mod(11,2);
select mod(9,2);

#Date Functions
select now();
select current_date();
select sysdate();
select * from customers;

select year(creation_date) from customers;
select month(creation_date) from customers;
select monthname(creation_date) from customers;
select day(creation_date) from customers;
select dayname(creation_date) from customers;
select dayname(now());
select hour(now());
select minute(now());
select second(now());

#Find Oldest Customer
Select customer_id, datediff(now(), creation_date) as duration from customers order by duration desc limit 1;

#Dateadd
Select customer_id, date_add(creation_date, interval 6 month) as half_year from customers;
Select customer_id, date_add(creation_date, interval 1 year) as one_year from customers;

#Window Functions
#rank
Select accountid, balance, rank() over (order by balance) as ranking from accounts;
Select accountid, balance, account_type, rank() over (partition by account_type order by balance desc) 
as ranking from accounts;
select transaction_id, amount, transaction_type, rank() over (partition by transaction_date 
order by amount desc) ranking from transactions;
select transaction_id, amount, transaction_type, rank() over (order by amount desc) ranking 
from transactions;
select transaction_id, amount, transaction_type, dense_rank() over (order by amount desc) ranking 
from transactions;
select customer_id, salary, firstname, dense_rank() over (order by sSalary desc) ranking from customers;
select customer_id, salary, firstname, percent_rank() over (order by salary desc) ranking from customers;
select customer_id, salary, firstname, percent_rank() over (order by salary) ranking from customers;
select customer_id, salary, firstname, row_number() over (order by salary) ranking from customers;
select transaction_id, amount, transaction_type, dense_rank() over (partition by transaction_type 
order by amount desc) ranking from transactions;
select transaction_id, amount, lead(amount) over (order by amount) as leading_balance from transactions;
select transaction_id, amount, lag(amount) over (order by amount) as lagging_balance from transactions;

#Running Total
select transaction_id, amount, sum(amount) over (order by amount) as running_total from transactions;
select transaction_id, amount, avg(amount) over (order by amount) as running_avg from transactions;

select *from branches;

#V VIP Concept Joins
select c.customer_id, c.firstname, c.lastname, a.accountID, a.balance from customers c join 
accounts a on c.customer_id= a.customer_id;
select c.customer_id, c.firstname, c.lastname, a.accountID, a.balance from customers c inner join 
accounts a on c.customer_id= a.customer_id;
select c.customer_id, c.firstname, a.accountID, a.balance from customers c right join accounts a
on c.customer_id = a.customer_id;

select c.customer_id, c.firstname, a.accountID, a.balance from customers c left join accounts a
on c.customer_id = a.customer_id;

select c.customer_id, c.firstname, a.accountID, a.balance from customers c right join accounts a
on c.customer_id = a.customer_id
union
select c.customer_id, c.firstname, a.accountID, a.balance from customers c left join accounts a
on c.customer_id = a.customer_id;

select c.customer_id, c.firstname, a.accountID, a.balance from customers c cross join accounts a
on c.customer_id = a.customer_id;

#Cross Joins
select c.customer_id, c.firstname, t.transaction_ID, t.transaction_date from customers c cross join transactions t;
select c.customer_id, c.firstname, t.transaction_ID, t.transaction_date from customers c cross join transactions t on 
c.customer_id= t.customer_id;

select c.customer_id, c.firstname, t.transaction_ID, t.transaction_date from customers c cross join transactions t on 
c.customer_id= t.customer_id;
select c.customer_id, c.firstname, t.transaction_ID, t.transaction_date from customers c join transactions t;


#Subquery
#account details of customer who have balance more than average
Select * from accounts where balance > 50000;
select * from accounts where balance> (select avg(balance) from accounts);

#Customers and accounts details of customers who have balance more than average
select c.*, a.accountID, a.balance from customers c join accounts a on c.customer_id=a.customer_id
where balance >(select avg(balance) from accounts);
select* from customers;

# Transaction Details of transactions where amount is more than average amount
select * from transactions where amount>(select avg(amount) from transactions);

select * from customers where customer_id in (select customer_id from accounts where balance>
(select avg(balance) from accounts));

(select customer_id  from accounts where balance>
(select avg(balance) from accounts));

#conditional command
select balance, if(balance>20000, "Maintained", "Not Maintained") as mainataince from accounts;
select if(balance>20000, "Maintained", "Not Maintained") as mainataince from accounts; #without balance

Select * from Loans;
select loanID, loanamount,
case
     when loanamount>75000 then "Premium Loan Amount"
     when loanamount>65000 then "Standard Loan Amount"
     else "Average Loan Amount"
     end
     as loan_type from loans;
     
     alter table branches add column customer_id int;
     select * from branches;
     select * from transactions;
     
     update branches set customer_id = 101 where branch_ID = 71233;
     set sql_safe_updates = 0;
     update branches set customer_id = 102 where branch_ID = 71234;
     update branches set customer_id = 103 where branch_ID = 71235;
     update branches set customer_id = 104 where branch_ID = 71236;
     update branches set customer_id = 105 where branch_ID = 71237;
     update branches set customer_id = 106 where branch_ID = 71238;
     update branches set customer_id = 107 where branch_ID = 71239;
     update branches set customer_id = 108 where branch_ID = 71240;
     
     select b.customer_id, b.branch_name, b.city, t.amount, t.transaction_id from branches b inner join 
transactions t on b.customer_id= t.customer_id;

create view High_Balance_Accounts as
select accountID, account_type, balance, Customer_id from accounts where balance > 20000;
Select * from high_balance_accounts;

create or replace view High_Balance_Accounts as
select a.accountID, a.account_type, a.balance, a.Customer_id,
t.transaction_id, t.transaction_date, t.transaction_type, t.amount from accounts a inner join transactions t on
a.customer_id = t.customer_id where a.balance > 20000;

Create view Transaction_Type as
select transaction_id, transaction_date, amount, transaction_type, customer_id from transactions where transaction_type = "UPI";
Select * from Transaction_Type;

create or replace view High_Balance_Accounts as
select a.accountID, a.account_type, a.balance, a.Customer_id,
t.transaction_id, t.transaction_date, t.transaction_type, t.amount from accounts a inner join transactions t on
a.customer_id = t.customer_id where a.balance > 20000;

Select * from high_balance_accounts;

Select accountID, account_type, balance, Customer_id, transaction_id, transaction_date, transaction_type, amount
from high_balance_accounts order by balance DESC;



     