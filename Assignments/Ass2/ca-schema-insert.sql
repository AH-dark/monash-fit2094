/*
  Databases 2026 S2 Assignment 2
  --Clear Away schema and Initial Data
  --ca-schema-insert.sql

  Description:
  This file creates the Clear Away tables
  and populates several of the tables (those shown in purple on the supplied model).
  You should read this schema file carefully
  and be sure you understand the various data requirements.

AI acknowledgement and prompt used:
The teaching team acknowledge the use of Google Gemini (https://gemini.google.com)
to generate some of the insert statements that were included within ca-schema-insert.sql (this file).
The output of GenAI were manually checked and edited to comply with the assignment requirements.

We entered the following prompts on 12 October 2026:
Given this schema file and data, write generate Oracle insert statements to add:
- five authorities with different types (shire, city, borough)
- five to ten properties in each authority
- one to three contracts for each authority covering different period between 1 January 2026 till 31 December 2026
- ten trucks
- collection dates for each contract waste between 1 October and 30 November, different authorities use different trucks.

The generated data is then manually edited to suits the assignment task requirements.

Author: FIT Database Teaching Team
License: Copyright Monash University, unless otherwise stated. All Rights Reserved.
COPYRIGHT WARNING
Warning
This material is protected by copyright. For use within Monash University only. NOT FOR RESALE.
Do not remove this notice.

*/
   SET ECHO ON

drop table authority cascade constraints purge;

drop table bin_type cascade constraints purge;

drop table collection cascade constraints purge;

drop table contract cascade constraints purge;

drop table contract_waste cascade constraints purge;

drop table truck cascade constraints purge;

drop table waste_type cascade constraints purge;

----------------------------------------------------------------
--CREATE TABLE authority along with its check and PK constraints
----------------------------------------------------------------
create table authority (
   auth_name     varchar2(80) not null,
   auth_ceogname varchar2(50),
   auth_ceofname varchar2(30),
   auth_phone    char(10) not null,
   auth_area     number(6) not null,
   auth_type     char(1) not null
);

alter table authority
   add constraint chk_auth_type
      check ( auth_type in ( 'B',
                             'C',
                             'D',
                             'S',
                             'T' ) );

comment on column authority.auth_name is
   'Name of the authority';

comment on column authority.auth_ceogname is
   'CEO given name';

comment on column authority.auth_ceofname is
   'CEO family name';

comment on column authority.auth_phone is
   'Authority contact phone number';

comment on column authority.auth_area is
   'Area of LGA in sq km';

comment on column authority.auth_type is
   'Type of local authority ';

alter table authority add constraint authority_pk primary key ( auth_name );

----------------------------------------------------
--CREATE TABLE bin_type along with its PK constraint
----------------------------------------------------
create table bin_type (
   wt_id        char(2) not null,
   bt_size      number(3) not null,
   bt_sply_cost number(5,2) not null
);

comment on column bin_type.wt_id is
   'Identifier for type of waste';

comment on column bin_type.bt_size is
   'Size in ltrs for this bin type';

comment on column bin_type.bt_sply_cost is
   'Supply cost to produce this type of bin';

alter table bin_type add constraint bin_type_pk primary key ( wt_id,
                                                              bt_size );

------------------------------------------------------
--CREATE TABLE collection along with its PK constraint
------------------------------------------------------
create table collection (
   cont_waste_id number(4) not null,
   collect_date  date not null,
   truck_vin     char(17) not null
);

comment on column collection.cont_waste_id is
   'Surrogate key added to indentify CONTRACT_WASTE';

comment on column collection.collect_date is
   'Date collection is made';

comment on column collection.truck_vin is
   'Identifier for truck';

alter table collection add constraint collection_pk primary key ( collect_date,
                                                                  cont_waste_id );

----------------------------------------------------
--CREATE TABLE contract along with its PK constraint
----------------------------------------------------
create table contract (
   contract_no    number(6) not null,
   contract_start date not null,
   contract_end   date not null,
   auth_name      varchar2(80) not null
);

comment on column contract.contract_no is
   'Contract identifier';

comment on column contract.contract_start is
   'Date contract starts';

comment on column contract.contract_end is
   'Date contract ends';

comment on column contract.auth_name is
   'Name of the authority';

alter table contract add constraint contract_pk primary key ( contract_no );

-----------------------------------------------------------------------------
--CREATE TABLE contract_waste along with its PK, check and unique constraints
-----------------------------------------------------------------------------
create table contract_waste (
   cont_waste_id number(4) not null,
   cw_cost_kg    number(4,2) not null,
   cw_frequency  char(1) not null,
   contract_no   number(6) not null,
   wt_id         char(2) not null
);

alter table contract_waste
   add constraint chk_cw_frequency
      check ( cw_frequency in ( 'F',
                                'M',
                                'W' ) );

comment on column contract_waste.cont_waste_id is
   'Surrogate key added to indentify CONTRACT_WASTE';

comment on column contract_waste.cw_cost_kg is
   'Cost per kilogram to collect this tyoe of waste';

comment on column contract_waste.cw_frequency is
   'Frequency wirh which collections for this type of waste are made';

comment on column contract_waste.contract_no is
   'Contract identifier';

comment on column contract_waste.wt_id is
   'Identifier for type of waste';

alter table contract_waste add constraint contract_waste_pk primary key ( cont_waste_id );

alter table contract_waste add constraint contract_waste_nk unique ( contract_no,
                                                                     wt_id );

----------------------------------------------------
--CREATE TABLE truck along with its PK constraint
----------------------------------------------------

create table truck (
   truck_vin   char(17) not null,
   truck_rego  char(6) not null,
   truck_make  varchar2(30) not null,
   truck_model varchar2(30) not null,
   truck_year  number(4) not null
);

comment on column truck.truck_vin is
   'Identifier for truck';

comment on column truck.truck_rego is
   'Truck registration number eg CRAY02';

comment on column truck.truck_make is
   'Make of truck';

comment on column truck.truck_model is
   'Truck model';

comment on column truck.truck_year is
   'Truck year of manufacture';

alter table truck add constraint truck_pk primary key ( truck_vin );

----------------------------------------------------
--CREATE TABLE waste_type along with its PK constraint
----------------------------------------------------

create table waste_type (
   wt_id          char(2) not null,
   wt_description varchar2(40) not null
);

comment on column waste_type.wt_id is
   'Identifier for type of waste';

comment on column waste_type.wt_description is
   'Description of type of waste';

alter table waste_type add constraint waste_type_pk primary key ( wt_id );

alter table waste_type add constraint waste_type_nk unique ( wt_description );

--------------------------------------
-- ALTER FK constraints
--------------------------------------
-- bin_type table FK
alter table bin_type
   add constraint waste_type_bin_type_fk foreign key ( wt_id )
      references waste_type ( wt_id );

-- contract table FK
alter table contract
   add constraint authority_contract_fk foreign key ( auth_name )
      references authority ( auth_name );

-- collection table FKs
alter table collection
   add constraint con_waste_collect_fk foreign key ( cont_waste_id )
      references contract_waste ( cont_waste_id );

alter table collection
   add constraint truck_collection_fk foreign key ( truck_vin )
      references truck ( truck_vin );

-- collection contract_waste FKs
alter table contract_waste
   add constraint waste_type_con_waste_fk foreign key ( wt_id )
      references waste_type ( wt_id );

alter table contract_waste
   add constraint contract_con_waste_fk foreign key ( contract_no )
      references contract ( contract_no );

--------------------------------------
--INSERT INTO waste_type - manual input
--------------------------------------
insert into waste_type (
   wt_id,
   wt_description
) values
   ( 'GW',
     'Green waste' );

insert into waste_type (
   wt_id,
   wt_description
) values
   ( 'LF',
     'Landfill' );

insert into waste_type (
   wt_id,
   wt_description
) values
   ( 'RC',
     'General recycle' );

insert into waste_type (
   wt_id,
   wt_description
) values
   ( 'RG',
     'Glass (jars and bottles) recycle' );

--------------------------------------
--INSERT INTO bin_type - manual input
--------------------------------------
insert into bin_type (
   wt_id,
   bt_size,
   bt_sply_cost
) values
   ( 'GW',
     75,
     45 );

insert into bin_type (
   wt_id,
   bt_size,
   bt_sply_cost
) values
   ( 'GW',
     100,
     50 );

insert into bin_type (
   wt_id,
   bt_size,
   bt_sply_cost
) values
   ( 'GW',
     240,
     65 );

insert into bin_type (
   wt_id,
   bt_size,
   bt_sply_cost
) values
   ( 'LF',
     100,
     66 );

insert into bin_type (
   wt_id,
   bt_size,
   bt_sply_cost
) values
   ( 'LF',
     240,
     76 );

insert into bin_type (
   wt_id,
   bt_size,
   bt_sply_cost
) values
   ( 'RC',
     100,
     60 );

insert into bin_type (
   wt_id,
   bt_size,
   bt_sply_cost
) values
   ( 'RC',
     240,
     75 );


insert into bin_type (
   wt_id,
   bt_size,
   bt_sply_cost
) values
   ( 'RG',
     240,
     99 );

--------------------------------------
--INSERT INTO authority - GenAI input
--------------------------------------

insert into authority (
   auth_name,
   auth_ceogname,
   auth_phone,
   auth_area,
   auth_type
) values
   ( 'Borough of Queenscliffe',
     'Martin',
     '0352581377',
     11,
     'B' );

insert into authority (
   auth_name,
   auth_ceogname,
   auth_ceofname,
   auth_phone,
   auth_area,
   auth_type
) values
   ( 'Shire of Yarra Ranges',
     'Tammi',
     'Rose',
     '1300368333',
     2468,
     'S' );

insert into authority (
   auth_name,
   auth_ceofname,
   auth_phone,
   auth_area,
   auth_type
) values
   ( 'City of Monash',
     'Loveridge',
     '0395183555',
     81,
     'C' );

insert into authority (
   auth_name,
   auth_ceogname,
   auth_ceofname,
   auth_phone,
   auth_area,
   auth_type
) values
   ( 'Shire of Mornington Peninsula',
     'John',
     'Baker',
     '1300850600',
     724,
     'S' );

insert into authority (
   auth_name,
   auth_ceogname,
   auth_ceofname,
   auth_phone,
   auth_area,
   auth_type
) values
   ( 'City of Melbourne',
     'Alison',
     'Leighton',
     '0396589658',
     37,
     'C' );

--------------------------------------
-- INSERT INTO contract - GenAI input, then checked and manually edited
--------------------------------------

-- 1. Borough of Queenscliffe (2 contracts)
insert into contract (
   contract_no,
   contract_start,
   contract_end,
   auth_name
) values
   ( 1,
     to_date('10-Jul-2026','DD-Mon-YYYY'),
     to_date('15-Dec-2026','DD-Mon-YYYY'),
     'Borough of Queenscliffe' );

insert into contract (
   contract_no,
   contract_start,
   contract_end,
   auth_name
) values
   ( 2,
     to_date('10-Jul-2026','DD-Mon-YYYY'),
     to_date('15-Dec-2026','DD-Mon-YYYY'),
     'Borough of Queenscliffe' );


-- 2. Shire of Yarra Ranges (3 contracts)
insert into contract (
   contract_no,
   contract_start,
   contract_end,
   auth_name
) values
   ( 3,
     to_date('01-Feb-2026','DD-Mon-YYYY'),
     to_date('15-May-2026','DD-Mon-YYYY'),
     'Shire of Yarra Ranges' );

insert into contract (
   contract_no,
   contract_start,
   contract_end,
   auth_name
) values
   ( 4,
     to_date('01-Feb-2026','DD-Mon-YYYY'),
     to_date('15-May-2026','DD-Mon-YYYY'),
     'Shire of Yarra Ranges' );

insert into contract (
   contract_no,
   contract_start,
   contract_end,
   auth_name
) values
   ( 5,
     to_date('06-May-2026','DD-Mon-YYYY'),
     to_date('20-Dec-2026','DD-Mon-YYYY'),
     'Shire of Yarra Ranges' );


-- 3. City of Monash (2 contracts)
insert into contract (
   contract_no,
   contract_start,
   contract_end,
   auth_name
) values
   ( 6,
     to_date('10-Jan-2026','DD-Mon-YYYY'),
     to_date('14-Apr-2026','DD-Mon-YYYY'),
     'City of Monash' );

insert into contract (
   contract_no,
   contract_start,
   contract_end,
   auth_name
) values
   ( 7,
     to_date('01-Jun-2026','DD-Mon-YYYY'),
     to_date('30-Nov-2026','DD-Mon-YYYY'),
     'City of Monash' );


-- 4. Shire of Mornington Peninsula (1 contract)
insert into contract (
   contract_no,
   contract_start,
   contract_end,
   auth_name
) values
   ( 8,
     to_date('1-Aug-2026','DD-Mon-YYYY'),
     to_date('28-Dec-2026','DD-Mon-YYYY'),
     'Shire of Mornington Peninsula' );


-- 5. City of Melbourne (2 contracts)
insert into contract (
   contract_no,
   contract_start,
   contract_end,
   auth_name
) values
   ( 9,
     to_date('01-Jan-2026','DD-Mon-YYYY'),
     to_date('31-Dec-2026','DD-Mon-YYYY'),
     'City of Melbourne' );

insert into contract (
   contract_no,
   contract_start,
   contract_end,
   auth_name
) values
   ( 10,
     to_date('01-Jan-2026','DD-Mon-YYYY'),
     to_date('31-Dec-2026','DD-Mon-YYYY'),
     'City of Melbourne' );

--------------------------------------------
-- INSERT INTO contract_waste - manual input
--------------------------------------------
-- 1. Borough of Queenscliffe
insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 1,
     0.35,
     'F',
     1,
     'RC' );

insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 2,
     0.10,
     'F',
     2,
     'GW' );

insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 3,
     0.15,
     'W',
     2,
     'LF' );

-- 2. Shire of Yarra Ranges
insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 4,
     0.30,
     'F',
     3,
     'RC' );

insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 5,
     0.15,
     'F',
     3,
     'GW' );

insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 6,
     0.20,
     'W',
     4,
     'LF' );

insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 7,
     0.30,
     'F',
     5,
     'RC' );

insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 8,
     0.15,
     'F',
     5,
     'GW' );

insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 9,
     0.20,
     'W',
     5,
     'LF' );

-- 3. City of Monash
insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 10,
     0.20,
     'F',
     6,
     'RC' );

insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 11,
     0.10,
     'W',
     6,
     'GW' );

insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 12,
     0.10,
     'F',
     6,
     'LF' );

insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 13,
     0.20,
     'F',
     7,
     'RC' );

insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 14,
     0.10,
     'W',
     7,
     'GW' );

insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 15,
     0.15,
     'F',
     7,
     'LF' );

-- 4. Shire of Mornington Peninsula
insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 16,
     0.20,
     'F',
     8,
     'RC' );

insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 17,
     0.10,
     'W',
     8,
     'GW' );

insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 18,
     0.15,
     'W',
     8,
     'LF' );

insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 19,
     0.30,
     'M',
     8,
     'RG' );

-- 5. City of Melbourne
insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 20,
     0.30,
     'F',
     9,
     'RC' );

insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 21,
     0.30,
     'M',
     9,
     'RG' );

insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 22,
     0.10,
     'W',
     10,
     'GW' );

insert into contract_waste (
   cont_waste_id,
   cw_cost_kg,
   cw_frequency,
   contract_no,
   wt_id
) values
   ( 23,
     0.20,
     'W',
     10,
     'LF' );

--------------------------------------
-- INSERT INTO truck - GenAI Input
--------------------------------------

insert into truck (
   truck_vin,
   truck_rego,
   truck_make,
   truck_model,
   truck_year
) values
   ( '1HTMMAAN11H123456',
     'TRK001',
     'Isuzu',
     'F-Series FSR 140-260',
     2021 );

insert into truck (
   truck_vin,
   truck_rego,
   truck_make,
   truck_model,
   truck_year
) values
   ( '1HTMMAAN12H123457',
     'TRK002',
     'Isuzu',
     'FV-Series FVR 165-300',
     2022 );

insert into truck (
   truck_vin,
   truck_rego,
   truck_make,
   truck_model,
   truck_year
) values
   ( '1HTMMAAN13H123458',
     'TRK003',
     'Hino',
     '500 Series Wide Cab',
     2020 );

insert into truck (
   truck_vin,
   truck_rego,
   truck_make,
   truck_model,
   truck_year
) values
   ( '1HTMMAAN14H123459',
     'TRK004',
     'Hino',
     '700 Series',
     2023 );

insert into truck (
   truck_vin,
   truck_rego,
   truck_make,
   truck_model,
   truck_year
) values
   ( '1HTMMAAN15H123460',
     'TRK005',
     'Volvo',
     'FE Electric',
     2022 );

insert into truck (
   truck_vin,
   truck_rego,
   truck_make,
   truck_model,
   truck_year
) values
   ( '1HTMMAAN16H123461',
     'TRK006',
     'Volvo',
     'FL 250',
     2019 );

insert into truck (
   truck_vin,
   truck_rego,
   truck_make,
   truck_model,
   truck_year
) values
   ( '1HTMMAAN17H123462',
     'TRK007',
     'Mercedes-Benz',
     'Econic 2630 L',
     2021 );

insert into truck (
   truck_vin,
   truck_rego,
   truck_make,
   truck_model,
   truck_year
) values
   ( '1HTMMAAN18H123463',
     'TRK008',
     'Mercedes-Benz',
     'Atego 1530',
     2020 );

insert into truck (
   truck_vin,
   truck_rego,
   truck_make,
   truck_model,
   truck_year
) values
   ( '1HTMMAAN19H123464',
     'TRK009',
     'MAN',
     'TGM 18.290',
     2023 );

insert into truck (
   truck_vin,
   truck_rego,
   truck_make,
   truck_model,
   truck_year
) values
   ( '1HTMMAAN20H123465',
     'TRK010',
     'Scania',
     'L-Series L280',
     2024 );

---------------------------------------------------------------------------------------
-- INSERT INTO COLLECTION - GenAI Input, then checked and manually edited
---------------------------------------------------------------------------------------

-- 1. BOROUGH OF QUEENSCLIFFE
-- Contract 1 (RC - 'F' Fortnightly) | Active Oct-Nov
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 1,
     to_date('01-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN11H123456' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 1,
     to_date('15-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN11H123456' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 1,
     to_date('29-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN11H123456' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 1,
     to_date('12-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN11H123456' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 1,
     to_date('26-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN11H123456' );

-- Contract 2 (GW - 'F' Fortnightly) | Active Oct-Nov
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 2,
     to_date('08-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN12H123457' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 2,
     to_date('22-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN12H123457' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 2,
     to_date('05-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN12H123457' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 2,
     to_date('19-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN12H123457' );

-- Contract 2 (LF - 'W' Weekly) | Active Oct-Nov
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 3,
     to_date('02-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN12H123457' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 3,
     to_date('09-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN12H123457' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 3,
     to_date('16-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN12H123457' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 3,
     to_date('23-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN12H123457' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 3,
     to_date('30-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN12H123457' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 3,
     to_date('06-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN12H123457' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 3,
     to_date('13-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN12H123457' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 3,
     to_date('20-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN12H123457' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 3,
     to_date('27-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN12H123457' );


-- 2. SHIRE OF YARRA RANGES
-- Contract 5 (RC - 'F' Fortnightly) | Active Oct-Nov
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 7,
     to_date('05-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN13H123458' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 7,
     to_date('19-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN13H123458' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 7,
     to_date('02-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN13H123458' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 7,
     to_date('16-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN13H123458' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 7,
     to_date('30-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN13H123458' );

-- Contract 5 (GW - 'F' Fortnightly) | Active Oct-Nov
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 8,
     to_date('12-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN14H123459' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 8,
     to_date('26-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN14H123459' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 8,
     to_date('09-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN14H123459' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 8,
     to_date('23-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN14H123459' );

-- Contract 5 (LF - 'W' Weekly) | Active Oct-Nov
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 9,
     to_date('01-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN14H123459' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 9,
     to_date('08-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN14H123459' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 9,
     to_date('15-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN14H123459' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 9,
     to_date('22-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN14H123459' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 9,
     to_date('29-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN14H123459' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 9,
     to_date('05-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN14H123459' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 9,
     to_date('12-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN14H123459' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 9,
     to_date('19-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN14H123459' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 9,
     to_date('26-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN14H123459' );


-- 3. CITY OF MONASH
-- Contract 7 (RC - 'F' Fortnightly) | Active Oct-Nov
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 13,
     to_date('06-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN15H123460' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 13,
     to_date('20-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN15H123460' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 13,
     to_date('03-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN15H123460' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 13,
     to_date('17-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN15H123460' );

-- Contract 7 (GW - 'W' Weekly) | Active Oct-Nov
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 14,
     to_date('07-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN16H123461' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 14,
     to_date('14-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN16H123461' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 14,
     to_date('21-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN16H123461' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 14,
     to_date('28-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN16H123461' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 14,
     to_date('04-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN16H123461' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 14,
     to_date('11-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN16H123461' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 14,
     to_date('18-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN16H123461' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 14,
     to_date('25-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN16H123461' );

-- Contract 7 (LF - 'F' Fortnightly) | Active Oct-Nov
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 15,
     to_date('13-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN15H123460' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 15,
     to_date('27-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN15H123460' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 15,
     to_date('10-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN15H123460' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 15,
     to_date('24-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN15H123460' );


-- 4. SHIRE OF MORNINGTON PENINSULA
-- Contract 8 (RC - 'F' Fortnightly) | Active Oct-Nov
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 16,
     to_date('02-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN17H123462' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 16,
     to_date('16-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN17H123462' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 16,
     to_date('30-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN17H123462' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 16,
     to_date('13-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN17H123462' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 16,
     to_date('27-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN17H123462' );

-- Contract 8 (GW - 'W' Weekly) | Active Oct-Nov
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 17,
     to_date('03-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN18H123463' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 17,
     to_date('10-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN18H123463' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 17,
     to_date('17-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN18H123463' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 17,
     to_date('24-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN18H123463' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 17,
     to_date('31-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN18H123463' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 17,
     to_date('07-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN18H123463' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 17,
     to_date('14-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN18H123463' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 17,
     to_date('21-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN18H123463' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 17,
     to_date('28-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN18H123463' );

-- Contract 8 (LF - 'W' Weekly) | Active Oct-Nov
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 18,
     to_date('05-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN18H123463' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 18,
     to_date('12-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN18H123463' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 18,
     to_date('19-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN18H123463' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 18,
     to_date('26-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN18H123463' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 18,
     to_date('02-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN18H123463' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 18,
     to_date('09-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN18H123463' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 18,
     to_date('16-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN18H123463' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 18,
     to_date('23-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN18H123463' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 18,
     to_date('30-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN18H123463' );

-- Contract 8 (RG - 'M' Monthly) | Active Oct-Nov
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 19,
     to_date('01-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN17H123462' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 19,
     to_date('01-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN17H123462' );


-- 5. CITY OF MELBOURNE
-- Contract 9 (RC - 'F' Fortnightly) | Active Oct-Nov
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 20,
     to_date('04-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN19H123464' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 20,
     to_date('18-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN19H123464' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 20,
     to_date('01-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN19H123464' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 20,
     to_date('15-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN19H123464' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 20,
     to_date('29-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN19H123464' );

-- Contract 9 (RG - 'M' Monthly) | Active Oct-Nov
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 21,
     to_date('15-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN19H123464' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 21,
     to_date('15-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN19H123464' );

-- Contract 10 (GW - 'W' Weekly) | Active Oct-Nov
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 22,
     to_date('04-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN20H123465' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 22,
     to_date('11-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN20H123465' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 22,
     to_date('18-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN20H123465' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 22,
     to_date('25-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN20H123465' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 22,
     to_date('01-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN20H123465' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 22,
     to_date('08-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN20H123465' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 22,
     to_date('15-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN20H123465' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 22,
     to_date('22-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN20H123465' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 22,
     to_date('29-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN20H123465' );

-- Contract 10 (LF - 'W' Weekly) | Active Oct-Nov
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 23,
     to_date('05-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN20H123465' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 23,
     to_date('12-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN20H123465' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 23,
     to_date('19-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN20H123465' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 23,
     to_date('26-Oct-2026','DD-Mon-YYYY'),
     '1HTMMAAN20H123465' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 23,
     to_date('02-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN20H123465' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 23,
     to_date('09-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN20H123465' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 23,
     to_date('16-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN20H123465' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 23,
     to_date('23-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN20H123465' );
insert into collection (
   cont_waste_id,
   collect_date,
   truck_vin
) values
   ( 23,
     to_date('30-Nov-2026','DD-Mon-YYYY'),
     '1HTMMAAN20H123465' );

commit;

   SET ECHO OFF