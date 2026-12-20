SELECT
    company_name,
    job_postings,
   CASE
        WHEN job_postings < 10 THEN 'Small'
        WHEN job_postings BETWEEN 10 AND 50 THEN 'Medium'
        WHEN job_postings > 50 THEN 'Large'
        ELSE 'Other'
    END AS size_category
FROM ( --Subquery start
    SELECT
        company_dim.name AS company_name,
        COUNT(job_postings_fact.job_id) AS job_postings
    FROM job_postings_fact
    LEFT JOIN company_dim
        ON job_postings_fact.company_id = company_dim.company_id
    GROUP BY company_name --?? Change to long form??
) AS company_jobs
ORDER BY job_postings DESC
LIMIT 2000;
-- Subquery end
