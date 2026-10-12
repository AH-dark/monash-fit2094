/*
File Name:       at10.sql
Student ID:      36606936
Student Name:    Haoran Qin
Last Modified:   12 October 2026
*/

   SET ECHO ON
SET FEEDBACK ON
SET LINESIZE 150
SET PAGESIZE 100

COLUMN drone_id HEADING 'Drone ID' FORMAT 999999
COLUMN dt_model HEADING 'Drone Model' FORMAT A25
COLUMN purchase_date HEADING 'Purchase Date' FORMAT A20
COLUMN service_count HEADING 'Number of Services' FORMAT 999999

SPOOL at10-run.txt

select d.drone_id,
       t.dt_model,
       to_char(
          d.drone_pur_date,
          'FMDD FMMonth YYYY',
          'NLS_DATE_LANGUAGE=ENGLISH'
       ) as purchase_date,
       count(*) as service_count
  from drone.drone d
  join drone.drone_type t
on d.dt_code = t.dt_code
  join drone.drone_service s
on d.drone_id = s.drone_id
 where t.dt_model <> 'DJI Inspire 2'
 group by d.drone_id,
          t.dt_model,
          d.drone_pur_date
having count(*) > (
   select avg(service_count)
     from (
      select count(*) as service_count
        from drone.drone_service
       group by drone_id
   )
)
 order by t.dt_model,
          d.drone_id;

SPOOL OFF