SELECT
    skills_dim.skills,
    skills_count
FROM
    skills_dim
LEFT JOIN (
    SELECT
        skill_id,
        COUNT(skill_id) AS skills_count
    FROM skills_job_dim
    GROUP BY skill_id
    ) AS skill_counts
    ON skill_counts.skill_id = skills_dim.skill_id
ORDER BY skills_count DESC
LIMIT 5;

/*
ALTERNATIVE APPROACH BUT WITH SLIGHTLY DIFFERENT OUTPUT

SELECT
    skills_dim.skills,
    COUNT(skills_job_dim.skill_id) AS skills_count
FROM skills_dim
LEFT JOIN skills_job_dim
    ON skills_job_dim.skill_id = skills_dim.skill_id
GROUP BY
    skills_dim.skill_id,
    skills_dim.skills
LIMIT 5;
*/