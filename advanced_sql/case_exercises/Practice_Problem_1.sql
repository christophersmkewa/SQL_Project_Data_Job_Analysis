SELECT
    job_title_short,
    job_location,
    salary_year_avg,
    CASE
        WHEN salary_year_avg >= 75000 THEN 'High Salary'
        WHEN salary_year_avg >= 40000 THEN 'Standard Salary'
        ELSE 'Low Salary'
    END AS salary_category
FROM
    job_postings_fact
WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC;