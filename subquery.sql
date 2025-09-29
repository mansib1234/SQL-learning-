--show the product ids , product name, prices , and the total number of orders
--main query
select 
productid,
product,
price,
--subquery
(select count(*) from sales.orders)
from sales.products;

--show all customers details and find the total orders of each customer
--main query
select *
from sales.customers c
left join(
select 
customerid ,
count(*) totalorders
from sales.orders
group by customerid) o
on c.CustomerID=o.CustomerID

--find the products that have a price higher than avg price of all products
select
price,
productid
from sales.Products
where price > (select avg(price) from sales.products)

--show the deatils of orders made by customers in germany

select *
from sales.orders
where customerid in (select customerid 
from sales.customers where country ='germany')
 
 --find female emp whose salalries are greater
 --than the salaries of any male emp
 select 
 employeeid,
 firstname,
 gender,salary
 from sales. Employees
 where gender='f'
 and salary > any ( select salary from sales. Employees where gender='m')


  --find female emp whose salalries are greater
 --than the salaries of all male emp
  select 
 employeeid,
 firstname,
 gender,salary
 from sales. Employees
 where gender='f'
 and salary > all ( select salary from sales. Employees where gender='m')

--show all coustomers details and find the totals orders od each customers
select *,
(select count(*) from sales.orders o where o.customerid = c.CustomerID) totalsales
from sales.Customers c

--show the details of orders made by customers in germany
select *
from sales.orders o
where not exists(
				select 1
				from sales.customers c
				where country ='germany'
				and o.customerid = c.customerid
				) 

--step1:find the total sales per customer
with CTE_total_sales AS
(
select
customerid,
sum(sales) as totalsales
from sales.orders
group by customerID
)
--step 2: find the last order date for each customers
,CTE_last_order as
(
select 
customerid,
max(orderdate) as last_order
from sales.orders
group by customerid
)
--main query
select 
c.customerid,
c.firstname,
c.lastname,
cts.totalsales,
clo.last_order
from sales.Customers c
left join CTE_total_sales cts
on cts.customerid = c.customerid
left join CTE_last_order clo
on clo.customerid = c.customerid