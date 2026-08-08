WITH top_paying_jobs AS (
SELECT 
    job_id, 
    job_title, 
    job_location, 
    name AS company_name, 
    salary_year_avg
from job_postings_fact
left JOIN company_dim 
ON job_postings_fact.company_id = company_dim.company_id
where 
    salary_year_avg is not null AND
    job_location = 'San Francisco, CA' AND
    job_title_short IN ('Software Engineer', 'Data Scientist', 'Product Manager', 'UX Designer', 'DevOps Engineer')
order by salary_year_avg desc
limit 10)

select 
    top_paying_jobs.*, 
    skills_dim.skills
from top_paying_jobs
inner join skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
inner JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
order by top_paying_jobs.salary_year_avg desc;