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

-- Optional reset for a development rerun only; keep disabled on live data.
-- drop table bin_audit cascade constraints purge;

create table bin_audit (
   auth_name        varchar2(80) not null,
   wt_id            char(2) not null,
   bt_size          number(3) not null,
   ba_bin_count     number(10) not null,
   ba_replace_count number(10) not null,
   constraint bin_audit_pk primary key ( auth_name,
                                         wt_id,
                                         bt_size ),
   constraint authority_bin_audit_fk foreign key ( auth_name )
      references authority ( auth_name ),
   constraint bin_type_bin_audit_fk
      foreign key ( wt_id,
                    bt_size )
         references bin_type ( wt_id,
                               bt_size ),
   constraint chk_ba_bin_count check ( ba_bin_count >= 0 ),
   constraint chk_ba_replace_count check ( ba_replace_count >= 0 )
);

comment on column bin_audit.auth_name is
   'Name of the authority in which the bins are assigned to properties';

comment on column bin_audit.wt_id is
   'Waste type component of the bin type';

comment on column bin_audit.bt_size is
   'Capacity in litres component of the bin type';

comment on column bin_audit.ba_bin_count is
   'Number of supplied bins excluding replacement bins, including originals later replaced';

comment on column bin_audit.ba_replace_count is
   'Number of supplied replacement bins with a previous bin reference';

-- Snapshot of existing supplies, including historical bins. A replacement
-- is the NEW bin with PREV_BIN_ID, not the old bin that it replaced.
-- The inner join includes only bin types actually used in each authority.
insert into bin_audit (
   auth_name,
   wt_id,
   bt_size,
   ba_bin_count,
   ba_replace_count
)
   select p.auth_name,
          b.wt_id,
          b.bt_size,
          sum(
             case
                when b.prev_bin_id is null then
                   1
                else
                   0
             end
          ),
          sum(
             case
                when b.prev_bin_id is not null then
                   1
                else
                   0
             end
          )
     from property p
     join bin b
   on b.prop_id = p.prop_id
    group by p.auth_name,
             b.wt_id,
             b.bt_size;

commit;

desc bin_audit;

select auth_name,
       wt_id,
       bt_size,
       ba_bin_count,
       ba_replace_count
  from bin_audit
 order by auth_name,
          wt_id,
          bt_size;