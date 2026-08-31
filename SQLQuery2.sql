/*
create table data(
personID int primary key,
first_name varchar(20) not null,
last_name varchar(15),
Address varchar(100) not null,
Mobile_number varchar(50) not null

)
*/
select * from data 

/*
insert into data 
values (1,'Sumit','meena','Rajsthan','8104152636'),
        (2,'Amit','Bhat','Himachal','21546566666'),
        (3,'Sunil','Saini','Haryana','4152637896'),
        (4,'Vishal','Bhat','Goa','4152637896'),
        (5,'Ishika','Kalyan','Rajsthan','7545126398')
*/

insert into data 
values (6,'Sumit','Bhatt','Karnatak','5263147845')

select first_name,mobile_number from data

select distinct first_name from data 

select * from data 
where first_name ='Sumit'

select * from data 
order by first_name --used to sort the result-set in ascending or descending order

select * from data 
where first_name='amit' and last_name like '%l' --displays a record if all the conditions are true

select * from data 
where first_name='Amit' or last_name='kalyan' --displays a record if any of the conditions are true


--% -represents zero,one,or multiple characters _-represents a single character

select * from data 
where first_name not like 'S%' --is used in the where clause to exclude rows that match a specified character pattern

select * from data 
where Address not in ('rajsthan','goa')

select * from data 
where last_name is null --represents an unknown,missing or inapplicable data in a database field

insert into data (personID,first_name,Address,Mobile_number)
values(7,'Arav','Uttrakhand','9112785294')


select * from data 
where last_name is not null --is used to test for non-empty values

update data 
set first_name='Anureet'
where personID=7 -- is used to updata or modify one or more rexords in a table 

--drop table delete table completely

select top 3 * from data --is used to limit the number of records to return

/*
  An aggregate  functions that performs a calculation on a set of values and return a single value
  MIN() - returns the smallest value of a column
  MAX() - returns the largest value of a column
  COUNT() - returns the number of rows in a set
  SUM() - returns the sum of a numerical column
  AVG() - returns the average value of a numerical column
*/



select * from Product

select MIN(price)
from Product

select MAX(price)
from Product

select count(price)
from Product

select sum(price)
from Product

select avg(price)
from Product
where personID=2

--use subquery
select * from Product
where price >(select avg(price) from Product)


--wildcard _ , like %

select * from product 
where name like 'v%'

select * from Product
where product_name like 'c_cl_' --used to substitute one or more characters in a string 


select * from product 
where name like 'm__%'

select * from product
where name like '[apy]%'


select * from product--where clause to check if a specified column's value matches any value within a provided list
where name in ('rohit','tonny','vikram')--as a shorthand for multiple or conditions,making,queries shorter and more readable


select * from product--is used in the where clause to select values within a specified range
where price between 15000 and 600000


select name as nm,price as paisa --is created with the as keyword and is often used to make a column name more readable
from Product

/* group by is used to group rows that have the same values into summary rows like find the number of customers in each country

*/

/*
-- Table Create
CREATE TABLE Employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);

-- Data Insert
INSERT INTO Employees VALUES
(1, 'Ravi', 'HR', 30000),
(2, 'Aman', 'IT', 50000),
(3, 'Neha', 'IT', 60000),
(4, 'Pooja', 'HR', 35000),
(5, 'Karan', 'Sales', 40000),
(6, 'Simran', 'Sales', 45000);
*/

SELECT department, SUM(salary) AS total_salary
FROM Employees
GROUP BY department;

SELECT department, COUNT(*) AS total_employees
FROM Employees
GROUP BY department;

SELECT department, AVG(salary) AS avg_salary
FROM Employees
GROUP BY department;

select department,max(salary) as highest_salary
from Employees
group by department

SELECT department, SUM(salary) AS total_salary
FROM Employees
GROUP BY department
HAVING SUM(salary) > 70000;--grouped data filter krta hai ,grouped data pr condition lagane ke liye hota hai 


/*
-- Table: Customers
CREATE TABLE Customers (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);

-- Table: Orders
CREATE TABLE Orders (
    id INT PRIMARY KEY,
    customer_id INT
);

-- Insert data into Customers
INSERT INTO Customers (id, name) VALUES
(1, 'A'),
(2, 'B'),
(3, 'C'),
(4, 'D');

-- Insert data into Orders
INSERT INTO Orders (id, customer_id) VALUES
(101, 1),
(102, 1),
(103, 2),
(104, 3);
*/

select * from Customers
select * from Orders

select name --used to in a where clause to check whether a subquery return any rows
from Customers c
where exists (
select 1 from  Orders o
where o.customer_id=c.id
)


--evaluates to true if at least one value in the subquery result-set meet the condition


select * 
from Customers
where id >any(
     select customer_id
     from Orders
)

select * --if every value in the subquery result-set meet the condition
from Customers
where id>all(
  select customer_id from Orders
)


/*
CREATE TABLE new (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    age INT
);

INSERT INTO new (id, name, city, age) VALUES
(1, 'Amit', 'Jaipur', 25),
(2, 'Ravi', 'Delhi', 30),
(3, 'Sita', 'Jaipur', 22),
(4, 'Mohan', 'Mumbai', 28),
(5, 'Geeta', 'Delhi', 35);
*/

--selectinto is used to create a new table and fill it with data from an existing table

select * into jaipur_new
from new
where city='Jaipur'

select * from jaipur_new

select *
into senior_new
from new
where age>25

select * from senior_new

/*
CREATE TABLE AGE (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT
);

INSERT INTO AGE (id, name, age) VALUES
(1, 'Amit', 17),
(2, 'Ravi', 22),
(3, 'Sita', 35),
(4, 'Mohan', 28),
(5, 'Geeta', 15),
(6, 'Karan', 40);
*/

select * from AGE

select name,age,
case --used to define different results based on specified conditions in an SQL statement
    when age<18 then 'Child'
    when age between 18 and 30 then 'young'
    else 'Senior'

end as age_category
from AGE

--Null  functions 
/*
    isnull=null  ki jgh temporary value replace krna  ,aagr null ho to ye(jo value query me likhe) dikha do  (sql server)
    coalesce=multiple values me pehli non-null value, salary null hai to bonus null hai to 0(jo denge) dedo
    nullif=do value barabar ho -->null return,(a,b) a b equal hai to null return barabr nhi to a  ki value return kro 
    true and null=null ,false and null=false, true or null= true, false or null =null, not null=null
*/


CREATE TABLE nulll(
    id INT,
    name VARCHAR(20),
    salary INT,
    bonus INT
);

INSERT INTO nulll(id, name, salary, bonus) VALUES
(1, 'Alice', 5000, 500),
(2, 'Bob', NULL, 300),
(3, 'Charlie', 4000, NULL),
(4, 'David', NULL, NULL);

select * from nulll


select *
from nulll 
where salary is null -- only salary me null value return karega 

select * 
from nulll
where salary  is not null --salary null nhi vo vali value return 

select name, salary + bonus as total_compensation  --null ke sath koi bhi arithmetic operation hamesh null return krta hai 
from nulll

select * from nulll

select 
     name,
       coalesce(salary,0) + coalesce(bonus ,0) as total_compensation --null value ko dusri value se replace krna 
from  nulll 

select coalesce(salary,bonus,null) from nulll

select  name,isnull(salary,0) as salary from nulll  --null value ki jgh 0 replace kr dega 

select * from nulll

select 
      name,salary,
         nullif(salary,bonus) as salary_bonus_check--value same to null return krega nhi salary ki value return krega
from nulll 


SELECT name, salary, NULLIF(salary, 0) AS after_nullif
FROM nulll;



--a stored procedure is a group of sql statements stored in the database that can be executed anytime with a single call


create procedure Getnullvalues
as 
begin  
   select  * from nulll
   where salary is null

end 

exec Getnullvalues

create procedure getnameid
 @emp_id int
as
begin 
   select * 
   from nulll
   where id =@emp_id
end

exec getnameid 2

--single line comments
/*multi line comments */


create table ap(
name varchar(20),
lastname varchar(20)
)

select * from ap

alter table ap --add a column 
add mobile_number int

alter table ap 
drop column lastname--delete column name 

exec sp_rename 'ap.name','person_name',
'column' -- rename a column name in a table 


alter table ap
alter column mobile_number varchar(20) --modify the data type size or contraints of a column in  a table  


--constraint types
/* are used to prevent insertion of invalid data in a table and ensures the accuracy and reliability of the data in the table 
if there is any violation btwn the constraint and the data action the action is aborted
*/

--primary key table ko uniquely identify krti hai 
--foreign key tbles ke bech relationship banati hai 


create table Persons(
  id int primary key  IDENTITY(1,1) ,
  name varchar(20) unique,
  mobile_number varchar(25) not null,
  age int check (age>=18),
  Country varchar(50) default 'India'
  )



  drop table Persons


  


)