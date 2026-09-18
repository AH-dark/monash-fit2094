/*
Student ID: 36606936
Student Name: Haoran Qin
Last Modified: 18/09/2026
*/

/*
AI Used: Gemini 3.1 Pro

Prompt Used:
Using the provided Oracle VENDOR and PRODUCT schema, generate an at8_insert.sql
file containing exactly 5 vendors and 10 products. Exactly 2 vendors must have
no products, at least 2 products must have prod_stock greater than 10, and at
least 3 products must have prod_stock less than 10. Ensure all primary key,
unique and foreign key constraints are satisfied, use valid Oracle SQL, insert
vendors before products, and include a COMMIT at the end.
*/

-- Insert exactly five vendors.
-- Vendors 4 and 5 intentionally have no products.

insert into vendor (
   vendor_id,
   vendor_name,
   vendor_phone
) values
   ( 1,
     'TechSource Australia',
     '0412345678' );

insert into vendor (
   vendor_id,
   vendor_name,
   vendor_phone
) values
   ( 2,
     'Digital Supply Co',
     '0423456789' );

insert into vendor (
   vendor_id,
   vendor_name,
   vendor_phone
) values
   ( 3,
     'Melbourne Components',
     '0434567890' );

insert into vendor (
   vendor_id,
   vendor_name,
   vendor_phone
) values
   ( 4,
     'Future Hardware',
     '0445678901' );

insert into vendor (
   vendor_id,
   vendor_name,
   vendor_phone
) values
   ( 5,
     'Network Solutions',
     '0456789012' );


-- Insert exactly ten products.
-- Products are supplied only by vendors 1, 2 and 3.

insert into product (
   prod_no,
   prod_name,
   prod_price,
   prod_stock,
   vendor_id
) values
   ( 1001,
     'Wireless Keyboard',
     49.95,
     18,
     1 );

insert into product (
   prod_no,
   prod_name,
   prod_price,
   prod_stock,
   vendor_id
) values
   ( 1002,
     'Wireless Mouse',
     29.95,
     7,
     1 );

insert into product (
   prod_no,
   prod_name,
   prod_price,
   prod_stock,
   vendor_id
) values
   ( 1003,
     'USB-C Hub',
     59.50,
     5,
     1 );

insert into product (
   prod_no,
   prod_name,
   prod_price,
   prod_stock,
   vendor_id
) values
   ( 1004,
     'Laptop Stand',
     39.90,
     14,
     1 );

insert into product (
   prod_no,
   prod_name,
   prod_price,
   prod_stock,
   vendor_id
) values
   ( 1005,
     'Portable SSD 1TB',
     149.00,
     20,
     2 );

insert into product (
   prod_no,
   prod_name,
   prod_price,
   prod_stock,
   vendor_id
) values
   ( 1006,
     'USB Flash Drive 128GB',
     24.95,
     6,
     2 );

insert into product (
   prod_no,
   prod_name,
   prod_price,
   prod_stock,
   vendor_id
) values
   ( 1007,
     'Web Camera',
     79.00,
     11,
     2 );

insert into product (
   prod_no,
   prod_name,
   prod_price,
   prod_stock,
   vendor_id
) values
   ( 1008,
     'Ethernet Adapter',
     34.50,
     4,
     3 );

insert into product (
   prod_no,
   prod_name,
   prod_price,
   prod_stock,
   vendor_id
) values
   ( 1009,
     'Network Switch',
     129.95,
     9,
     3 );

insert into product (
   prod_no,
   prod_name,
   prod_price,
   prod_stock,
   vendor_id
) values
   ( 1010,
     'WiFi Router',
     189.00,
     16,
     3 );

commit;