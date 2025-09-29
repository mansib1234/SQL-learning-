--create a new table called persons 
--with colums:id  , person_name, birth_date , and phone 
/* create table persons (
    id INT not null,
    person_name Varchar(50) not null,
    birth_date DATE ,
    phone varchar(15) not null,
    constraint pk_persons primary key (id)
)
select * 
from persons 
alter table persons
add email varchar(50) not null
*/

--remove the column phone from the persons table
/* alter table persons
drop column phone */

/* select * 
from persons */

--DML chapter 4:-
/* insert into customers(id, first_name, country, score)
values 
     (6,'manu' ,'USA' , NULl),
      (7, 'saku' , null , 500),
      (8,'valla' ,'germany' , NULl),
      (9, 'sakshi' , 'pak' , 100),
      (10,'prakash' ,'india' , 800),
      (11, 'shera' , null , 580)

select * 
from customers */  

--copy data from customers table into persons
/* insert into persons (id, person_name , birth_date , phone)
 select 
 id ,
 first_name,
 null,
 'Unkown'
 from customers

 select * from persons */ 

 --change the score of customers 6 to 0 
/* update customers
set score = 0
where id = 6

select * 
from customers
where id = 6 */

--change the score of customers with ID 10 to 0 and
--update the country to uk 
/* update customers 
set score = 0,
  country ='uk'
where id = 3

select * 
from customers  */

--update all customers with a null score by setting their score to 0




--delete all the customers with an ID greater than 5 
/* delete from customers
where id > 5

select * 
from customers */

--delete all data from the persond table
truncate table persons



