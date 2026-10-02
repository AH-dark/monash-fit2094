/*
Student ID: 36606936
Student Name: Haoran Qin
Last Modified: 02/10/2026
*/

   SET ECHO ON

SPOOL at9-output.txt

select ds.drone_id,
       to_char(
          ds.ds_date_serviced,
          'dd-Mon-yyyy'
       ) as date_serviced,
       dt.dt_model,
       e.emp_no
       || ' '
       || e.emp_fname
       || ' '
       || e.emp_lname
       || ' ('
       || e.emp_type
       || ')' as employee_details
  from drone.drone_service ds
  join drone.drone d
on ds.drone_id = d.drone_id
  join drone.drone_type dt
on d.dt_code = dt.dt_code
  join drone.employee e
on ds.emp_no = e.emp_no
 where ds.ds_date_serviced >= to_date('01/Mar/2021','dd/Mon/yyyy')
   and ds.ds_date_serviced < to_date('01/Apr/2021','dd/Mon/yyyy')
 order by ds.ds_date_serviced desc,
          ds.drone_id;

SPOOL OFF
SET ECHO OFF