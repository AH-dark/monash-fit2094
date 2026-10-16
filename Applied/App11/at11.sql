/*
Student ID:      36606936
Student Name:    Haoran Qin
Last Modified:   16 October 2026
*/

   SET pagesize 100
SET LINESIZE 120
SET ECHO ON
SET FEEDBACK ON

SPOOL at11-run.txt

COLUMN cust_id FORMAT A7
COLUMN customer_name FORMAT A50
COLUMN courses_completed FORMAT A17
COLUMN rentals_completed FORMAT A17
COLUMN percent_all_rentals FORMAT A19

select to_char(
   c.cust_id,
   'FM9999990'
) as cust_id,
       upper(c.cust_fname)
       || ', '
       || c.cust_lname as customer_name,
       -- Count each training record once, even when it has multiple rentals.
       to_char(
          count(distinct ct.ct_id),
          'FM9999990'
       ) as courses_completed,
       to_char(
          count(r.rent_no),
          'FM9999990'
       ) as rentals_completed,
       lpad(
          to_char(
             nvl(
                count(r.rent_no) * 100 / nullif(
                   (
                      select count(*)
                        from drone.rental
                       where rent_in_dt is not null
                   ),
                   0
                ),
                0
             ),
             'FM990.0'
          )
          || '%',
          19
       ) as percent_all_rentals
  from drone.customer c
  join drone.cust_train ct
on c.cust_id = ct.cust_id
  left join drone.rental r
on ct.ct_id = r.ct_id
   and r.rent_in_dt is not null
 group by c.cust_id,
          c.cust_fname,
          c.cust_lname
 order by c.cust_id;

SPOOL OFF