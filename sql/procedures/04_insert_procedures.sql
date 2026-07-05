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
