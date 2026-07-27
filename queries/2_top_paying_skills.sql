/*
Question: Which skills are associated with the highest median salaries
for remote Data Engineer roles?
- Uses median rather than average salary so outlier postings don't skew results.
- Filters to skills appearing in more than 100 postings so a handful of
  unusual listings can't dominate the ranking.
*/

SELECT
  sd.skills,
  ROUND(MEDIAN(jpf.salary_year_avg), 2) AS median_salary,
  COUNT(jpf.*) AS demand_count
FROM job_postings_fact AS jpf
  INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
  INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE jpf.job_title_short = 'Data Engineer'
  AND jpf.job_work_from_home = True
GROUP BY
  sd.skills
HAVING
  COUNT(jpf.*) > 100
ORDER BY
  median_salary DESC
LIMIT 25;

/* 
skills	 median_salary	demand_count
rust	      210000.0	  232
golang	    184000.0	  912
terraform	  184000.0	  3248
spring	    175500.0	  364
neo4j	      170000.0	  277
gdpr	      169615.5	  582
zoom	      168437.5	  127
graphql	    167500.0	  445
mongo	      162250.0	  265
fastapi	    157500.0	  204
django	    155000.0	  265
bitbucket	  155000.0	  478
crystal	    154223.5	  129
c	          151500.0	  444
atlassian	  151500.0	  249
typescript	151000.0	  388
kubernetes	150500.0	  4202
ruby	      150000.0	  736
node	      150000.0	  179
airflow	    150000.0	  9996
css	        150000.0	  262
redis	      149000.0	  605
vmware	    148798.25	  136
ansible	    148798.25	  475
jupyter	    147500.0	  400
/*
