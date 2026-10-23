/*
File Name:      AT12.sql
Student ID:     36606936
Student Name:   Haoran Qin
Last Modified:  23 October 2026
*/

   SET PAGESIZE 0
SET LINESIZE 32767
SET LONG 1000000
SET LONGCHUNKSIZE 32767
SET WRAP OFF
SET HEADING OFF
SET TRIMSPOOL ON
SET FEEDBACK ON
SET ECHO ON

SPOOL AT12-run.txt

-- File Name: AT12.sql | Student ID: 36606936
-- Student Name: Haoran Qin | Last Modified: 23 October 2026
-- Join training records by ct_id to retain every rental.
select
   json_object(
      'drone_id' value d.drone_id,
               'type' value
         json_object(
            'code' value dt.dt_code,
                     'model' value dt.dt_model,
                     'manufacturer' value m.manuf_name
         ),
               'carrying_capacity' value dt.dt_carry_kg,
               'pur_date' value to_char(
         d.drone_pur_date,
         'dd-Mon-yyyy'
      ),
               'pur_price' value d.drone_pur_price,
               'total_flighttime' value d.drone_flight_time,
               'cost_per_hour' value d.drone_cost_hr,
               'RentalInfo' value json_arrayagg(
            json_object(
               'rent_no' value r.rent_no,
                        'bond' value r.rent_bond,
                        'rent_out' value to_char(
                  r.rent_out_dt,
                  'dd-Mon-yyyy hh24:mi:ss'
               ),
                        'rent_in' value to_char(
                  r.rent_in_dt,
                  'dd-Mon-yyyy hh24:mi:ss'
               ),
                        'custdetails' value c.cust_id
                                            || ':'
                                            || c.cust_fname
                                            || ' '
                                            || upper(c.cust_lname)
            )
          order by r.rent_no)
      format json
   )
   || ','
  from drone.rental r
  join drone.drone d
on r.drone_id = d.drone_id
  join drone.drone_type dt
on d.dt_code = dt.dt_code
  join drone.manufacturer m
on dt.manuf_id = m.manuf_id
  join drone.cust_train ct
on r.ct_id = ct.ct_id
  join drone.customer c
on ct.cust_id = c.cust_id
 group by d.drone_id,
          dt.dt_code,
          dt.dt_model,
          m.manuf_name,
          dt.dt_carry_kg,
          d.drone_pur_date,
          d.drone_pur_price,
          d.drone_flight_time,
          d.drone_cost_hr
 order by d.drone_id;

SPOOL OFF