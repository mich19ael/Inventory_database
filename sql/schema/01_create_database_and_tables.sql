create database inventory;

--drop database inventory;

--creating tables--
Create table Employee(Emp_id char(5)Primary key not null,First_name varchar(15)not null,
Last_name varchar(15)not null, Selling_productId char(5) ,Salary int not null ,Working_as varchar(15));
Create table Supplier (SupID char (5)Primary key,Sup_name varchar(50) not null
, City varchar (15),Seller_Pnumber char (10)not null, Deals_in varchar (10),product_name  varchar (20) );
Create table Stock (PID char(5)primary key, Product_name varchar (20)
unique, price int not null, SQuantity int not null);
create table Customer (CID char(5)primary key, C_First_Name varchar(20)not null,C_Last_name varchar(20) not null,
City varchar (15)not null,Cphone_no char(10)not null);
Create table Orders(OID char (5) primary key,Product_name varchar (20) not
null, Quantity int);
Create table Bill(Bill_NO int identity(1000,1) primary key, CID char
(5),C_Name varchar (20) not null, Seller_number char(10), Order_date date
default getdate(),
Product_name varchar(20) not null, OID char(5), price int not null, Quantity
int not null);
Create table product_discreption(product_name varchar(20)primary key not null,
Ram int not null,Rom int not null,Graphics varchar(15),core char(5),megapixle int)
create table Supplier_Stock(id int primary key ,PIDs char(5),SupIDs char (5));
--drop table product_discreption

go
