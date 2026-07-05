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

go
