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
