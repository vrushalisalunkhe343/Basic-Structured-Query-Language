# structured query language 
# SQL COMMANDS
# DDL--->create,DROP,ALTER,TURNCATE
#DML ----->INSERT,UPDATE,DELETE
#DQL--->SELECT

create database sample2; # create database
use sample2;   # use this database

create table customer 
( CUSTOMERID INT  PRIMARY KEY,
CUSTOMERNUMBER INT NOT NULL UNIQUE CHECK( CUSTOMERNUMBER>0),
LASTNAME VARCHAR (30) NOT NULL,FRISTNAME VARCHAR (30) NOT NULL,
AREACODE INT DEFAULT 71000,
ADDRESS VARCHAR (50),COUNTRY VARCHAR (50) DEFAULT 'Malaysia');  # create table

insert into customer values 
( 100,12345,'SALUNKHE','VRUSHALI',34890, 'vbfhjcyt',default),
( 200,56789,'PATIL','PRANAVI',default,'bnmkjhyui','AMERICA'),
( 300,67895,'PATIL','DIKSHA',default, 'bhvgfuyxtdg',DEFAULT); # insert values into table

select* from customer;      #Display record from table
select customerid , lastname, fristname from  customer ;     # diplay specific columns

alter table customer add phone_number int ;   # add new column in table

update customer set phone_number=9087654321 where customerid=1;     # add values in new columns # update table
update customer set phone_number=1234567898 where customerid=2;
update customer set phone_number=9876544567 where customerid=3;

select phone_number from customer;

set sql_safe_updates=0;
# delete a column
alter table customer drop column phone_number;

delete from customer where country='america';  #Delete record from table
#   --if not put ‘where’, will delete all record
desc customer;
# rename , modify 
alter table customer drop column address;
select* from customer;
alter table customer rename column CUSTOMERID TO ID;  # CHANGE COLUMN NAME
ALTER TABLE CUSTOMER MODIFY COLUMN ID INT ;           # change DATATYPE.
truncate table customer;
select* from customer;
drop table customer;
drop database sample2;