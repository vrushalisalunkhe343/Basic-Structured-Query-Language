create database saleorders;
use saleorders;
create table customer(customer_id int not null primary key,
customer_frist_name varchar (50) not null,
customer_last_name varchar (50) not null,
customer_address varchar (50) not null,
customer_suburb varchar (50) not null,
customer_city varchar (50) not null,
customer_post_code char (4) null,
customer_phonenumber char (12) null
);

create table inventory (
inventory_id tinyint not null primary key,
inventory_name varchar (50) not null,
inventory_description varchar (255) null
);

create table employee( employee_id tinyint not null primary key,
employee_frist_name varchar (50) not null,
employee_last_name varchar (50) not null,
employee_extention char (4) null
);

create table sale
(sale_id tinyint not null primary key,
customer_id int not null references customer (customer_id),
inventory_id tinyint not null  references  inventory (inventory_id),
employee_id tinyint not null  references employee(employee_id),
sale_date date not null,
sale_quality int not null,
sale_unit_price smallint not null
);

select* from information_schema.tables  # Check what table inside
select top 2 * from customer;
select top 40 percent * from customer;
select customerfirstname, customerlastname from customer
order by customerlastname desc



