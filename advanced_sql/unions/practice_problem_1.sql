WITH skillz AS ( -- Coresponding skill and skill type
    SELECT
        job_id,
        skills,
        type
    FROM
        skills_job_dim AS job_skills
    LEFT JOIN skills_dim AS skill
        ON job_skills.skill_id = skill.skill_id
)
SELECT
    job_title_short,
    skills,
    type
    --salary_year_avg
    --job_posted_date
FROM skillz
INNER JOIN job_postings_fact AS jobs_info
    ON jobs_info.job_id = skillz.job_id
WHERE
    salary_year_avg > 70000
    AND EXTRACT(QUARTER FROM job_posted_date) = 1;
--ORDER BY job_posted_date;
--ORDER BY salary_year_avg ASC;