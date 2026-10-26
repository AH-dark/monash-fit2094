--*****PLEASE ENTER YOUR DETAILS BELOW*****
--T3-ca-dm.sql

--Student ID: 36606936
--Student Name: Haoran Qin

/*
    -- Submission Declaration - must not be removed - removal will result in no marks being awarded --
    In submitting this SQL script, I confirm that this is my own work without coding assistance from Generative AI
*/

--3(a)

-- DDL commits implicitly; create both sequences before the DML transactions.
drop sequence property_seq;
create sequence property_seq start with 500 increment by 1;

drop sequence bin_seq;
create sequence bin_seq start with 500 increment by 1;

--3(b)

-- The property and all four supplied bins form one transaction.
insert into property (
   prop_id,
   prop_address,
   auth_name
) values
   ( property_seq.nextval,
     '42 Jasmine St, Carlton',
     'City of Melbourne' );

-- CURRVAL refers to the property created in this session.
-- RFID values are invented 24-character hexadecimal tags.
insert into bin (
   bin_id,
   bin_rfid,
   bin_supply_date,
   bin_replace_reason,
   prop_id,
   wt_id,
   bt_size,
   prev_bin_id
) values
   ( bin_seq.nextval,
     'CA2026B00000000000000001',
     to_date('05-10-2026','DD-MM-YYYY'),
     null,
     property_seq.currval,
     (
        select wt_id
          from waste_type
         where lower(wt_description) = 'green waste'
     ),
     100,
     null );

insert into bin (
   bin_id,
   bin_rfid,
   bin_supply_date,
   bin_replace_reason,
   prop_id,
   wt_id,
   bt_size,
   prev_bin_id
) values
   ( bin_seq.nextval,
     'CA2026B00000000000000002',
     to_date('05-10-2026','DD-MM-YYYY'),
     null,
     property_seq.currval,
     (
        select wt_id
          from waste_type
         where lower(wt_description) = 'landfill'
     ),
     100,
     null );

insert into bin (
   bin_id,
   bin_rfid,
   bin_supply_date,
   bin_replace_reason,
   prop_id,
   wt_id,
   bt_size,
   prev_bin_id
) values
   ( bin_seq.nextval,
     'CA2026B00000000000000003',
     to_date('05-10-2026','DD-MM-YYYY'),
     null,
     property_seq.currval,
     (
        select wt_id
          from waste_type
         where lower(wt_description) = 'glass (jars and bottles) recycle'
     ),
     240,
     null );

insert into bin (
   bin_id,
   bin_rfid,
   bin_supply_date,
   bin_replace_reason,
   prop_id,
   wt_id,
   bt_size,
   prev_bin_id
) values
   ( bin_seq.nextval,
     'CA2026B00000000000000004',
     to_date('05-10-2026','DD-MM-YYYY'),
     null,
     property_seq.currval,
     (
        select wt_id
          from waste_type
         where lower(wt_description) = 'general recycle'
     ),
     240,
     null );

commit;

--3(c)

-- Retain the old bin. The NEW bin stores the reason and previous bin ID.
-- The model has no report-date attribute; record the actual supply date.
insert into bin (
   bin_id,
   bin_rfid,
   bin_supply_date,
   bin_replace_reason,
   prop_id,
   wt_id,
   bt_size,
   prev_bin_id
)
   select bin_seq.nextval,
          'CA2026B00000000000000005',
          to_date('10-10-2026','DD-MM-YYYY'),
          'F',
          b.prop_id,
          b.wt_id,
          b.bt_size,
          b.bin_id
     from bin b
     join property p
   on p.prop_id = b.prop_id
     join waste_type w
   on w.wt_id = b.wt_id
    where p.prop_address = '42 Jasmine St, Carlton'
      and p.auth_name = 'City of Melbourne'
      and lower(w.wt_description) = 'glass (jars and bottles) recycle'
      and b.bt_size = 240;

commit;

--3(d)

-- Use the scheduled collection's composite key, not a hardcoded contract ID.
-- No waste was collected on the overweight attempt, so its weight is NULL.
insert into bin_collect (
   bin_id,
   collect_date,
   bc_kgs,
   bc_overweight,
   cont_waste_id
)
   select b.bin_id,
          c.collect_date,
          null,
          'Y',
          c.cont_waste_id
     from bin b
     join property p
   on p.prop_id = b.prop_id
     join waste_type w
   on w.wt_id = b.wt_id
     join contract ct
   on ct.auth_name = p.auth_name
     join contract_waste cw
   on cw.contract_no = ct.contract_no
      and cw.wt_id = b.wt_id
     join collection c
   on c.cont_waste_id = cw.cont_waste_id
    where p.prop_address = '42 Jasmine St, Carlton'
      and p.auth_name = 'City of Melbourne'
      and lower(w.wt_description) = 'landfill'
      and c.collect_date = to_date('12-10-2026','DD-MM-YYYY')
      and c.collect_date between ct.contract_start and ct.contract_end;

-- Calculate the next date in SQL; 18.5 kg is an invented successful weight.
insert into bin_collect (
   bin_id,
   collect_date,
   bc_kgs,
   bc_overweight,
   cont_waste_id
)
   select b.bin_id,
          c.collect_date,
          18.5,
          'N',
          c.cont_waste_id
     from bin b
     join property p
   on p.prop_id = b.prop_id
     join waste_type w
   on w.wt_id = b.wt_id
     join contract ct
   on ct.auth_name = p.auth_name
     join contract_waste cw
   on cw.contract_no = ct.contract_no
      and cw.wt_id = b.wt_id
     join collection c
   on c.cont_waste_id = cw.cont_waste_id
    where p.prop_address = '42 Jasmine St, Carlton'
      and p.auth_name = 'City of Melbourne'
      and lower(w.wt_description) = 'landfill'
      and c.collect_date = to_date('12-10-2026','DD-MM-YYYY') + 7
      and c.collect_date between ct.contract_start and ct.contract_end;

commit;

--3(e)

-- Remove dependent pickup history first, if any exists for these glass bins.
-- The unrecorded 15 October attempt must not be inserted.
delete from bin_collect
 where bin_id in (
   select b.bin_id
     from bin b
     join property p
   on p.prop_id = b.prop_id
     join waste_type w
   on w.wt_id = b.wt_id
    where p.prop_address = '42 Jasmine St, Carlton'
      and p.auth_name = 'City of Melbourne'
      and lower(w.wt_description) = 'glass (jars and bottles) recycle'
);

-- Delete old and replacement bins together. No self-reference survives
-- this statement, so the immediate self-referencing FK remains satisfied.
delete from bin
 where prop_id = (
      select prop_id
        from property
       where prop_address = '42 Jasmine St, Carlton'
         and auth_name = 'City of Melbourne'
   )
   and wt_id = (
   select wt_id
     from waste_type
    where lower(wt_description) = 'glass (jars and bottles) recycle'
);

commit;