/*

   Database Teaching Team
   DML Applied Task Test script

*/

set echo on
spool at8_details.txt

-- describe tables
desc product;
desc vendor;

-- run the at8_insert.sql to insert the data
@at8_insert.sql

-- show data inserted
select * from vendor order by vendor_id;
select * from product order by prod_no;

-- Number of inserted data
SELECT '1. VENDOR Rows (5 required): ' AS "Table Loaded",
       COUNT(*)
  FROM vendor
UNION
SELECT '2. PRODUCT Rows (10 required): ',
       COUNT(*)
  FROM product;

-- Vendors without products (at least two)
select 'Vendor without products' as vendor_details, vendor_id
from vendor where vendor_id not in (select vendor_id from product)
order by vendor_id;

-- Products with stock > 10 (at least two)
SELECT PROD_NO,
    PROD_NAME,
    PROD_PRICE,
    prod_stock
 FROM PRODUCT
 where prod_stock > 10
    order by prod_stock;

-- Products with stock < 10 (at least three)
SELECT PROD_NO,
    PROD_NAME,
    PROD_PRICE,
    prod_stock
 FROM PRODUCT
 where prod_stock < 10
    order by prod_stock;

set echo OFF
spool OFF

