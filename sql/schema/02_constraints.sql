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
