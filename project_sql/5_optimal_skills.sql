with skills_demand as (
    select 
        skills_dim.skill_id,
        skills_dim.skills,    
        count(skills_job_dim.job_id) as job_count 
    from job_postings_fact
    inner join skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    inner JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
    WHERE job_title_short = 'Data Analyst' AND
        salary_year_avg is not null AND
        job_work_from_home = true 
    group by skills_dim.skill_id
), average_salary as (
    select 
        skills_dim.skill_id,
        skills_dim.skills,    
        round(avg(salary_year_avg),0) as avg_salary
    from job_postings_fact
    inner join skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    inner JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
    WHERE job_title_short = 'Data Analyst' AND
        salary_year_avg is not null AND
        job_work_from_home = true
    group by skills_dim.skill_id
)

select 
    skills_demand.skill_id,
    skills_demand.skills,
    skills_demand.job_count,
    average_salary.avg_salary
from skills_demand
inner join average_salary ON skills_demand.skill_id = average_salary.skill_id
where job_count > 10
order by 
    average_salary.avg_salary desc,
    skills_demand.job_count desc
limit 25;