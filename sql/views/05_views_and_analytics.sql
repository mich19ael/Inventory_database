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
