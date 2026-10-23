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
SELECT
    JSON_OBJECT(
        'drone_id' VALUE d.drone_id,
        'type' VALUE JSON_OBJECT(
            'code' VALUE dt.dt_code,
            'model' VALUE dt.dt_model,
            'manufacturer' VALUE m.manuf_name
        ),
        'carrying_capacity' VALUE dt.dt_carry_kg,
        'pur_date' VALUE TO_CHAR(d.drone_pur_date, 'dd-Mon-yyyy'),
        'pur_price' VALUE d.drone_pur_price,
        'total_flighttime' VALUE d.drone_flight_time,
        'cost_per_hour' VALUE d.drone_cost_hr,
        'RentalInfo' VALUE JSON_ARRAYAGG(
            JSON_OBJECT(
                'rent_no' VALUE r.rent_no,
                'bond' VALUE r.rent_bond,
                'rent_out' VALUE TO_CHAR(r.rent_out_dt, 'dd-Mon-yyyy hh24:mi:ss'),
                'rent_in' VALUE TO_CHAR(r.rent_in_dt, 'dd-Mon-yyyy hh24:mi:ss'),
                'custdetails' VALUE c.cust_id || ':' || c.cust_fname
                    || ' ' || UPPER(c.cust_lname)
            )
            ORDER BY r.rent_no
        ) FORMAT JSON
    ) || ','
FROM drone.rental r
JOIN drone.drone d ON r.drone_id = d.drone_id
JOIN drone.drone_type dt ON d.dt_code = dt.dt_code
JOIN drone.manufacturer m ON dt.manuf_id = m.manuf_id
JOIN drone.cust_train ct ON r.ct_id = ct.ct_id
JOIN drone.customer c ON ct.cust_id = c.cust_id
GROUP BY
    d.drone_id,
    dt.dt_code,
    dt.dt_model,
    m.manuf_name,
    dt.dt_carry_kg,
    d.drone_pur_date,
    d.drone_pur_price,
    d.drone_flight_time,
    d.drone_cost_hr
ORDER BY d.drone_id;

SPOOL OFF
