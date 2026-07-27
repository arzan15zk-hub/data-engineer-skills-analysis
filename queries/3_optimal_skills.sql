/*
Question: What are the most OPTIMAL skills to learn — high paying AND in demand?
- Combines salary and demand into a single score:
    optimal_score = median_salary * ln(demand_count) / 1,000,000
- The natural log dampens demand, so a skill with 5,000 postings doesn't
  drown out a rarer but much better-paid one. Dividing by 1M just keeps
  the score readable.
*/

SELECT
  sd.skills,
  ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
  COUNT(jpf.*) AS demand_count,
  ROUND(LN(COUNT(jpf.*)), 1) AS ln_demand_count,
  ROUND(((MEDIAN(jpf.salary_year_avg) * LN(COUNT(jpf.*))) / 1_000_000), 2) AS optimal_score
FROM job_postings_fact AS jpf
  INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
  INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE jpf.job_title_short = 'Data Engineer'
  AND jpf.job_work_from_home = True
  AND jpf.salary_year_avg IS NOT NULL
GROUP BY
  sd.skills
HAVING
  COUNT(jpf.*) > 100
ORDER BY
  optimal_score DESC
LIMIT 25;
