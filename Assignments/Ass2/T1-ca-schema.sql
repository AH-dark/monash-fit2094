--*****PLEASE ENTER YOUR DETAILS BELOW*****
--T1-ca-schema.sql

--Student ID: 36606936
--Student Name: Haoran Qin

/*
    -- Submission Declaration - must not be removed - removal will result in no marks being awarded --
    In submitting this SQL script, I confirm that this is my own work without coding assistance from Generative AI
*/


/* drop table statements - do not remove*/

drop table bin cascade constraints purge;

drop table bin_collect cascade constraints purge;

drop table property cascade constraints purge;

-- Task 1 Add Create table statements for the Missing TABLES below
-- Ensure all column comments, and constraints (other than FK's)
-- are included. FK constraints are to be added at the end of this script

-- BIN

create table bin (
   bin_id             number(8) not null,
   bin_rfid           char(24) not null,
   bin_supply_date    date not null,
   bin_replace_reason char(1),
   prop_id            number(6) not null,
   wt_id              char(2) not null,
   bt_size            number(3) not null,
   prev_bin_id        number(8)
);

comment on column bin.bin_id is
   'Unique identifier for a bin (surrogate key)';

comment on column bin.bin_rfid is
   'Unique 24-character hexadecimal RFID code identifying a bin';

comment on column bin.bin_supply_date is
   'Date the bin was supplied to the property';

comment on column bin.bin_replace_reason is
   'Replacement reason: D = damaged by owner, F = bin failure, P = damaged during pickup, S = stolen';

comment on column bin.prop_id is
   'Identifier of the property to which the bin is supplied';

comment on column bin.wt_id is
   'Identifier of the waste type accepted by the bin';

comment on column bin.bt_size is
   'Size of the bin in litres';

comment on column bin.prev_bin_id is
   'Identifier of the previous bin replaced by this bin';

alter table bin add constraint bin_pk primary key ( bin_id );

alter table bin add constraint bin_nk unique ( bin_rfid );

alter table bin
   add constraint chk_bin_replace_reason
      check ( bin_replace_reason in ( 'D',
                                      'F',
                                      'P',
                                      'S' ) );

-- BIN_COLLECT

create table bin_collect (
   bin_id        number(8) not null,
   collect_date  date not null,
   bc_kgs        number(3,1),
   bc_overweight char(1) not null,
   cont_waste_id number(4) not null
);

comment on column bin_collect.bin_id is
   'Identifier of the bin involved in this pickup';

comment on column bin_collect.collect_date is
   'Date of the scheduled collection';

comment on column bin_collect.bc_kgs is
   'Number of kilograms of waste collected in this pickup';

comment on column bin_collect.bc_overweight is
   'Whether the bin is overweight: Y = yes (not collected), N = no';

comment on column bin_collect.cont_waste_id is
   'Identifier of the contract waste associated with this collection';

alter table bin_collect add constraint bin_collect_pk primary key ( bin_id,
                                                                    collect_date );

alter table bin_collect
   add constraint chk_bc_overweight check ( bc_overweight in ( 'Y',
                                                               'N' ) );

-- PROPERTY

create table property (
   prop_id      number(6) not null,
   prop_address varchar2(50) not null,
   auth_name    varchar2(80) not null
);

comment on column property.prop_id is
   'Unique identifier for a property';

comment on column property.prop_address is
   'Property address including street number, street name and suburb';

comment on column property.auth_name is
   'Name of the local authority in which the property is located';

alter table property add constraint property_pk primary key ( prop_id );

-- A property address is unique within its local authority.
alter table property add constraint property_nk unique ( prop_address,
                                                         auth_name );


-- Add all missing FK Constraints below here

-- BIN references its property, bin type and optional previous bin.
alter table bin
   add constraint property_bin_fk foreign key ( prop_id )
      references property ( prop_id );

alter table bin
   add constraint bin_type_bin_fk
      foreign key ( wt_id,
                    bt_size )
         references bin_type ( wt_id,
                               bt_size );

alter table bin
   add constraint bin_bin_fk foreign key ( prev_bin_id )
      references bin ( bin_id );

-- Each bin pickup belongs to a bin and a scheduled collection.
alter table bin_collect
   add constraint bin_bin_collect_fk foreign key ( bin_id )
      references bin ( bin_id );

alter table bin_collect
   add constraint collection_bin_collect_fk
      foreign key ( collect_date,
                    cont_waste_id )
         references collection ( collect_date,
                                 cont_waste_id );

alter table property
   add constraint authority_property_fk foreign key ( auth_name )
      references authority ( auth_name );

-- Add all missing FK Constraints below here