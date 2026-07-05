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
