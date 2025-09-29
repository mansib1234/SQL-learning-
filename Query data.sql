--Retrieve all  data
SELECT * 
from customers

-- retrieve all order data
--select * 
--from orders 

--select 
	--first_name,
	--country,
	--score
--from customers

--retrieve customers with a score not equal to 0
/*select *
from customers 
where score != 0 */

--retrieve customers from germany
/*select 
first_name,
country
from customers
where country = 'germany'*/

--retrieve All customers and sort the result by the highest scroe first.
/*select *
from customers
ORDER BY score ASC  */

--retrieve all customers and sort the results by the country and then by the highest score. */
/*Select *
from customers 
order by country ASC , score DESC */

-- find the total score for each country
/*select 
	country as customer_country,
	Sum(score) as total_score,
	COUNT(id) as total_customers
from customers
Group by country
*/

--find the average score for each country considering only customers with a score not equal to 0
--and return only those countries with an average score greater than 430 */
/*select 

	country,
	AVG(score) as avg_score
from customers
Where score != 0
group by country 
Having AVG(score) > 430 */

--return unique of all countries
/*select DISTINCT id
from customers */

--retrieve only 3 customers
/* select top 3*
from customers */ 

--retrieve only 3 customers with the highest score
/* select TOP 3 *
from customers 
ORDER BY score ASC */

--get the two most recent orders 
/* select TOP 2 *
from orders 
order BY order_date DESC */

--cool SQL techniques and 
--multi-queries
 /* select *
from customers;

select *
from orders;
 */

 --Static (fixed) values
 /* select 123 as staic_number

 select 
 id,
 first_name ,
 'New customer' as custoner_type
 from customers */

 --highlight and execute(select the query and excute the query)
 /* select *
 from customers 
 where country ='germany' */

 --filtering the data 
 --retrieve all customers whose score falls in the range between 100 and 500 */
 /* select * 
 from customers
 where score between 100 and 500  */

 --JOINS OPERATORS 
 --TYPES OF JOINSS 

 --retrieve all the data from customers and orders in two different results */
 /* select * 
 from customers;

 select * 
 from orders; */

 /* get all customers along with their order ,
 but only for customers who have placed an order */
 /* select * 
 from customers 
 inner join orders 
 on id = customer_id 

 select 
  c.id ,
  c.first_name,
  o.order_id,
  o.sales
from customers as c
inner join orders as o
on c. id = o.customer_id */

--get all customers along with their order ,
--incluing those without order */
/* select 
	  c.id ,
	  c.first_name,
	  o.order_id,
	  o.sales
from customers as c
left join orders as o
on c. id = o.customer_id */

--get all customers along with their order , including orders without matching customers */
select 
	  c.id ,
	  c.first_name,
	  o.order_id,
	  o.sales
from customers as c
right join orders as o
on c. id = o.customer_id 
 
 --using left joins 
 select 
	  c.id ,
	  c.first_name,
	  o.order_id,
	  o.sales
from orders as o 
left join customers as c
on c. id = o.customer_id 

--get all customers and all orders , even if there's no match 
select 
	  c.id ,
	  c.first_name,
	  o.order_id,
	  o.sales
from customers as c  
full join orders as o
on c. id = o.customer_id 

--get all customers whi havaent place any orders 
select * 
from customers as c
left join orders as o
on c.id = o.customer_id 
where  o.customer_id is null

--get all order without matching customers (using left joins)
select * 
from orders as o 
left join customers as c
on c.id = o.customer_id 
where  c.id is null

---find customers without orders and order without customers
select * 
from orders as o 
full join customers as c
on c.id = o.customer_id 
where  c.id is null or
  o.customer_id  is null

--task
/* get all customers along with their orders, 
but only for customers who have an order without inner join */
select * 
from customers as c
left join orders as o
on c.id=o.customer_id
where o.customer_id is not null

--generate all possible combination of customers and other */
select * 
from customers
cross join orders

/* using salesDB , retrieve a list of all orders,along with the
related customers, product , and employee details 
for each order , display:
-order ID,customers name,product name,sales 
amount,product price,sales persons name */
use SalesDB


select 
	o.orderID,
	o.Sales,
	c.FirstName,
	c.LastName,
	p.Product as ProductName,
	p.price,
	e.LastName,
	e.FirstName
from Sales.Orders as o
left join Sales.customers as c
on o.customerID = c.customerID
left join Sales.Products as p
on o.ProductID = P.ProductID
left join sales.Employees as e
on o.SalesPersonID =e.EmployeeID


--set operators
select 
FirstName,
lastname
from sales.customers

union All

select 
firstname,
lastname
from sales.employees

--combine the data from employee and customers into table
select 
firstname,
lastname
from sales.customers
union
select 
firstname,
lastname
from sales.Employees

--combine the data from employee and customers into one table including duplictes
select 
firstname,
lastname
from sales.customers
union all
select 
firstname,
lastname
from sales.Employees

--find the employee who are not customers at the same time
select 
firstname,
lastname
from sales.Employees
except 
select 
firstname,
lastname
from sales.customers

--find the employee who are alsoo customers
select 
firstname,
lastname
from sales.Employees
intersect
select 
firstname,
lastname
from sales.customers

--orders data are stored in sperate tables (order and orderArchive)
--combine all order data into one without duplicates
select 
'order' as sourcetable
      , [OrderID]
      ,[ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
from sales.orders
union
select 
'orderArchive' as sourcetable
       ,[OrderID]
      ,[ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
from sales.ordersArchive
order by OrderID

--chapter 7
--function
--show a list of customers first together with their country in one column 
select 
first_name,
country,
concat(first_name ,'-', country) as name_country,
lower(first_name) as low_name
from customers

--convert the first name to uppercase
select 
first_name,
country,
upper(first_name) as up_name
from customers

--find customers whose first name contains leading or trailing spaces
select 
first_name,
len(first_name) len_name,
len(trim(first_name)) len_trim_name,
len(first_name) -
len(trim(first_name)) flag
from customers
where len(first_name) !=
len(trim(first_name)) 
--where first_name != trim(first_name)

--remove dashes(-) from a phone number
select
'123-456-7890'as phone,
replace ('123-456-78990','-','/') as clean_phone

--replace file extence from txt to csv
select 
'report.txt' as old_filename,
replace('report.txt','.txt','.csv') as new_filename

--retrieve the first two characters of each first name
select 
first_name,
left(trim(first_name),2) first_2_char
from customers

--retrive the last two characters of each name.
select 
first_name,
left(trim(first_name),2) first_2_char,
right(first_name,2) last_2_name
from customers

--retrieve a list of customers first names removing the first character
SELECT 
    First_name,
    SUBSTRING(TRIM(First_name), 2, LEN(TRIM(First_name))) AS sub_name
FROM customers

--rounding function
select 3.516,
round(3.516,2) as round_2,
round(3.516,1) as round_1,
round(3.516,0) as round_0

--ABS
select -10,
abs (-10)

--data and  time 
select 
orderid,
orderdate,
shipdate,
creationtime 
from sales.orders

--values 
select 
orderid,
creationtime,
'2025-08-20' hardcoded,
getdate() today 
from sales.orders


--date 
select 
orderid,
creationtime,
year(creationtime) year ,
month (creationtime) month ,
day(creationtime) day
from sales.orders

--how many orders were placed each months 
select 
datename(month , orderdate) as orderdate ,
count(*) nroforders
from sales.orders
group by datename (month , orderdate) 

--show all orders that were placed during the month of february
select *
from sales.orders
where month(orderdate) = 2  

--formatting 
select
orderid,
creationtime,
format(creationtime,'dd')dd,
format(creationtime,'ddd')ddd,
format(creationtime,'mmm')mmm,
format(creationtime,'mm')mm
from sales.orders

--show creationtime using the following fromat:
--day wed jan Q1 2025 12:34:56 pm

select 
orderid,
creationtime,
'day' + format(creationtime ,'ddd  mmm') +
'Q' + datename(quarter , creationtime )as customformat
from  sales.orders

--cast
select 
cast('123' as int) as [string to int],
cast('123' as varchar) as [string to varchar],
cast('2025-08-25' as date) as [string to date],
creationtime,
cast(creationtime as date) as [datetime to date]
from sales.orders

--data calculation
--dateadd
select 
orderid,
orderdate,
dateadd(year, 2 ,orderdate) as add_updated,
dateadd(month, -5 ,orderdate) as sum_updated
from sales.orders

--calculate the age of employee
select 
EmployeeID,
birthdate,
datediff(year , birthdate , getdate()) age
from sales.employees

--find the avg shipping duration in days for each months
select 
orderid,
orderdate,
shipdate ,
datediff(day , orderdate , shipdate) as months
from sales.orders

select 
month(orderdate) as orderdate,
avg(datediff(day, orderdate , shipdate)) avgship
from sales.orders
group by month(orderdate)

--time gap analysis
--find the number of days between eacg order and the previous order
select 
orderid,
orderdate currentorderdate,
lag(orderdate) over (order by orderdate) previousdate,
datediff(day ,lag(orderdate) over (order by orderdate),orderdate )
from sales.orders

--isdate
select
isdate('123') datecheck1

--number function
select 
3.516,
round(3.516,2) as round_2,
round(3.516,1) as round_1,
round(3.516,0) as round_0


--abs
select 
-10,
ABS(-10),
abs(10)
 
--find the avg scroes of the customers
select 
customerid,
score,
coalesce(score,0) score2,
avg(score) over() avgscore,
avg(coalesce(score,0)) over() avgscore2
from sales.customers

--diplay the full name of customers in single field
--by merging their first and last names,
--and add 10 bonus points to each customers score

select 
customerid,
firstname,
lastname,
score,
firstname +''+ coalesce(lastname,'') as fullname,
coalesce(score,0) +10 as bonus 
from sales.customers


--sorting the customers from lowest to highest scores,
--with null appearing last
select
customerid,
score 
from sales.customers
order by case when score is null then 1 else 0 end , score 

--find the sales price for each order by dividing sales by quantity
select


--identify the customers who have no score
select *

from sales.customers
where score is null

--list all customers who have scores
select *

from sales.customers
where score is not null

--list all details for customers who have not placed any orders
select 
c .*,
o.orderid
from sales.Customers c
left join sales.customers o
on c. customerid =o.customerid
where o.CustomerID is null