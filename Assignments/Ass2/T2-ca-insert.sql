/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T2-ca-insert.sql

--Student ID: 36606936
--Student Name: Haoran Qin

/*
Indicate if AI was used (Yes/No): Yes

If AI was used, you must clearly acknowledge the source following Monash Guidelines
(https://www.monash.edu/student-academic-success/ai-hub/acknowledging-the-use-of-ai)

AI and GenAI Acknowledgement and Prompts:
OpenAI Codex (https://openai.com/codex/), used on 27 October 2026.
AI assisted with designing the sample data, generating INSERT statements,
and checking counts, relationships, collection schedules and query coverage.
User prompts (translated from Chinese):
1. Complete Task 2 by designing property, bin and collection test data covering
   ordinary collections, replacements and overweight bins, and ensure later
   queries return results.
2. Use twice the minimum requirements.

*/

-- Run after ca-schema-insert.sql and T1-ca-schema.sql on a fresh schema.
-- All rows below form ONE transaction; only the final COMMIT saves them.
-- 50 properties: 10 per authority; 40 have bins and 10 have no bins.
-- 136 bins: 122 original bins plus 14 replacements covering D, F, P and S.
-- 244 pickup records: 122 active bins each have two scheduled attempts.
-- 10 first attempts are overweight; their next scheduled attempts succeed.
-- Overweight bins are not collected, so bc_kgs is NULL, not a charged weight.
-- Dates describe a sample September-November 2026 operating period.
-- IDs stay below 500, leaving the Task 3 sequences' starting values available.

--------------------------------------
--INSERT INTO property
--------------------------------------

-- Borough of Queenscliffe: the last two properties have no bins.
insert into property (prop_id, prop_address, auth_name)
values (1, '10 Hesse Street, Queenscliff', 'Borough of Queenscliffe');

insert into property (prop_id, prop_address, auth_name)
values (2, '12 Learmonth Street, Queenscliff', 'Borough of Queenscliffe');

insert into property (prop_id, prop_address, auth_name)
values (3, '14 Gellibrand Street, Queenscliff', 'Borough of Queenscliffe');

insert into property (prop_id, prop_address, auth_name)
values (4, '16 Flinders Street, Queenscliff', 'Borough of Queenscliffe');

insert into property (prop_id, prop_address, auth_name)
values (5, '18 King Street, Queenscliff', 'Borough of Queenscliffe');

insert into property (prop_id, prop_address, auth_name)
values (6, '20 Hesse Street, Queenscliff', 'Borough of Queenscliffe');

insert into property (prop_id, prop_address, auth_name)
values (7, '22 Learmonth Street, Queenscliff', 'Borough of Queenscliffe');

insert into property (prop_id, prop_address, auth_name)
values (8, '24 Gellibrand Street, Queenscliff', 'Borough of Queenscliffe');

insert into property (prop_id, prop_address, auth_name)
values (9, '26 Flinders Street, Queenscliff', 'Borough of Queenscliffe');

insert into property (prop_id, prop_address, auth_name)
values (10, '28 King Street, Queenscliff', 'Borough of Queenscliffe');

-- Shire of Yarra Ranges: the last two properties have no bins.
insert into property (prop_id, prop_address, auth_name)
values (11, '10 Main Street, Lilydale', 'Shire of Yarra Ranges');

insert into property (prop_id, prop_address, auth_name)
values (12, '12 Maroondah Highway, Healesville', 'Shire of Yarra Ranges');

insert into property (prop_id, prop_address, auth_name)
values (13, '14 Bell Street, Yarra Glen', 'Shire of Yarra Ranges');

insert into property (prop_id, prop_address, auth_name)
values (14, '16 Warburton Highway, Seville', 'Shire of Yarra Ranges');

insert into property (prop_id, prop_address, auth_name)
values (15, '18 Monbulk Road, Belgrave', 'Shire of Yarra Ranges');

insert into property (prop_id, prop_address, auth_name)
values (16, '20 Main Street, Lilydale', 'Shire of Yarra Ranges');

insert into property (prop_id, prop_address, auth_name)
values (17, '22 Maroondah Highway, Healesville', 'Shire of Yarra Ranges');

insert into property (prop_id, prop_address, auth_name)
values (18, '24 Bell Street, Yarra Glen', 'Shire of Yarra Ranges');

insert into property (prop_id, prop_address, auth_name)
values (19, '26 Warburton Highway, Seville', 'Shire of Yarra Ranges');

insert into property (prop_id, prop_address, auth_name)
values (20, '28 Monbulk Road, Belgrave', 'Shire of Yarra Ranges');

-- City of Monash: the last two properties have no bins.
-- Task 5(d): this property has exactly one Green waste bin.
insert into property (prop_id, prop_address, auth_name)
values (21, '14 Wellington Road, Clayton', 'City of Monash');

insert into property (prop_id, prop_address, auth_name)
values (22, '12 Ferntree Gully Road, Wheelers Hill', 'City of Monash');

insert into property (prop_id, prop_address, auth_name)
values (23, '14 Springvale Road, Glen Waverley', 'City of Monash');

insert into property (prop_id, prop_address, auth_name)
values (24, '16 Stephensons Road, Mount Waverley', 'City of Monash');

insert into property (prop_id, prop_address, auth_name)
values (25, '18 Atherton Road, Oakleigh', 'City of Monash');

insert into property (prop_id, prop_address, auth_name)
values (26, '20 Wellington Road, Clayton', 'City of Monash');

insert into property (prop_id, prop_address, auth_name)
values (27, '22 Ferntree Gully Road, Wheelers Hill', 'City of Monash');

insert into property (prop_id, prop_address, auth_name)
values (28, '24 Springvale Road, Glen Waverley', 'City of Monash');

insert into property (prop_id, prop_address, auth_name)
values (29, '26 Stephensons Road, Mount Waverley', 'City of Monash');

insert into property (prop_id, prop_address, auth_name)
values (30, '28 Atherton Road, Oakleigh', 'City of Monash');

-- Shire of Mornington Peninsula: the last two properties have no bins.
insert into property (prop_id, prop_address, auth_name)
values (31, '10 Main Street, Mornington', 'Shire of Mornington Peninsula');

insert into property (prop_id, prop_address, auth_name)
values (32, '12 Ocean Beach Road, Sorrento', 'Shire of Mornington Peninsula');

insert into property (prop_id, prop_address, auth_name)
values (33, '14 Point Nepean Road, Rosebud', 'Shire of Mornington Peninsula');

insert into property (prop_id, prop_address, auth_name)
values (34, '16 High Street, Hastings', 'Shire of Mornington Peninsula');

insert into property (prop_id, prop_address, auth_name)
values (35, '18 Cook Street, Flinders', 'Shire of Mornington Peninsula');

insert into property (prop_id, prop_address, auth_name)
values (36, '20 Main Street, Mornington', 'Shire of Mornington Peninsula');

insert into property (prop_id, prop_address, auth_name)
values (37, '22 Ocean Beach Road, Sorrento', 'Shire of Mornington Peninsula');

insert into property (prop_id, prop_address, auth_name)
values (38, '24 Point Nepean Road, Rosebud', 'Shire of Mornington Peninsula');

insert into property (prop_id, prop_address, auth_name)
values (39, '26 High Street, Hastings', 'Shire of Mornington Peninsula');

insert into property (prop_id, prop_address, auth_name)
values (40, '28 Cook Street, Flinders', 'Shire of Mornington Peninsula');

-- City of Melbourne: the last two properties have no bins.
insert into property (prop_id, prop_address, auth_name)
values (41, '10 Lygon Street, Carlton', 'City of Melbourne');

insert into property (prop_id, prop_address, auth_name)
values (42, '12 Victoria Street, Carlton', 'City of Melbourne');

insert into property (prop_id, prop_address, auth_name)
values (43, '14 Errol Street, North Melbourne', 'City of Melbourne');

insert into property (prop_id, prop_address, auth_name)
values (44, '16 Rathdowne Street, Carlton', 'City of Melbourne');

insert into property (prop_id, prop_address, auth_name)
values (45, '18 Bourke Street, Melbourne', 'City of Melbourne');

insert into property (prop_id, prop_address, auth_name)
values (46, '20 Lygon Street, Carlton', 'City of Melbourne');

insert into property (prop_id, prop_address, auth_name)
values (47, '22 Victoria Street, Carlton', 'City of Melbourne');

insert into property (prop_id, prop_address, auth_name)
values (48, '24 Errol Street, North Melbourne', 'City of Melbourne');

insert into property (prop_id, prop_address, auth_name)
values (49, '26 Rathdowne Street, Carlton', 'City of Melbourne');

insert into property (prop_id, prop_address, auth_name)
values (50, '28 Bourke Street, Melbourne', 'City of Melbourne');

--------------------------------------
--INSERT INTO bin
--------------------------------------

-- Original bins: valid type/size combinations, each supplied on 1 September.
insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (1, 'CA2026000000000000000001', to_date('01-09-2026', 'DD-MM-YYYY'), null, 1, 'RC', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (2, 'CA2026000000000000000002', to_date('01-09-2026', 'DD-MM-YYYY'), null, 1, 'GW', 75, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (3, 'CA2026000000000000000003', to_date('01-09-2026', 'DD-MM-YYYY'), null, 1, 'LF', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (4, 'CA2026000000000000000004', to_date('01-09-2026', 'DD-MM-YYYY'), null, 2, 'RC', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (5, 'CA2026000000000000000005', to_date('01-09-2026', 'DD-MM-YYYY'), null, 2, 'GW', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (6, 'CA2026000000000000000006', to_date('01-09-2026', 'DD-MM-YYYY'), null, 2, 'LF', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (7, 'CA2026000000000000000007', to_date('01-09-2026', 'DD-MM-YYYY'), null, 3, 'RC', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (8, 'CA2026000000000000000008', to_date('01-09-2026', 'DD-MM-YYYY'), null, 3, 'GW', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (9, 'CA2026000000000000000009', to_date('01-09-2026', 'DD-MM-YYYY'), null, 3, 'LF', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (10, 'CA202600000000000000000A', to_date('01-09-2026', 'DD-MM-YYYY'), null, 4, 'RC', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (11, 'CA202600000000000000000B', to_date('01-09-2026', 'DD-MM-YYYY'), null, 4, 'GW', 75, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (12, 'CA202600000000000000000C', to_date('01-09-2026', 'DD-MM-YYYY'), null, 4, 'LF', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (13, 'CA202600000000000000000D', to_date('01-09-2026', 'DD-MM-YYYY'), null, 5, 'RC', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (14, 'CA202600000000000000000E', to_date('01-09-2026', 'DD-MM-YYYY'), null, 5, 'GW', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (15, 'CA202600000000000000000F', to_date('01-09-2026', 'DD-MM-YYYY'), null, 5, 'LF', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (16, 'CA2026000000000000000010', to_date('01-09-2026', 'DD-MM-YYYY'), null, 6, 'RC', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (17, 'CA2026000000000000000011', to_date('01-09-2026', 'DD-MM-YYYY'), null, 6, 'GW', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (18, 'CA2026000000000000000012', to_date('01-09-2026', 'DD-MM-YYYY'), null, 6, 'LF', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (19, 'CA2026000000000000000013', to_date('01-09-2026', 'DD-MM-YYYY'), null, 7, 'RC', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (20, 'CA2026000000000000000014', to_date('01-09-2026', 'DD-MM-YYYY'), null, 7, 'GW', 75, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (21, 'CA2026000000000000000015', to_date('01-09-2026', 'DD-MM-YYYY'), null, 7, 'LF', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (22, 'CA2026000000000000000016', to_date('01-09-2026', 'DD-MM-YYYY'), null, 8, 'RC', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (23, 'CA2026000000000000000017', to_date('01-09-2026', 'DD-MM-YYYY'), null, 8, 'GW', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (24, 'CA2026000000000000000018', to_date('01-09-2026', 'DD-MM-YYYY'), null, 8, 'LF', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (25, 'CA2026000000000000000019', to_date('01-09-2026', 'DD-MM-YYYY'), null, 11, 'RC', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (26, 'CA202600000000000000001A', to_date('01-09-2026', 'DD-MM-YYYY'), null, 11, 'GW', 75, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (27, 'CA202600000000000000001B', to_date('01-09-2026', 'DD-MM-YYYY'), null, 11, 'LF', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (28, 'CA202600000000000000001C', to_date('01-09-2026', 'DD-MM-YYYY'), null, 12, 'RC', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (29, 'CA202600000000000000001D', to_date('01-09-2026', 'DD-MM-YYYY'), null, 12, 'GW', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (30, 'CA202600000000000000001E', to_date('01-09-2026', 'DD-MM-YYYY'), null, 12, 'LF', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (31, 'CA202600000000000000001F', to_date('01-09-2026', 'DD-MM-YYYY'), null, 13, 'RC', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (32, 'CA2026000000000000000020', to_date('01-09-2026', 'DD-MM-YYYY'), null, 13, 'GW', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (33, 'CA2026000000000000000021', to_date('01-09-2026', 'DD-MM-YYYY'), null, 13, 'LF', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (34, 'CA2026000000000000000022', to_date('01-09-2026', 'DD-MM-YYYY'), null, 14, 'RC', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (35, 'CA2026000000000000000023', to_date('01-09-2026', 'DD-MM-YYYY'), null, 14, 'GW', 75, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (36, 'CA2026000000000000000024', to_date('01-09-2026', 'DD-MM-YYYY'), null, 14, 'LF', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (37, 'CA2026000000000000000025', to_date('01-09-2026', 'DD-MM-YYYY'), null, 15, 'RC', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (38, 'CA2026000000000000000026', to_date('01-09-2026', 'DD-MM-YYYY'), null, 15, 'GW', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (39, 'CA2026000000000000000027', to_date('01-09-2026', 'DD-MM-YYYY'), null, 15, 'LF', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (40, 'CA2026000000000000000028', to_date('01-09-2026', 'DD-MM-YYYY'), null, 16, 'RC', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (41, 'CA2026000000000000000029', to_date('01-09-2026', 'DD-MM-YYYY'), null, 16, 'GW', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (42, 'CA202600000000000000002A', to_date('01-09-2026', 'DD-MM-YYYY'), null, 16, 'LF', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (43, 'CA202600000000000000002B', to_date('01-09-2026', 'DD-MM-YYYY'), null, 17, 'RC', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (44, 'CA202600000000000000002C', to_date('01-09-2026', 'DD-MM-YYYY'), null, 17, 'GW', 75, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (45, 'CA202600000000000000002D', to_date('01-09-2026', 'DD-MM-YYYY'), null, 17, 'LF', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (46, 'CA202600000000000000002E', to_date('01-09-2026', 'DD-MM-YYYY'), null, 18, 'RC', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (47, 'CA202600000000000000002F', to_date('01-09-2026', 'DD-MM-YYYY'), null, 18, 'GW', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (48, 'CA2026000000000000000030', to_date('01-09-2026', 'DD-MM-YYYY'), null, 18, 'LF', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (49, 'CA2026000000000000000031', to_date('01-09-2026', 'DD-MM-YYYY'), null, 21, 'RC', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (50, 'CA2026000000000000000032', to_date('01-09-2026', 'DD-MM-YYYY'), null, 21, 'GW', 75, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (51, 'CA2026000000000000000033', to_date('01-09-2026', 'DD-MM-YYYY'), null, 21, 'LF', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (52, 'CA2026000000000000000034', to_date('01-09-2026', 'DD-MM-YYYY'), null, 22, 'RC', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (53, 'CA2026000000000000000035', to_date('01-09-2026', 'DD-MM-YYYY'), null, 22, 'GW', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (54, 'CA2026000000000000000036', to_date('01-09-2026', 'DD-MM-YYYY'), null, 22, 'LF', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (55, 'CA2026000000000000000037', to_date('01-09-2026', 'DD-MM-YYYY'), null, 23, 'RC', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (56, 'CA2026000000000000000038', to_date('01-09-2026', 'DD-MM-YYYY'), null, 23, 'GW', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (57, 'CA2026000000000000000039', to_date('01-09-2026', 'DD-MM-YYYY'), null, 23, 'LF', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (58, 'CA202600000000000000003A', to_date('01-09-2026', 'DD-MM-YYYY'), null, 24, 'RC', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (59, 'CA202600000000000000003B', to_date('01-09-2026', 'DD-MM-YYYY'), null, 24, 'GW', 75, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (60, 'CA202600000000000000003C', to_date('01-09-2026', 'DD-MM-YYYY'), null, 24, 'LF', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (61, 'CA202600000000000000003D', to_date('01-09-2026', 'DD-MM-YYYY'), null, 25, 'RC', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (62, 'CA202600000000000000003E', to_date('01-09-2026', 'DD-MM-YYYY'), null, 25, 'GW', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (63, 'CA202600000000000000003F', to_date('01-09-2026', 'DD-MM-YYYY'), null, 25, 'LF', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (64, 'CA2026000000000000000040', to_date('01-09-2026', 'DD-MM-YYYY'), null, 26, 'RC', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (65, 'CA2026000000000000000041', to_date('01-09-2026', 'DD-MM-YYYY'), null, 26, 'GW', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (66, 'CA2026000000000000000042', to_date('01-09-2026', 'DD-MM-YYYY'), null, 26, 'LF', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (67, 'CA2026000000000000000043', to_date('01-09-2026', 'DD-MM-YYYY'), null, 27, 'RC', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (68, 'CA2026000000000000000044', to_date('01-09-2026', 'DD-MM-YYYY'), null, 27, 'GW', 75, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (69, 'CA2026000000000000000045', to_date('01-09-2026', 'DD-MM-YYYY'), null, 27, 'LF', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (70, 'CA2026000000000000000046', to_date('01-09-2026', 'DD-MM-YYYY'), null, 28, 'RC', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (71, 'CA2026000000000000000047', to_date('01-09-2026', 'DD-MM-YYYY'), null, 28, 'GW', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (72, 'CA2026000000000000000048', to_date('01-09-2026', 'DD-MM-YYYY'), null, 28, 'LF', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (73, 'CA2026000000000000000049', to_date('01-09-2026', 'DD-MM-YYYY'), null, 31, 'RC', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (74, 'CA202600000000000000004A', to_date('01-09-2026', 'DD-MM-YYYY'), null, 31, 'GW', 75, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (75, 'CA202600000000000000004B', to_date('01-09-2026', 'DD-MM-YYYY'), null, 31, 'LF', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (76, 'CA202600000000000000004C', to_date('01-09-2026', 'DD-MM-YYYY'), null, 31, 'RG', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (77, 'CA202600000000000000004D', to_date('01-09-2026', 'DD-MM-YYYY'), null, 32, 'RC', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (78, 'CA202600000000000000004E', to_date('01-09-2026', 'DD-MM-YYYY'), null, 32, 'GW', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (79, 'CA202600000000000000004F', to_date('01-09-2026', 'DD-MM-YYYY'), null, 32, 'LF', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (80, 'CA2026000000000000000050', to_date('01-09-2026', 'DD-MM-YYYY'), null, 33, 'RC', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (81, 'CA2026000000000000000051', to_date('01-09-2026', 'DD-MM-YYYY'), null, 33, 'GW', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (82, 'CA2026000000000000000052', to_date('01-09-2026', 'DD-MM-YYYY'), null, 33, 'LF', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (83, 'CA2026000000000000000053', to_date('01-09-2026', 'DD-MM-YYYY'), null, 34, 'RC', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (84, 'CA2026000000000000000054', to_date('01-09-2026', 'DD-MM-YYYY'), null, 34, 'GW', 75, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (85, 'CA2026000000000000000055', to_date('01-09-2026', 'DD-MM-YYYY'), null, 34, 'LF', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (86, 'CA2026000000000000000056', to_date('01-09-2026', 'DD-MM-YYYY'), null, 35, 'RC', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (87, 'CA2026000000000000000057', to_date('01-09-2026', 'DD-MM-YYYY'), null, 35, 'GW', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (88, 'CA2026000000000000000058', to_date('01-09-2026', 'DD-MM-YYYY'), null, 35, 'LF', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (89, 'CA2026000000000000000059', to_date('01-09-2026', 'DD-MM-YYYY'), null, 36, 'RC', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (90, 'CA202600000000000000005A', to_date('01-09-2026', 'DD-MM-YYYY'), null, 36, 'GW', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (91, 'CA202600000000000000005B', to_date('01-09-2026', 'DD-MM-YYYY'), null, 36, 'LF', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (92, 'CA202600000000000000005C', to_date('01-09-2026', 'DD-MM-YYYY'), null, 37, 'RC', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (93, 'CA202600000000000000005D', to_date('01-09-2026', 'DD-MM-YYYY'), null, 37, 'GW', 75, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (94, 'CA202600000000000000005E', to_date('01-09-2026', 'DD-MM-YYYY'), null, 37, 'LF', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (95, 'CA202600000000000000005F', to_date('01-09-2026', 'DD-MM-YYYY'), null, 38, 'RC', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (96, 'CA2026000000000000000060', to_date('01-09-2026', 'DD-MM-YYYY'), null, 38, 'GW', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (97, 'CA2026000000000000000061', to_date('01-09-2026', 'DD-MM-YYYY'), null, 38, 'LF', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (98, 'CA2026000000000000000062', to_date('01-09-2026', 'DD-MM-YYYY'), null, 41, 'RC', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (99, 'CA2026000000000000000063', to_date('01-09-2026', 'DD-MM-YYYY'), null, 41, 'GW', 75, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (100, 'CA2026000000000000000064', to_date('01-09-2026', 'DD-MM-YYYY'), null, 41, 'LF', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (101, 'CA2026000000000000000065', to_date('01-09-2026', 'DD-MM-YYYY'), null, 41, 'RG', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (102, 'CA2026000000000000000066', to_date('01-09-2026', 'DD-MM-YYYY'), null, 42, 'RC', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (103, 'CA2026000000000000000067', to_date('01-09-2026', 'DD-MM-YYYY'), null, 42, 'GW', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (104, 'CA2026000000000000000068', to_date('01-09-2026', 'DD-MM-YYYY'), null, 42, 'LF', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (105, 'CA2026000000000000000069', to_date('01-09-2026', 'DD-MM-YYYY'), null, 43, 'RC', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (106, 'CA202600000000000000006A', to_date('01-09-2026', 'DD-MM-YYYY'), null, 43, 'GW', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (107, 'CA202600000000000000006B', to_date('01-09-2026', 'DD-MM-YYYY'), null, 43, 'LF', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (108, 'CA202600000000000000006C', to_date('01-09-2026', 'DD-MM-YYYY'), null, 44, 'RC', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (109, 'CA202600000000000000006D', to_date('01-09-2026', 'DD-MM-YYYY'), null, 44, 'GW', 75, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (110, 'CA202600000000000000006E', to_date('01-09-2026', 'DD-MM-YYYY'), null, 44, 'LF', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (111, 'CA202600000000000000006F', to_date('01-09-2026', 'DD-MM-YYYY'), null, 45, 'RC', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (112, 'CA2026000000000000000070', to_date('01-09-2026', 'DD-MM-YYYY'), null, 45, 'GW', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (113, 'CA2026000000000000000071', to_date('01-09-2026', 'DD-MM-YYYY'), null, 45, 'LF', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (114, 'CA2026000000000000000072', to_date('01-09-2026', 'DD-MM-YYYY'), null, 46, 'RC', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (115, 'CA2026000000000000000073', to_date('01-09-2026', 'DD-MM-YYYY'), null, 46, 'GW', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (116, 'CA2026000000000000000074', to_date('01-09-2026', 'DD-MM-YYYY'), null, 46, 'LF', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (117, 'CA2026000000000000000075', to_date('01-09-2026', 'DD-MM-YYYY'), null, 47, 'RC', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (118, 'CA2026000000000000000076', to_date('01-09-2026', 'DD-MM-YYYY'), null, 47, 'GW', 75, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (119, 'CA2026000000000000000077', to_date('01-09-2026', 'DD-MM-YYYY'), null, 47, 'LF', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (120, 'CA2026000000000000000078', to_date('01-09-2026', 'DD-MM-YYYY'), null, 48, 'RC', 240, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (121, 'CA2026000000000000000079', to_date('01-09-2026', 'DD-MM-YYYY'), null, 48, 'GW', 100, null);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (122, 'CA202600000000000000007A', to_date('01-09-2026', 'DD-MM-YYYY'), null, 48, 'LF', 240, null);

-- Replacement bins retain the original property, waste type and size.
-- The previous bin always exists before its replacement is inserted.
-- Properties 11 and 31 each have four supplied RC bins (including history),
-- ensuring Task 5(c) returns results even when counting per waste type.
insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (123, 'CA202600000000000000007B', to_date('08-09-2026', 'DD-MM-YYYY'), 'D', 1, 'RC', 100, 1);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (124, 'CA202600000000000000007C', to_date('08-09-2026', 'DD-MM-YYYY'), 'F', 2, 'LF', 240, 6);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (125, 'CA202600000000000000007D', to_date('08-09-2026', 'DD-MM-YYYY'), 'P', 11, 'RC', 100, 25);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (126, 'CA202600000000000000007E', to_date('15-09-2026', 'DD-MM-YYYY'), 'S', 11, 'RC', 100, 125);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (127, 'CA202600000000000000007F', to_date('22-09-2026', 'DD-MM-YYYY'), 'D', 11, 'RC', 100, 126);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (128, 'CA2026000000000000000080', to_date('08-09-2026', 'DD-MM-YYYY'), 'F', 12, 'LF', 240, 30);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (129, 'CA2026000000000000000081', to_date('08-09-2026', 'DD-MM-YYYY'), 'P', 21, 'RC', 100, 49);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (130, 'CA2026000000000000000082', to_date('08-09-2026', 'DD-MM-YYYY'), 'S', 22, 'LF', 240, 54);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (131, 'CA2026000000000000000083', to_date('08-09-2026', 'DD-MM-YYYY'), 'D', 31, 'RC', 100, 73);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (132, 'CA2026000000000000000084', to_date('15-09-2026', 'DD-MM-YYYY'), 'F', 31, 'RC', 100, 131);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (133, 'CA2026000000000000000085', to_date('22-09-2026', 'DD-MM-YYYY'), 'P', 31, 'RC', 100, 132);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (134, 'CA2026000000000000000086', to_date('08-09-2026', 'DD-MM-YYYY'), 'S', 32, 'LF', 240, 79);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (135, 'CA2026000000000000000087', to_date('08-09-2026', 'DD-MM-YYYY'), 'D', 41, 'RC', 100, 98);

insert into bin (bin_id, bin_rfid, bin_supply_date, bin_replace_reason, prop_id, wt_id, bt_size, prev_bin_id)
values (136, 'CA2026000000000000000088', to_date('08-09-2026', 'DD-MM-YYYY'), 'F', 42, 'LF', 240, 104);

--------------------------------------
--INSERT INTO bin_collect
--------------------------------------

-- Dates and contract-waste IDs match the supplied COLLECTION schedules.
-- Borough of Queenscliffe
insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (123, to_date('01-10-2026', 'DD-MM-YYYY'), 13.1, 'N', 1);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (123, to_date('15-10-2026', 'DD-MM-YYYY'), 14.4, 'N', 1);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (2, to_date('08-10-2026', 'DD-MM-YYYY'), 9.4, 'N', 2);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (2, to_date('22-10-2026', 'DD-MM-YYYY'), 10.7, 'N', 2);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (3, to_date('02-10-2026', 'DD-MM-YYYY'), null, 'Y', 3);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (3, to_date('09-10-2026', 'DD-MM-YYYY'), 11.4, 'N', 3);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (4, to_date('01-10-2026', 'DD-MM-YYYY'), 10.8, 'N', 1);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (4, to_date('15-10-2026', 'DD-MM-YYYY'), 12.1, 'N', 1);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (5, to_date('08-10-2026', 'DD-MM-YYYY'), 11.5, 'N', 2);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (5, to_date('22-10-2026', 'DD-MM-YYYY'), 12.8, 'N', 2);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (124, to_date('02-10-2026', 'DD-MM-YYYY'), null, 'Y', 3);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (124, to_date('09-10-2026', 'DD-MM-YYYY'), 15.1, 'N', 3);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (7, to_date('01-10-2026', 'DD-MM-YYYY'), 12.9, 'N', 1);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (7, to_date('15-10-2026', 'DD-MM-YYYY'), 14.2, 'N', 1);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (8, to_date('08-10-2026', 'DD-MM-YYYY'), 13.6, 'N', 2);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (8, to_date('22-10-2026', 'DD-MM-YYYY'), 14.9, 'N', 2);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (9, to_date('02-10-2026', 'DD-MM-YYYY'), 14.3, 'N', 3);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (9, to_date('09-10-2026', 'DD-MM-YYYY'), 15.6, 'N', 3);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (10, to_date('01-10-2026', 'DD-MM-YYYY'), 15.0, 'N', 1);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (10, to_date('15-10-2026', 'DD-MM-YYYY'), 16.3, 'N', 1);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (11, to_date('08-10-2026', 'DD-MM-YYYY'), 15.7, 'N', 2);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (11, to_date('22-10-2026', 'DD-MM-YYYY'), 17.0, 'N', 2);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (12, to_date('02-10-2026', 'DD-MM-YYYY'), 16.4, 'N', 3);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (12, to_date('09-10-2026', 'DD-MM-YYYY'), 17.7, 'N', 3);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (13, to_date('01-10-2026', 'DD-MM-YYYY'), 17.1, 'N', 1);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (13, to_date('15-10-2026', 'DD-MM-YYYY'), 18.4, 'N', 1);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (14, to_date('08-10-2026', 'DD-MM-YYYY'), 17.8, 'N', 2);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (14, to_date('22-10-2026', 'DD-MM-YYYY'), 19.1, 'N', 2);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (15, to_date('02-10-2026', 'DD-MM-YYYY'), 18.5, 'N', 3);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (15, to_date('09-10-2026', 'DD-MM-YYYY'), 19.8, 'N', 3);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (16, to_date('01-10-2026', 'DD-MM-YYYY'), 19.2, 'N', 1);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (16, to_date('15-10-2026', 'DD-MM-YYYY'), 20.5, 'N', 1);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (17, to_date('08-10-2026', 'DD-MM-YYYY'), 19.9, 'N', 2);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (17, to_date('22-10-2026', 'DD-MM-YYYY'), 21.2, 'N', 2);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (18, to_date('02-10-2026', 'DD-MM-YYYY'), 20.6, 'N', 3);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (18, to_date('09-10-2026', 'DD-MM-YYYY'), 21.9, 'N', 3);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (19, to_date('01-10-2026', 'DD-MM-YYYY'), 21.3, 'N', 1);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (19, to_date('15-10-2026', 'DD-MM-YYYY'), 22.6, 'N', 1);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (20, to_date('08-10-2026', 'DD-MM-YYYY'), 22.0, 'N', 2);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (20, to_date('22-10-2026', 'DD-MM-YYYY'), 23.3, 'N', 2);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (21, to_date('02-10-2026', 'DD-MM-YYYY'), 22.7, 'N', 3);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (21, to_date('09-10-2026', 'DD-MM-YYYY'), 24.0, 'N', 3);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (22, to_date('01-10-2026', 'DD-MM-YYYY'), 23.4, 'N', 1);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (22, to_date('15-10-2026', 'DD-MM-YYYY'), 24.7, 'N', 1);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (23, to_date('08-10-2026', 'DD-MM-YYYY'), 24.1, 'N', 2);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (23, to_date('22-10-2026', 'DD-MM-YYYY'), 25.4, 'N', 2);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (24, to_date('02-10-2026', 'DD-MM-YYYY'), 24.8, 'N', 3);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (24, to_date('09-10-2026', 'DD-MM-YYYY'), 26.1, 'N', 3);

-- Shire of Yarra Ranges
insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (127, to_date('05-10-2026', 'DD-MM-YYYY'), 15.9, 'N', 7);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (127, to_date('19-10-2026', 'DD-MM-YYYY'), 17.2, 'N', 7);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (26, to_date('12-10-2026', 'DD-MM-YYYY'), 26.2, 'N', 8);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (26, to_date('26-10-2026', 'DD-MM-YYYY'), 27.5, 'N', 8);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (27, to_date('01-10-2026', 'DD-MM-YYYY'), null, 'Y', 9);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (27, to_date('08-10-2026', 'DD-MM-YYYY'), 28.2, 'N', 9);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (28, to_date('05-10-2026', 'DD-MM-YYYY'), 27.6, 'N', 7);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (28, to_date('19-10-2026', 'DD-MM-YYYY'), 28.9, 'N', 7);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (29, to_date('12-10-2026', 'DD-MM-YYYY'), 28.3, 'N', 8);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (29, to_date('26-10-2026', 'DD-MM-YYYY'), 29.6, 'N', 8);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (128, to_date('01-10-2026', 'DD-MM-YYYY'), null, 'Y', 9);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (128, to_date('08-10-2026', 'DD-MM-YYYY'), 17.9, 'N', 9);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (31, to_date('05-10-2026', 'DD-MM-YYYY'), 29.7, 'N', 7);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (31, to_date('19-10-2026', 'DD-MM-YYYY'), 31.0, 'N', 7);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (32, to_date('12-10-2026', 'DD-MM-YYYY'), 30.4, 'N', 8);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (32, to_date('26-10-2026', 'DD-MM-YYYY'), 31.7, 'N', 8);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (33, to_date('01-10-2026', 'DD-MM-YYYY'), 31.1, 'N', 9);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (33, to_date('08-10-2026', 'DD-MM-YYYY'), 32.4, 'N', 9);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (34, to_date('05-10-2026', 'DD-MM-YYYY'), 31.8, 'N', 7);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (34, to_date('19-10-2026', 'DD-MM-YYYY'), 33.1, 'N', 7);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (35, to_date('12-10-2026', 'DD-MM-YYYY'), 32.5, 'N', 8);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (35, to_date('26-10-2026', 'DD-MM-YYYY'), 33.8, 'N', 8);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (36, to_date('01-10-2026', 'DD-MM-YYYY'), 33.2, 'N', 9);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (36, to_date('08-10-2026', 'DD-MM-YYYY'), 34.5, 'N', 9);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (37, to_date('05-10-2026', 'DD-MM-YYYY'), 33.9, 'N', 7);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (37, to_date('19-10-2026', 'DD-MM-YYYY'), 8.2, 'N', 7);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (38, to_date('12-10-2026', 'DD-MM-YYYY'), 34.6, 'N', 8);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (38, to_date('26-10-2026', 'DD-MM-YYYY'), 8.9, 'N', 8);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (39, to_date('01-10-2026', 'DD-MM-YYYY'), 8.3, 'N', 9);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (39, to_date('08-10-2026', 'DD-MM-YYYY'), 9.6, 'N', 9);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (40, to_date('05-10-2026', 'DD-MM-YYYY'), 9.0, 'N', 7);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (40, to_date('19-10-2026', 'DD-MM-YYYY'), 10.3, 'N', 7);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (41, to_date('12-10-2026', 'DD-MM-YYYY'), 9.7, 'N', 8);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (41, to_date('26-10-2026', 'DD-MM-YYYY'), 11.0, 'N', 8);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (42, to_date('01-10-2026', 'DD-MM-YYYY'), 10.4, 'N', 9);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (42, to_date('08-10-2026', 'DD-MM-YYYY'), 11.7, 'N', 9);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (43, to_date('05-10-2026', 'DD-MM-YYYY'), 11.1, 'N', 7);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (43, to_date('19-10-2026', 'DD-MM-YYYY'), 12.4, 'N', 7);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (44, to_date('12-10-2026', 'DD-MM-YYYY'), 11.8, 'N', 8);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (44, to_date('26-10-2026', 'DD-MM-YYYY'), 13.1, 'N', 8);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (45, to_date('01-10-2026', 'DD-MM-YYYY'), 12.5, 'N', 9);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (45, to_date('08-10-2026', 'DD-MM-YYYY'), 13.8, 'N', 9);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (46, to_date('05-10-2026', 'DD-MM-YYYY'), 13.2, 'N', 7);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (46, to_date('19-10-2026', 'DD-MM-YYYY'), 14.5, 'N', 7);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (47, to_date('12-10-2026', 'DD-MM-YYYY'), 13.9, 'N', 8);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (47, to_date('26-10-2026', 'DD-MM-YYYY'), 15.2, 'N', 8);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (48, to_date('01-10-2026', 'DD-MM-YYYY'), 14.6, 'N', 9);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (48, to_date('08-10-2026', 'DD-MM-YYYY'), 15.9, 'N', 9);

-- City of Monash
insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (129, to_date('06-10-2026', 'DD-MM-YYYY'), 17.3, 'N', 13);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (129, to_date('20-10-2026', 'DD-MM-YYYY'), 18.6, 'N', 13);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (50, to_date('07-10-2026', 'DD-MM-YYYY'), 16.0, 'N', 14);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (50, to_date('14-10-2026', 'DD-MM-YYYY'), 17.3, 'N', 14);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (51, to_date('13-10-2026', 'DD-MM-YYYY'), null, 'Y', 15);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (51, to_date('27-10-2026', 'DD-MM-YYYY'), 18.0, 'N', 15);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (52, to_date('06-10-2026', 'DD-MM-YYYY'), 17.4, 'N', 13);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (52, to_date('20-10-2026', 'DD-MM-YYYY'), 18.7, 'N', 13);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (53, to_date('07-10-2026', 'DD-MM-YYYY'), 18.1, 'N', 14);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (53, to_date('14-10-2026', 'DD-MM-YYYY'), 19.4, 'N', 14);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (130, to_date('13-10-2026', 'DD-MM-YYYY'), null, 'Y', 15);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (130, to_date('27-10-2026', 'DD-MM-YYYY'), 19.3, 'N', 15);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (55, to_date('06-10-2026', 'DD-MM-YYYY'), 19.5, 'N', 13);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (55, to_date('20-10-2026', 'DD-MM-YYYY'), 20.8, 'N', 13);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (56, to_date('07-10-2026', 'DD-MM-YYYY'), 20.2, 'N', 14);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (56, to_date('14-10-2026', 'DD-MM-YYYY'), 21.5, 'N', 14);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (57, to_date('13-10-2026', 'DD-MM-YYYY'), 20.9, 'N', 15);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (57, to_date('27-10-2026', 'DD-MM-YYYY'), 22.2, 'N', 15);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (58, to_date('06-10-2026', 'DD-MM-YYYY'), 21.6, 'N', 13);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (58, to_date('20-10-2026', 'DD-MM-YYYY'), 22.9, 'N', 13);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (59, to_date('07-10-2026', 'DD-MM-YYYY'), 22.3, 'N', 14);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (59, to_date('14-10-2026', 'DD-MM-YYYY'), 23.6, 'N', 14);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (60, to_date('13-10-2026', 'DD-MM-YYYY'), 23.0, 'N', 15);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (60, to_date('27-10-2026', 'DD-MM-YYYY'), 24.3, 'N', 15);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (61, to_date('06-10-2026', 'DD-MM-YYYY'), 23.7, 'N', 13);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (61, to_date('20-10-2026', 'DD-MM-YYYY'), 25.0, 'N', 13);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (62, to_date('07-10-2026', 'DD-MM-YYYY'), 24.4, 'N', 14);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (62, to_date('14-10-2026', 'DD-MM-YYYY'), 25.7, 'N', 14);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (63, to_date('13-10-2026', 'DD-MM-YYYY'), 25.1, 'N', 15);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (63, to_date('27-10-2026', 'DD-MM-YYYY'), 26.4, 'N', 15);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (64, to_date('06-10-2026', 'DD-MM-YYYY'), 25.8, 'N', 13);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (64, to_date('20-10-2026', 'DD-MM-YYYY'), 27.1, 'N', 13);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (65, to_date('07-10-2026', 'DD-MM-YYYY'), 26.5, 'N', 14);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (65, to_date('14-10-2026', 'DD-MM-YYYY'), 27.8, 'N', 14);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (66, to_date('13-10-2026', 'DD-MM-YYYY'), 27.2, 'N', 15);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (66, to_date('27-10-2026', 'DD-MM-YYYY'), 28.5, 'N', 15);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (67, to_date('06-10-2026', 'DD-MM-YYYY'), 27.9, 'N', 13);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (67, to_date('20-10-2026', 'DD-MM-YYYY'), 29.2, 'N', 13);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (68, to_date('07-10-2026', 'DD-MM-YYYY'), 28.6, 'N', 14);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (68, to_date('14-10-2026', 'DD-MM-YYYY'), 29.9, 'N', 14);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (69, to_date('13-10-2026', 'DD-MM-YYYY'), 29.3, 'N', 15);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (69, to_date('27-10-2026', 'DD-MM-YYYY'), 30.6, 'N', 15);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (70, to_date('06-10-2026', 'DD-MM-YYYY'), 30.0, 'N', 13);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (70, to_date('20-10-2026', 'DD-MM-YYYY'), 31.3, 'N', 13);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (71, to_date('07-10-2026', 'DD-MM-YYYY'), 30.7, 'N', 14);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (71, to_date('14-10-2026', 'DD-MM-YYYY'), 32.0, 'N', 14);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (72, to_date('13-10-2026', 'DD-MM-YYYY'), 31.4, 'N', 15);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (72, to_date('27-10-2026', 'DD-MM-YYYY'), 32.7, 'N', 15);

-- Shire of Mornington Peninsula
insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (133, to_date('02-10-2026', 'DD-MM-YYYY'), 20.1, 'N', 16);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (133, to_date('16-10-2026', 'DD-MM-YYYY'), 21.4, 'N', 16);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (74, to_date('03-10-2026', 'DD-MM-YYYY'), 32.8, 'N', 17);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (74, to_date('10-10-2026', 'DD-MM-YYYY'), 34.1, 'N', 17);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (75, to_date('05-10-2026', 'DD-MM-YYYY'), null, 'Y', 18);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (75, to_date('12-10-2026', 'DD-MM-YYYY'), 34.8, 'N', 18);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (76, to_date('01-10-2026', 'DD-MM-YYYY'), 34.2, 'N', 19);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (76, to_date('01-11-2026', 'DD-MM-YYYY'), 8.5, 'N', 19);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (77, to_date('02-10-2026', 'DD-MM-YYYY'), 34.9, 'N', 16);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (77, to_date('16-10-2026', 'DD-MM-YYYY'), 9.2, 'N', 16);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (78, to_date('03-10-2026', 'DD-MM-YYYY'), 8.6, 'N', 17);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (78, to_date('10-10-2026', 'DD-MM-YYYY'), 9.9, 'N', 17);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (134, to_date('05-10-2026', 'DD-MM-YYYY'), null, 'Y', 18);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (134, to_date('12-10-2026', 'DD-MM-YYYY'), 22.1, 'N', 18);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (80, to_date('02-10-2026', 'DD-MM-YYYY'), 10.0, 'N', 16);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (80, to_date('16-10-2026', 'DD-MM-YYYY'), 11.3, 'N', 16);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (81, to_date('03-10-2026', 'DD-MM-YYYY'), 10.7, 'N', 17);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (81, to_date('10-10-2026', 'DD-MM-YYYY'), 12.0, 'N', 17);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (82, to_date('05-10-2026', 'DD-MM-YYYY'), 11.4, 'N', 18);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (82, to_date('12-10-2026', 'DD-MM-YYYY'), 12.7, 'N', 18);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (83, to_date('02-10-2026', 'DD-MM-YYYY'), 12.1, 'N', 16);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (83, to_date('16-10-2026', 'DD-MM-YYYY'), 13.4, 'N', 16);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (84, to_date('03-10-2026', 'DD-MM-YYYY'), 12.8, 'N', 17);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (84, to_date('10-10-2026', 'DD-MM-YYYY'), 14.1, 'N', 17);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (85, to_date('05-10-2026', 'DD-MM-YYYY'), 13.5, 'N', 18);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (85, to_date('12-10-2026', 'DD-MM-YYYY'), 14.8, 'N', 18);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (86, to_date('02-10-2026', 'DD-MM-YYYY'), 14.2, 'N', 16);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (86, to_date('16-10-2026', 'DD-MM-YYYY'), 15.5, 'N', 16);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (87, to_date('03-10-2026', 'DD-MM-YYYY'), 14.9, 'N', 17);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (87, to_date('10-10-2026', 'DD-MM-YYYY'), 16.2, 'N', 17);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (88, to_date('05-10-2026', 'DD-MM-YYYY'), 15.6, 'N', 18);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (88, to_date('12-10-2026', 'DD-MM-YYYY'), 16.9, 'N', 18);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (89, to_date('02-10-2026', 'DD-MM-YYYY'), 16.3, 'N', 16);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (89, to_date('16-10-2026', 'DD-MM-YYYY'), 17.6, 'N', 16);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (90, to_date('03-10-2026', 'DD-MM-YYYY'), 17.0, 'N', 17);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (90, to_date('10-10-2026', 'DD-MM-YYYY'), 18.3, 'N', 17);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (91, to_date('05-10-2026', 'DD-MM-YYYY'), 17.7, 'N', 18);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (91, to_date('12-10-2026', 'DD-MM-YYYY'), 19.0, 'N', 18);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (92, to_date('02-10-2026', 'DD-MM-YYYY'), 18.4, 'N', 16);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (92, to_date('16-10-2026', 'DD-MM-YYYY'), 19.7, 'N', 16);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (93, to_date('03-10-2026', 'DD-MM-YYYY'), 19.1, 'N', 17);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (93, to_date('10-10-2026', 'DD-MM-YYYY'), 20.4, 'N', 17);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (94, to_date('05-10-2026', 'DD-MM-YYYY'), 19.8, 'N', 18);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (94, to_date('12-10-2026', 'DD-MM-YYYY'), 21.1, 'N', 18);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (95, to_date('02-10-2026', 'DD-MM-YYYY'), 20.5, 'N', 16);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (95, to_date('16-10-2026', 'DD-MM-YYYY'), 21.8, 'N', 16);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (96, to_date('03-10-2026', 'DD-MM-YYYY'), 21.2, 'N', 17);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (96, to_date('10-10-2026', 'DD-MM-YYYY'), 22.5, 'N', 17);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (97, to_date('05-10-2026', 'DD-MM-YYYY'), 21.9, 'N', 18);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (97, to_date('12-10-2026', 'DD-MM-YYYY'), 23.2, 'N', 18);

-- City of Melbourne
insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (135, to_date('04-10-2026', 'DD-MM-YYYY'), 21.5, 'N', 20);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (135, to_date('18-10-2026', 'DD-MM-YYYY'), 22.8, 'N', 20);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (99, to_date('04-10-2026', 'DD-MM-YYYY'), 23.3, 'N', 22);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (99, to_date('11-10-2026', 'DD-MM-YYYY'), 24.6, 'N', 22);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (100, to_date('05-10-2026', 'DD-MM-YYYY'), null, 'Y', 23);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (100, to_date('12-10-2026', 'DD-MM-YYYY'), 25.3, 'N', 23);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (101, to_date('15-10-2026', 'DD-MM-YYYY'), 24.7, 'N', 21);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (101, to_date('15-11-2026', 'DD-MM-YYYY'), 26.0, 'N', 21);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (102, to_date('04-10-2026', 'DD-MM-YYYY'), 25.4, 'N', 20);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (102, to_date('18-10-2026', 'DD-MM-YYYY'), 26.7, 'N', 20);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (103, to_date('04-10-2026', 'DD-MM-YYYY'), 26.1, 'N', 22);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (103, to_date('11-10-2026', 'DD-MM-YYYY'), 27.4, 'N', 22);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (136, to_date('05-10-2026', 'DD-MM-YYYY'), null, 'Y', 23);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (136, to_date('12-10-2026', 'DD-MM-YYYY'), 23.5, 'N', 23);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (105, to_date('04-10-2026', 'DD-MM-YYYY'), 27.5, 'N', 20);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (105, to_date('18-10-2026', 'DD-MM-YYYY'), 28.8, 'N', 20);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (106, to_date('04-10-2026', 'DD-MM-YYYY'), 28.2, 'N', 22);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (106, to_date('11-10-2026', 'DD-MM-YYYY'), 29.5, 'N', 22);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (107, to_date('05-10-2026', 'DD-MM-YYYY'), 28.9, 'N', 23);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (107, to_date('12-10-2026', 'DD-MM-YYYY'), 30.2, 'N', 23);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (108, to_date('04-10-2026', 'DD-MM-YYYY'), 29.6, 'N', 20);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (108, to_date('18-10-2026', 'DD-MM-YYYY'), 30.9, 'N', 20);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (109, to_date('04-10-2026', 'DD-MM-YYYY'), 30.3, 'N', 22);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (109, to_date('11-10-2026', 'DD-MM-YYYY'), 31.6, 'N', 22);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (110, to_date('05-10-2026', 'DD-MM-YYYY'), 31.0, 'N', 23);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (110, to_date('12-10-2026', 'DD-MM-YYYY'), 32.3, 'N', 23);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (111, to_date('04-10-2026', 'DD-MM-YYYY'), 31.7, 'N', 20);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (111, to_date('18-10-2026', 'DD-MM-YYYY'), 33.0, 'N', 20);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (112, to_date('04-10-2026', 'DD-MM-YYYY'), 32.4, 'N', 22);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (112, to_date('11-10-2026', 'DD-MM-YYYY'), 33.7, 'N', 22);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (113, to_date('05-10-2026', 'DD-MM-YYYY'), 33.1, 'N', 23);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (113, to_date('12-10-2026', 'DD-MM-YYYY'), 34.4, 'N', 23);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (114, to_date('04-10-2026', 'DD-MM-YYYY'), 33.8, 'N', 20);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (114, to_date('18-10-2026', 'DD-MM-YYYY'), 8.1, 'N', 20);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (115, to_date('04-10-2026', 'DD-MM-YYYY'), 34.5, 'N', 22);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (115, to_date('11-10-2026', 'DD-MM-YYYY'), 8.8, 'N', 22);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (116, to_date('05-10-2026', 'DD-MM-YYYY'), 8.2, 'N', 23);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (116, to_date('12-10-2026', 'DD-MM-YYYY'), 9.5, 'N', 23);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (117, to_date('04-10-2026', 'DD-MM-YYYY'), 8.9, 'N', 20);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (117, to_date('18-10-2026', 'DD-MM-YYYY'), 10.2, 'N', 20);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (118, to_date('04-10-2026', 'DD-MM-YYYY'), 9.6, 'N', 22);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (118, to_date('11-10-2026', 'DD-MM-YYYY'), 10.9, 'N', 22);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (119, to_date('05-10-2026', 'DD-MM-YYYY'), 10.3, 'N', 23);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (119, to_date('12-10-2026', 'DD-MM-YYYY'), 11.6, 'N', 23);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (120, to_date('04-10-2026', 'DD-MM-YYYY'), 11.0, 'N', 20);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (120, to_date('18-10-2026', 'DD-MM-YYYY'), 12.3, 'N', 20);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (121, to_date('04-10-2026', 'DD-MM-YYYY'), 11.7, 'N', 22);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (121, to_date('11-10-2026', 'DD-MM-YYYY'), 13.0, 'N', 22);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (122, to_date('05-10-2026', 'DD-MM-YYYY'), 12.4, 'N', 23);

insert into bin_collect (bin_id, collect_date, bc_kgs, bc_overweight, cont_waste_id)
values (122, to_date('12-10-2026', 'DD-MM-YYYY'), 13.7, 'N', 23);

-- Commit the complete initial test state together.
commit;
