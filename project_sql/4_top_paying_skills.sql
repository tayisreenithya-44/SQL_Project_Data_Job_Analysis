select 
    skills_dim.skills,    
    round(avg(salary_year_avg),0) as avg_salary
from job_postings_fact
inner join skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
inner JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
WHERE job_title_short = 'Data Analyst' AND
      salary_year_avg is not null AND
      job_work_from_home = true
group by skills_dim.skills
order by avg_salary desc
limit 25;