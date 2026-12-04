select 
   job_id,
   job_title_short,
   salary_year_avg,
   company_id
from
   job_postings_fact
limit 10;


select *
from information_schema.tables
where table_catalog ='data_jobs';

PRAGMA show_tables
