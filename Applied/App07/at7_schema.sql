/*
 * FIT2094 Applied Task 7
 * File: at7_schema.sql
 * Description: Database schema for Applied Task 7.
 */

   SET ECHO ON

SPOOL at7_schema_output.txt


/*
 * Drop existing tables
 */

drop table if exists salesrep_drug cascade constraints purge;
drop table if exists salesrep cascade constraints purge;
drop table if exists drug cascade constraints purge;


/*
 * Create SALESREP table
 */

create table salesrep (
   slsrep_id     number(3) not null,
   slsrep_name   varchar2(50) not null,
   slsrep_mobile char(10) not null
);

comment on column salesrep.slsrep_id is
   'unique identifier for a sales representative';

comment on column salesrep.slsrep_name is
   'name of the sales representative';

comment on column salesrep.slsrep_mobile is
   'mobile phone number of the sales representative';


/*
 * Create SALESREP_DRUG table
 */

create table salesrep_drug (
   drug_code        char(6) not null,
   slsrep_id        number(3) not null,
   sd_date_assigned date not null
);

comment on column salesrep_drug.drug_code is
   'code of the drug assigned to the sales representative';

comment on column salesrep_drug.slsrep_id is
   'identifier of the sales representative assigned to the drug';

comment on column salesrep_drug.sd_date_assigned is
   'date on which the drug was assigned to the sales representative';


/*
 * Create DRUG table
 */

create table drug (
   drug_code char(6) not null,
   drug_name varchar2(50) not null,
   drug_pbs  char(1) not null
);

comment on column drug.drug_code is
   'unique code identifying a drug';

comment on column drug.drug_name is
   'name of the drug';

comment on column drug.drug_pbs is
   'PBS status of the drug';


/*
 * Add primary key constraints
 */

alter table salesrep add constraint salesrep_pk primary key ( slsrep_id );

alter table drug add constraint drug_pk primary key ( drug_code );

alter table salesrep_drug add constraint salesrep_drug_pk primary key ( drug_code,
                                                                        slsrep_id );


/*
 * Add foreign key constraints
 */

alter table salesrep_drug
   add constraint salesrep_drug_salesrep_fk foreign key ( slsrep_id )
      references salesrep ( slsrep_id );

alter table salesrep_drug
   add constraint salesrep_drug_drug_fk foreign key ( drug_code )
      references drug ( drug_code );


/*
 * Add unique constraint
 */

alter table salesrep add constraint salesrep_mobile_uk unique ( slsrep_mobile );


/*
 * Add check constraint
 */

alter table drug
   add constraint drug_pbs_ck check ( drug_pbs in ( 'Y',
                                                    'N' ) );


SPOOL OFF

SET ECHO OFF