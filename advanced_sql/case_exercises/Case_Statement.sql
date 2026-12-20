SELECT
    job_title_short,
    job_location,
    CASE
        WHEN job_location = 'Anywhere' THEN 'Remote'
        WHEN job_location = 'New York, NY' THEN 'Local'
        ELSE 'Onsite'
    END AS location_category
FROM job_postings_fact;

/*

Label new column as follows:
- 'Anywhere' jobs as 'remote'
- 'New York, NY' jobs as 'local'
- Otherwise 'Onsite'

*/