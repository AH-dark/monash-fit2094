/*

   Database Teaching Team
   DML Applied Task Product Vendor schema file

*/

-- drop tables
drop table product cascade constraints purge;

drop table vendor cascade constraints purge;

-- create product table
create table product (
   prod_no    number(4) not null,
   prod_name  varchar2(50) not null,
   prod_price number(6,2) not null,
   prod_stock number(3) not null,
   vendor_id  number(3) not null
);

comment on column product.prod_no is
   'product number (unique for each product)';

comment on column product.prod_name is
   'product name';

comment on column product.prod_price is
   'product price';

comment on column product.prod_stock is
   'product on hold (stock)';

comment on column product.vendor_id is
   'vendor id (unique for each vendor)';

alter table product add constraint product_pk primary key ( prod_no );

-- create vendor table
create table vendor (
   vendor_id    number(3) not null,
   vendor_name  varchar2(50) not null,
   vendor_phone char(10) not null
);

comment on column vendor.vendor_id is
   'vendor id (unique for each vendor)';

comment on column vendor.vendor_name is
   'vendor name';

comment on column vendor.vendor_phone is
   'vendor phone';

alter table vendor add constraint vendor_pk primary key ( vendor_id );

alter table vendor add constraint vendor_un unique ( vendor_name );

-- add FK constraint
alter table product
   add constraint vendor_product_fk foreign key ( vendor_id )
      references vendor ( vendor_id );