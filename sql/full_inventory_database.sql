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
  
-- Constraints--
alter table Orders add constraint K11 foreign key (Product_Name) references
Stock (product_name);

alter table Bill add constraint K12 foreign key (CID)references Customer
(CID);

alter table Supplier_Stock add constraint k13 foreign key (PIds) references Stock(PID);
alter table Supplier_Stock add constraint k14 foreign key (SupIDs) references Supplier(SupID);


alter table Bill add constraint K15 foreign key (OID)references Orders (OID);

alter table  product_discreption add constraint K16 foreign key (Product_name)references stock(Product_name);

alter table  Employee add constraint K17 foreign key (Selling_productId)references Stock(PID);


go





--Triggers for auto changes in the stock according to ordered quantity--
Create Trigger T1
on Orders for insert
as begin declare @a as int, @b as int;
set @a = (select quantity from inserted);
set @b = (select squantity from stock where product_name = (select
product_name from inserted));
if @b>=@a
Begin Update Stock set Squantity = Squantity - @a where Product_name = (select
product_name from inserted);
commit;
Print ('order accepted')
end;
else
Begin
Rollback;
print('insufficient quantity')
end; end;

go

--Trigger to update the ordered quantity)--
Create Trigger T2
on Orders for update
as begin declare @a int, @b int, @c int;
set @a = (select quantity from inserted);
set @b = (select quantity from deleted);
set @c = (select squantity from Stock where Product_name = (select
product_name from deleted));
if @C >=@A
Begin
Update Stock set Squantity = Squantity +@b-@a where Product_name = (select
product_name from deleted);
commit;
Print ('order accepted')
end;
else
Begin
Rollback;
print('insufficient quantity')
end; end;

go

--Trigger to delete the ordered quantity)--
Create Trigger T3
on Orders for Delete
as begin Update Stock set Squantity = Squantity + (select quantity from
deleted) where Product_name = (select product_name from deleted);
print ('entry deleted')
end;

go


--Autofill Stock if quantity is < 5--
Create Trigger T4
on stock for update
as begin declare @a int, @b int;
set @a = (select squantity from Stock where squantity <5);
set @b = 100
if @a<5
Begin Update Stock set @a = @b;
commit;
Print ('Refilled')
end;
else
Update Stock set @a = @a;
end;


-- to fill the suplier_stock table
Create Trigger T5
on Stock for Insert
as begin 
declare @b char(15) ,@c varchar(20)
declare @a int=(SELECT CONVERT(INT,RAND()*(99000-50)+50))
set @c=(select PId from inserted )
set @b=(select Supid from Supplier where Product_name = (select Product_name from inserted))

IF NOT EXISTS (SELECT * FROM Supplier_Stock 
                   WHERE Supids = @b
                   AND PIds = @c
                   )

begin
insert into Supplier_Stock (id ,PIDs,SupIDs) values(@a,@c,@b) 
commit;
print('the supplier_stock table is filled')
select * from stock;
end;
else
print('the supplier_stock table is not filled');



end;










--Insert data into Supplier table--
create procedure P1 (@a char(5),@u varchar(50), @b varchar(15),@c char(10), @d varchar(15),@e varchar(20))
as begin
insert into Supplier values(@a,@u,@b,@c,@d,@e);
select * from Supplier;
end;



P1 'S0005','beko.ltd','addis ababa',0987654345,'Mobile','bek 5';
P1 'S0006','tecno.plc','addis ababa',0945231145,'Mobile','camon 15';
P1 'S0007','infinix.plc','sheger',098764432,'Laptop','infino360';
P1 'S0008','nokia.plc','adama',09875432,'Mobile','N5';
P1 'S0009','samsung.plc','holeta',098766532,'Laptop','samsung 5';
P1 'S0010','Hp.plc','gonder',098765443,'laptop','elitebook 840';

P1 'S0011','hp.plc','sheger',098765432,'Laptop','pavilon2023';
P1 'S0012','samsung.plc','adama',0987345432,'Mobile','galaxiy s9';
P1 'S0013','Apple.ltd','mekele',098766532,'Laptop','mac 5';
P1 'S0014','konka.ltd','gonder',098765443,'Mobile','kon 1';
P1 'S0015','beko.ltd','addis ababa',0987654345,'Mobile','bek 3';
P1 'S0016','tecno.plc','addis ababa',0945231145,'Mobile','camon 10';
P1 'S0017','nokia.plc','adama',09875432,'Mobile','N3';
P1 'S0018','samsung.plc','adama',0987345432,'Mobile','galaxiy s20';
P1 'S0019','Apple.ltd','mekele',098766532,'Laptop','iphone 12 pro max';
P1 'S0020','tecno.plc','addis ababa',0945231145,'Mobile','tecno spark 1';
go

--Insert data into Stock table--
create procedure P2 (@a char(5), @b varchar(15),@c int, @d int)
as begin
insert into Stock values(@a,@b,@c,@d);
end;
P2 'P0001','iphone 12 pro max',90000,100
P2 'P0002','galaxiy s7',150000,100
P2 'P0003','galaxy3',50000,100
P2 'P0004','mac 5',70000,100
P2 'P0005','tecno spark 1',20000,100
P2 'P0006','kon 1',20000,100

P2 'P0008','N5',70000,100
P2 'P0009','camon 10',20000,100
P2 'P0011','elitebook 840',20000,100
P2 'P0012','pavilon',10000,300
P2 'P0013','N3',1000,450
P2 'P0018','galaxiy s20',1000,450
go

--Insrting data into Customer table--
create procedure P3 (@a char(5), @b varchar(15),@c char(15), @d varchar(10),@e varchar(15))
as begin
insert into Customer values(@a,@b,@c,@d,@e);
select * from Customer;
end;
P3 'Cooo1','elias','muleta', 'Addis ababa',7597342875
P3 'Cooo2','Amanuel','Ragasa', 'Asosa',7597342234
P3 'Cooo3','elias',' Sufi', 'holeta',7597342123
P3 'Cooo4','helen',' woriku', 'lalibela',7597342325
P3 'Cooo5','helina','Chuchu', 'adama',7597342653

go



--Inserting data into Orders table--
create procedure P4 (@a char(5), @b varchar(15),@c int)
as begin
insert into Orders values(@a,@b,@c);
select * from orders;
end;
P4 'O0003','elitebook 840',10
P4 'O0004','pavilon',10
P4 'O0005','pavilon',7
--The End--
go

create procedure P5 (@a char(5), @b varchar(15),@c varchar(15),@d varchar(15), @e int,@f varchar(15))
as begin
insert into Employee values(@a,@b,@c,@d,@e,@f);
select * from Employee;
end;
P5 'E0001','Natan','Alemu','iphone',9000,'saler'
P5 'E0002','Mezmure','Yared','tecno spark 1',1500,'saler'
P5 'E0003','Mezmure','henok','samsung',50000,'saler'
P5 'E0004','yohanis','Metiku','HP Laptop',7000,'saler'
P5 'E0005','abel','abebe','elitebook 840',6000,'saler'
P5 'E0006','mulugeta','abebe','galaxiy s9',6000,'saler'
P5 'E0007','biruk','Teshome','ALL KIND',6000,'saler'
P5 'E0008','mulugeta','abebe','N5',6000,'saler'
P5 'E0009','masiresha','abate',' ' ,19000,'accountant'
P5 'E0010','belay','zeleke',' ' ,19000,'accountant'
p5 'E0011','deku','bereta',' ' ,19000,'Item manager'
go
-- for mobile and laptop discreption insertion
create procedure P6 (@a varchar(20),@u int , @b int ,@c varchar(15), @d char(5),@e int)
as begin
insert into product_discreption values(@a,@u,@b,@c,@d,@e);
select * from product_discreption;
end;

P6 'N5',4,32,'none','none',16
P6 'galaxy3',16,500,'none','none',120
P6 'camon 10',8,120,'none','none',50
P6 'Pavilon',8,1,'x360','i5',9
P6 'kon 1',4,500,'none','none',15
P6 'mac 5',16,2,'xrm230','i7',30
  
  -- supplier _stock table insertion
  create procedure P7 (@a int, @b char(5),@c char(5))
as begin
insert into Supplier_Stock values(@a,@b,@c);
select * from Supplier_Stock;
end;
P7 2,'P0002','S0002'
P7 3,'P0004','S0013'
P7 4,'P0005','S0020'
P7 5,'P0006','S0014'

P7 6,'P0007','S0019'
P7 7,'P0008','S0008'
P7 8,'P0009','S0016'
P7 9,'P0010','S0007'
P7 10,'P0011','S0010'
P7 11,'P0012','S0001'


-- to drop procedure

  --  drop procedure drop procedure p7;



go
-- listing all triggers in the database

select * from sys.triggers

go

-- amount of money held by products rank 

SELECT
PID,
Product_name,
SQuantity,
price * SQuantity as 'Held_Money',
RANK() OVER (ORDER BY price * SQuantity DESC) as ranking
FROM Stock
ORDER BY ranking

go

-- joining orders and stock quantity to compare the amount of ordered and stock products
Create view [order_stock] as
select PID,Stock.Product_name,Quantity as 'Ordered_quantity',Stock.SQuantity as 'Quantity_in_Store',price as 'Each_price'
from Orders o
inner join Stock on o.Product_name = Stock.Product_name

select * from [order_stock]

go

--joining employee with stock

create view [Employee_stock] as
select Emp_id,concat( First_name,' ' ,Last_name) as Fullname ,selling_product,SQuantity ,price*SQuantity as 'amount_of_money'
from Employee E
inner join Stock on E.Selling_product = Stock.Product_name;

select * from [Employee_stock]
order by Selling_product;

go
-- to drop the view
--drop view [Employee_stock];
go 
---supplier to stock view for supplier_stock and for security

create view [Supplier_and_stock] as

select PID,SupId,Stock.Product_name,Deals_in ,price ,Squantity
from  Supplier_Stock
inner join Supplier on Supplier_Stock.SupIds=Supplier.SupID
inner join Stock on Supplier_Stock.PIDs=Stock.PID

select * from Supplier_and_stock

go
--drop view laptop_data_employee

create view [mobile_data_employee]
 as
select product_name as 'mobile model',price as 'each price' ,SQuantity as 'quntitiy in store'
from [Supplier_and_stock] 
where   Deals_in = 'Mobile'

select * from mobile_data_employee

Create view [customer_item] 
as 
select  Stock.Product_name,Ram ,Rom ,Graphics ,core ,megapixle,price
from product_discreption as p
inner join Stock on p.Product_name=Stock.Product_name

select * from customer_item;

create view [laptop_data_employee]
 as
select product_name as 'laptop model',price as 'each price' ,SQuantity as 'quntitiy in store'
from [Supplier_and_stock] 
where   Deals_in = 'laptop'

select * from [laptop_data_employee]




--==================================================
if exists (select * from sys.sql_logins where  name ='customer')
drop login [phonesaler]
go
--to create logger
create login [customer]
with password='123' must_change,CHECK_EXPIRATION=ON,CHECK_POLICY=ON
go
-- to create user
Create user[customer] for login[customer];
go

--to change password
use inventory
go 
alter login[customer] with password ='123';
go
--to change default database;
use inventory;
go
alter login[customer] with default_database =Inventory;


--store controler

-- phone saler employee account
go
use inventory
grant select on [customer_item] to customer

--================================================================


create login [phonesaler]
with password='123' must_change,CHECK_EXPIRATION=ON,CHECK_POLICY=ON


--to create user


go

Create user[phonesaler] for login[phonesaler];
go

use inventory
grant select on  mobile_data_employee to phonesaler

--revoke select on Product_discreption from phonesaler



--Creating Accountant user and loginer

--=============================================================

create login [Accountant]
with password='123' must_change,CHECK_EXPIRATION=ON,CHECK_POLICY=ON;

create user [accountant] for login [Accountant];

grant select on Employee(salary,First_name,last_name) to [accountant];
grant update on Employee(salary) to [accountant];
grant select on Stock to [accountant];
grant update on Stock(price) to [accountant];
grant select on Orders(Product_name) to [accountant];
grant select ,insert,update,delete on Bill to [accountant];

--==============================================================

-- item manager

--==========================================
create login [Itemmanager]
with password='123' must_change,CHECK_EXPIRATION=ON,CHECK_POLICY=ON;
create user [item_m] for login [Itemmanager];

grant select on Supplier to item_m;
grant select,update,delete on Stock to item_m;

--=====================================

create login [laptopsaler]
with password='123' must_change,CHECK_EXPIRATION=ON,CHECK_POLICY=ON;
create user [laptopsaler] for login [laptopsaler];
grant select on  laptop_data_employee to laptopsaler


