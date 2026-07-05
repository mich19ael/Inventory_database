create table sales_person(--done

sales_person_id int primary key identity(1,1),
first_name varchar(50) not null,
last_name varchar(50)  not null,
sales_person_address varchar(90)  not null,
sales_person_phoneno int not null,
sales_person_email varchar(70) default 'unknown'

)
create table customer ( ----done
customer_id int primary key identity (2,2),
sales_person_id int references sales_person(sales_person_id),
customer_first_name varchar(50) not null ,
customer_last_name varchar(50) not null ,
customer_address varchar(90) not null,
Customer_email varchar(50) default 'unknown' ,
customer_phoneno int -- varchar mehon alebet

)

create table sales_orders(--done

sales_orders_id int primary key identity (2,7),
customer_id int references customer(customer_id),

)

create table product(--done
product_id int primary key identity(0,5),
title text not null ,
product_price money  not null check(product_price>1000),
producted_date date,

)

create table order_line(--done

product_id int references product(product_id),
sales_order_id int references  sales_orders(sales_orders_id),
city varchar(70) not null 
)
create table part (--done

part_id int primary key identity (1,1),
part_name varchar(90) not null,
part_price money not null check(part_price>50),
part_type varchar(50)

)

create table product_part(---done
product_id int references product(product_id),
part_id int  references part(part_id)

)

create table employee(--done

employee_id int primary key identity(0,4),

first_name varchar(50) not null,
last_name varchar(50) not null ,
employee_address varchar(90) not null,
employee_phone_no int not null,
employee_email Varchar(50) default 'unknown email',
monthly_pay int not null,
employee_job_type varchar(90) not null,
employe_type varchar(50), --is it seasonal employee or part time or temporary 
employee_hired_date date 


)

create table assembling(---done

product_id int  references product(product_id),
employee_id int references employee(employee_id)

)

create table supplier(--done

supplier_id int primary key identity(3,3),
supplier_name varchar(50) not null,
supplier_address varchar(90) not null,
supplier_phone_no int not null,
supplier_email varchar(50) default 'unknown'

)

create table supplier_part(-- done

supplier_id int references supplier(supplier_id),
part_id int  references part(part_id)

)
