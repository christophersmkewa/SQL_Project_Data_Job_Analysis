/* Write a query to find companies (including company name)
that have posted job offering health insurance, where these
postings were made in the second quarter of 2020.
Use date extraction to filter by quarter.
*/


SELECT
    company_info.name
    -- job_info.job_health_insurance,
    -- EXTRACT(MONTH FROM job_info.job_posted_date) As month
FROM job_postings_fact AS job_info
LEFT JOIN company_dim AS company_info
    ON job_info.company_id = company_info.company_id
WHERE EXTRACT(YEAR FROM job_info.job_posted_date) = 2023
  AND EXTRACT(QUARTER FROM job_info.job_posted_date) = 2
  AND job_info.job_health_insurance = TRUE;