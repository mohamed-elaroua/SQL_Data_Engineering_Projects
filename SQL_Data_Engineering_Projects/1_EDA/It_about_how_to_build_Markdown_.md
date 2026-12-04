# HEADING 1
## HEADING 2
### HEADING 3


Normal text  
**Bold text**  
*Italics text*  
`This code`  

- Bullet 1
- Bullet 2

1. number1
2. number 2  

[Link Text](https://google.com) 
![Alt Text](/SQL_Data_Engineering_Projects\Images\1_1_Project1_EDA.png)

```sql
select 
   sd.skills,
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
limit 10;

```


