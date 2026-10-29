/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T5-ca-json.sql

--Student ID: 36606936
--Student Name: Haoran Qin

/*
    -- Submission Declaration - must not be removed - removal will result in no marks being awarded --
    In submitting this SQL script, I confirm that this is my own work without coding assistance from Generative AI
*/

   SET PAGESIZE 100
SET WRAP OFF
SET HEADING OFF

-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer

select
   json_object(
      '_id' value p.prop_id,
               'prop_fulladdress' value p.prop_address
                                        || ', '
                                        || p.auth_name,
               'bin_stats' value
         json_object(
            'number_of_suppliedbins' value count(*),
                     'total_bin_supply_charge' value sum(b.bt_sply_cost),
                     'total_waste_cost' value sum(b.waste_cost)
         ),
               'bins' value json_arrayagg(
            json_object(
               'bin_id' value b.bin_id,
                        'bin_rfid' value trim(b.bin_rfid),
                        'waste_type' value b.wt_description,
                        'supplied_date' value to_char(
                  b.bin_supply_date,
                  'DD-Mon-YYYY',
                  'NLS_DATE_LANGUAGE=English'
               ),
                        'bin_wasreplaced' value b.bin_wasreplaced,
                        'waste_kgs' value b.waste_kgs,
                        'waste_cost' value b.waste_cost
            )
          order by b.bin_id returning clob)
      format json
   returning clob)
   || ',' as property_json
  from property p
  join (
   select b.prop_id,
          b.bin_id,
          b.bin_rfid,
          b.bin_supply_date,
          w.wt_description,
          bt.bt_sply_cost,
          case
             when exists (
                select 1
                  from bin replacement
                 where replacement.prev_bin_id = b.bin_id
             ) then
                'Y'
             else
                'N'
          end as bin_wasreplaced,
          nvl(
             t.waste_kgs,
             0
          ) as waste_kgs,
          nvl(
             t.waste_cost,
             0
          ) as waste_cost
     from bin b
     join waste_type w
   on w.wt_id = b.wt_id
     join bin_type bt
   on bt.wt_id = b.wt_id
      and bt.bt_size = b.bt_size
     left join (
      select bc.bin_id,
             sum(bc.bc_kgs) as waste_kgs,
             round(
                sum(bc.bc_kgs * cw.cw_cost_kg),
                2
             ) as waste_cost
        from bin_collect bc
        join contract_waste cw
      on cw.cont_waste_id = bc.cont_waste_id
       where bc.bc_overweight = 'N'
       group by bc.bin_id
   ) t
   on t.bin_id = b.bin_id
) b
on b.prop_id = p.prop_id
 group by p.prop_id,
          p.prop_address,
          p.auth_name
 order by p.prop_id;