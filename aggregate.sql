--find the total number of orders
select count(*) as total
from orders

--find the total sales of all orders
select 
count(*) as total_order,
sum(sales) as total_sales
from orders

--find the avg sales of all orders
select 
count(*) as total_order,
sum(sales) as total_sales,
avg (sales) as avg_sales
from orders

--find the highest sales of all orders
select 
count(*) as total_order,
sum(sales) as total_sales,
avg (sales) as avg_sales,
max(sales) as max_sales
from orders

--find the lowest score among customers
select 
customer_id,
count(*) as total_order,
sum(sales) as total_sales,
avg (sales) as avg_sales,
max(sales) as max_sales,
min(sales) as min_sales
from orders
group by customer_id

--windows function
--find the totals sales across all orders
select 
sum(sales) as totalsales
from sales.orders

--find the total sales for each product
select 
productid,
sum(sales) as totalsales
from sales.orders
group by ProductID

--find the total sales for each product
--additionally provide details such order id and order date
select 
	OrderID,
	OrderDate,
	productid,
	sum(sales) as totalsales
from sales.orders
group by OrderID,
		OrderDate,
		productid

--using window function
select
	ORDERID,
	ORDERDATE,
	productid,
	sum(sales) over(partition by productid) as totalsalesbyproducts
from sales.orders

--find the total sales across all orders
--additionally provide details such orders id , order date
select 
orderid,
orderdate,
sum(sales) over() as totalsales
from sales.orders

--find the total sales for each product 
--additionally provide details such orderid and order date
select 
orderid,
orderdate,
productid,
sum(sales) over(partition by productid) as totalsales
from sales.orders

--find the total sales across all orders
--find the total sales for each product 
--additionally provide details such orderid and order date
--find the total sales for each combination of product and order status
select 
orderid,
orderdate,
productid,
orderstatus,
sales,
sum(sales) over() as totalsales,
sum(sales) over(partition by productid) as total_sales_by_product,
sum(sales) over(partition by productid , orderstatus) sales_by_product_and_statuss
from sales.orders 

--rank each order based on their sales from highest to loweset
--additionally provide deatils such order id , order date
select 
orderid,
orderdate,
sales,
rank() over (order by sales asc ) ranksales
from sales.orders

--frame cluase
select 
orderid,
orderdate,
orderstatus,
sales,
sum(sales) over(partition by orderstatus order by orderdate
rows between 2 preceding and current row) totalsales
from sales.orders 

--find the total sales for each order status only for two products 101 and 102
select 
orderid,
orderdate,
orderstatus,
sales,
sum(sales) over(partition by orderstatus) totalsales
from sales.orders
where productid in(101,102)

--rank customers based on thier total sales
select 
customerid,
sum(sales)  totalsales,
rank() over(order by sum(sales)desc) rankcustomer
from sales.orders
group by customerid


--find the total number od orders
--find the total number of orders for each customers
--additionally provide details such order id, order date
select
orderid,
orderdate,
customerid,
count(*) over() totalorders,
count(*) over(partition by customerid) orderbycustomers
from sales.orders

--find the total number of customers additionally provide all customers details
select *,
count(*) over() totalcustomers
from sales.Customers

--find the total number of customers additionally provide all customers details
--find the total number of scores for the customers
select *,
count(*) over() totalcustomers,
count(score) over() totalscore
from sales.Customers

--check whether the table'orders' contains any duplicate rows
select *
from(
	select 
		orderid,
		count(*) over(partition by orderid) checkPK
	from sales.OrdersArchive
)t where checkPK >1

--find the total sales across all orders
--and the total sales for each product
--additionally provide details such order id, order dates
select
orderid,
orderdate,
sales,
productid,
sum(sales) over () totalsales,
sum(sales) over (partition by productid) salesbyproducts
from sales.orders 


--find the percentage contribution of each product sales to the total sales
select 
orderid,
productid,
sales ,
sum(sales) over() totalsales,
round(cast(sales as float) / sum(sales) over() * 100,2) as percentageoftotal
from sales.orders

--find the avg sales across all orders
--and d=find the avg sales for each product
--additionally provide details such order is , order date
select 
orderid,
orderdate,
sales,
productid,
avg(sales) over() avgsales,
avg(sales) over (partition by productid) avgsalesbyproeducts
from sales.orders

--find the avg scores of customers
--additionally provide details such customerid and lastname
select 
customerid,
lastname,
score,
coalesce(score , 0) customerscore,
avg(score) over() avgscore,
avg(coalesce(score , 0)) over() avgscore
from sales.customers


--find all orders where sales are higher than avg sales across all orders
select *
from(
	select 
	orderid,
	productid,
	sales,
	avg(sales) over() avgsales
	from sales.orders
)t where sales > avgsales

--find the highest and lowest sales across all orders
--and the highest and lowest sales for each product
--additionally, provide details such as order id and order dates
select 
	orderid,
	orderdate,
	productid,
	sales,
	max(sales) over() highestsales,
	min(sales) over() lowestsales,
	max(sales) over(partition by productid) highestsalesbyproduct,
	min(sales) over(partition by productid) lowestsalesbyproduct
from sales.orders

--show the employees who have the highest salaries
select *
from (
select *,
max(salary) over() highestsalary
from sales.employees
)t where Salary = highestsalary

--find the deviation of each sales from the minimum and mix sales amnout
select 
	orderid,
	orderdate,
	productid,
	sales,
	max(sales) over() highestsales,
	min(sales) over() lowestsales,
	sales - min(sales) over() deviationfrom_min,
	max(sales) over() - sales deviationfrom_max
from sales.orders


--calculate moving avgerage of sales for each product over time
select
orderid,
productid,
orderdate,
sales,
avg(sales) over(partition by productid order by orderdate) movingavg
from sales.orders

--calculate moving avgerage of sales for each product over time including only the next order
select
orderid,
productid,
orderdate,
sales,
avg(sales) over(partition by productid order by orderdate) movingavg,
avg(sales) over(partition by productid order by orderdate rows between current row and 1 following) rollingavg
from sales.orders
--rank the order based on their sales from highest to loweset
select 
orderid,
productid,
sales,
row_number() over(order by sales desc) as row_numberbysales
from sales.orders

--using the rank() function
select 
orderid,
productid,
sales,
rank() over(order by sales desc) as rankbysales
from sales.orders

--using dense_rank function
select 
orderid,
productid,
sales,
dense_rank() over(order by sales desc) as dense_rankbysales
from sales.orders

--find the top highest sales for each product
select *
from(
select 
orderid,
productid,
sales,
row_number() over(partition by productid order by sales desc) as rankbyproduct
from sales.orders
)t where rankbyproduct = 1

--find the lowest 2 customers based on their total sales
select *
from (
select 
customerid ,
sum(sales) totalsales,
row_number() over(order by sum(sales)) rankcustomers
from sales.orders
group by customerid
)t where rankcustomers <= 2

--assign unique ids to the rows of the 'orders archive'
select *,
row_number() over (order by orderid) uniqueid
from sales.OrdersArchive

--identify duplicate rows in the table'order archive'
--and return a clean results without any duplicate
select 
row_number() over(partition by orderid order by creationtime desc) rn,
*
from sales.ordersarchive


--using ntile function
select
orderid,
sales,
ntile(1) over(order by sales desc) onebucket,
ntile(2) over(order by sales desc) twobucket,
ntile(3) over(order by sales desc) threebucket
from sales.orders


--segment ll orders into 3 categories : high,medium and low sales
select *,
case when buckets = 1 then 'high'
     when buckets = 2 then 'medium'
	 when buckets = 3 then 'low'
end salessegmentation
from(
select
orderid,
sales,
ntile(3) over(order by sales desc) buckets
from sales.orders
)t

--in order to expert the data , divide the orders into groups
select
*,
ntile(2) over( order by orderid) buckets
from sales.orders


--find the product that fall within the highest 40% of the prices
select *,
concat(distrank * 100,'%') distrankperc
from(
select
product ,
price,
cume_dist() over(order by price desc) distrank
from sales.products
)t
where distrank <= 0.4
--same as for the percent rank result also same here


--analyze the month-over-months(MoM) performance by finding the percentage change in sales
--between the current and previous month
select *,
 currentmonthsales - previousmonthsales as mom_change,
 round(cast(( currentmonthsales - previousmonthsales)as float)/previousmonthsales * 100 , 1) as mom_perc
 from(
select 
month(orderdate) ordermonth,
sum(sales) currentmonthsales,
lag(sum(sales)) over(order by month(orderdate)) previousmonthsales
from sales.orders
group by month(orderdate)
)t

--find the loweset and highest sales for each product
select
orderid,
productid,
sales,
first_value(sales) over(partition by productid order by sales) lowestsales,
last_value(sales) over(partition by productid order by sales rows between current row and unbounded following) highestsales,
first_value(sales) over(partition by productid order by sales desc) highestsales2
from sales.orders

