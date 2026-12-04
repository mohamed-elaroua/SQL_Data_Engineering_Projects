 /*
Question: What are the highest-paying skills for data engineers?
- Calculate the median salary for each skill required in data engineer positions
- Focus on remote positions with specified salaries
- Include skill frequency to identify both salary and demand
- Why? Helps identify which skills command the highest compensation while also showing 
    how common those skills are, providing a more complete picture for skill development priorities
*/ 
select 
   sd.skills,
   MEDIAN(jpf.salary_year_avg),
   COUNT(jpf.*) as demand_count

from job_postings_fact as jpf
inner join skills_job_dim as sjd
    on jpf.job_id= sjd.job_id
inner join skills_dim as sd
    on sjd.skill_id= sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer' 
    and jpf.job_work_from_home = True  
group by 
    sd.skills  
order by demand_count desc    
limit 25; 

/*
Here's a breakdown of the highest-paying skills for Data Engineers:

Key Insights:
- Rust remains the top-paying skill at $210K median salary, though demand is still relatively limited (232 postings).
- Terraform and Golang both have high median salaries at $184K, with strong demand (Terraform: 3,248 postings; Golang: 912 postings).
- Other notable skills with both high pay and moderate-to-high frequency include:/*  */
  - Spring: $175.5K median salary (364 postings)
  - Neo4j: $170K median salary (277 postings)
  - GDPR: $169.6K median salary (582 postings)
  - GraphQL: $167.5K median salary (445 postings)
  - Kubernetes: $150.5K median salary (4,202 postings)
  - Airflow: $150K median salary (9,996 postings)
- Bitbucket, Ruby, Redis, Ansible, and Jupyter all appear in the top 25 for pay, each with hundreds of postings.
- Most skills on the list are no longer extreme statistical outliers with just a handful of postings; instead, many show consistently strong demand.

Takeaway: While the very top-paying skill (Rust) still has less demand than major cloud and data tools, most of the top-paying skills have both solid salaries and significant demand. This suggests that learning tools like Terraform, Golang, Spring, Neo4j, and especially core data engineering tools (Airflow, Kubernetes) provides a strong balance between compensation and marketability.
   
┌────────────┬─────────────────────────────┬──────────────┐
│   skills   │ median(jpf.salary_year_avg) │ demand_count │
│  varchar   │           double            │    int64     │
├────────────┼─────────────────────────────┼──────────────┤
│ sql        │                    130000.0 │        29221 │
│ python     │                    135000.0 │        28776 │
│ aws        │                 137320.3125 │        17823 │
│ azure      │                    128000.0 │        14143 │
│ spark      │                    140000.0 │        12799 │
│ airflow    │                    150000.0 │         9996 │
│ snowflake  │                    135500.0 │         8639 │
│ databricks │                    132750.0 │         8183 │
│ java       │                    135000.0 │         7267 │
│ gcp        │                    136000.0 │         6446 │
│ kafka      │                    145000.0 │         6415 │
│ scala      │               137290.484375 │         6304 │
│ redshift   │                    130000.0 │         5737 │
│ hadoop     │                    135000.0 │         5447 │
│ pyspark    │                    140000.0 │         4898 │
│ git        │                    140000.0 │         4641 │
│ power bi   │                    120000.0 │         4600 │
│ nosql      │                    134415.0 │         4514 │
│ tableau    │                    115000.0 │         4402 │
│ docker     │                    135000.0 │         4316 │
│ kubernetes │                    150500.0 │         4202 │
│ sql server │                    120000.0 │         3931 │
│ bigquery   │                    135000.0 │         3523 │
│ mongodb    │                    135750.0 │         3512 │
│ postgresql │                    122500.0 │         3360 │
└────────────┴─────────────────────────────┴──────────────┘

*/