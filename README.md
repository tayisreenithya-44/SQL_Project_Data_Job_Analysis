### check this out
1. [top_paying_jobs](/project_sql/1_top_paying_jobs.sql)

```sql
SELECT job_id, job_title, job_location AS company_name, salary_year_avg
from job_postings_fact
left JOIN company_dim 
ON job_postings_fact.company_id = company_dim.company_id
where salary_year_avg is not null AND
job_location = 'San Francisco, CA' AND
job_title_short IN ('Software Engineer', 'Data Scientist', 'Product Manager', 'UX Designer', 'DevOps Engineer')
order by salary_year_avg desc
limit 10;
```