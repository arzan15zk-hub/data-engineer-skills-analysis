# Data Engineer Skills Analysis (SQL)

An exploratory data analysis of the remote **Data Engineer** job market, answering one question: **which skills should you learn if you want a remote data engineering job?**

Built with SQL on the 2026 data jobs dataset from [Luke Barousse's SQL course](https://lukebarousse.com/sql), which contains hundreds of thousands of real job postings with salaries and required skills.

## Questions explored

Each question has its own query in [`queries/`](queries/):

1. **[Most in-demand skills](queries/1_top_demanded_skills.sql)** — Which skills appear most often in remote Data Engineer postings? A straight count of postings per skill.
2. **[Highest-paying skills](queries/2_top_paying_skills.sql)** — Which skills command the highest **median** salary? Median is used instead of average so a few extreme postings can't distort the ranking, and skills with fewer than 100 postings are filtered out.
3. **[Most *optimal* skills](queries/3_optimal_skills.sql)** — High pay and low demand isn't useful, and neither is high demand with low pay. This query combines both into a single score:

   ```
   optimal_score = median_salary × ln(demand_count) / 1,000,000
   ```

   Taking the natural log of demand stops extremely common skills from dominating the score, so a skill with 5,000 postings doesn't automatically beat a rarer, better-paid one. The result is a ranking of skills that are both well-paid *and* realistically hireable.

## How the data fits together

The dataset is a star schema. Skills connect to job postings through a mapping table:

```
job_postings_fact ── skills_job_dim ── skills_dim
   (postings,          (job ↔ skill       (skill
    salaries)           mapping)           names)
```

All three queries join these tables, then filter to `job_title_short = 'Data Engineer'` and remote (`job_work_from_home = True`) postings.

## What I learned

- Writing multi-table `INNER JOIN`s across a fact table and dimension tables
- Aggregating with `GROUP BY` / `HAVING`, and why `HAVING` (not `WHERE`) filters aggregates
- Why median beats average for skewed data like salaries
- Designing a composite metric (log-weighted score) to balance two competing factors

## Tools

- **SQL** (PostgreSQL) — all analysis
- **VS Code** — query editing
- Dataset & project structure inspired by Luke Barousse's [SQL for Data Analytics](https://lukebarousse.com/sql) course
