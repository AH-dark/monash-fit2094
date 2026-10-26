--*****PLEASE ENTER YOUR DETAILS BELOW*****
--T4-ca-mods.sql

--Student ID: 36606936
--Student Name: Haoran Qin

/*
    -- Submission Declaration - must not be removed - removal will result in no marks being awarded --
    In submitting this SQL script, I confirm that this is my own work without coding assistance from Generative AI
*/

--4(a)

-- Run after Tasks 1-3, without rebuilding any existing business tables.
-- Optional reset for a development rerun only; keep disabled on live data.
-- alter table collection drop column collect_total_kgs;

alter table collection add (
   collect_total_kgs number(12,1) default 0 not null
);

comment on column collection.collect_total_kgs is
   'Total kilograms collected on this scheduled collection; zero if not yet collected';

alter table collection add constraint chk_collect_total_kgs check ( collect_total_kgs >= 0 );

-- Match both parts of the scheduled collection key. Overweight attempts
-- do not contribute because their waste was not collected.
update collection c
   set
   collect_total_kgs =
      case
         when c.collect_date > sysdate then
            0
         else
            (
               select nvl(
                  sum(bc.bc_kgs),
                  0
               )
                 from bin_collect bc
                where bc.collect_date = c.collect_date
                  and bc.cont_waste_id = c.cont_waste_id
                  and bc.bc_overweight = 'N'
            )
      end;

commit;

desc collection;

select cont_waste_id,
       to_char(
          collect_date,
          'DD-Mon-YYYY'
       ) as collection_date,
       collect_total_kgs
  from collection
 order by collect_date,
          cont_waste_id;

--4(b)