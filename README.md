# 📊 SQL Job Market Analysis

## 📝 Introduction  
Dive into the **data job market** with a focus on **data analyst roles**.  
This project explores:  
- 💰 Top-paying jobs  
- 🔥 In-demand skills  
- 📈 Where high demand meets high salary  

🔍 Check out all the SQL queries here → [`project_sql`](./project_sql)  

---

## 🎯 Background  
I built this project to strengthen my SQL skills while analyzing the **data analyst job market**.  
The goal was to uncover:  
- Which jobs pay the most?  
- What skills are required for top-paying jobs?  
- Which skills are most in demand?  
- Which skills are associated with higher salaries?  
- What are the most optimal skills to learn (high demand + high salary)?  

The dataset includes insights on **job titles, salaries, locations, and skills**, providing a solid foundation for real-world SQL analysis.  

---

## 🛠️ Tools I Used  
For this deep dive into the data job market, I used:  

- **SQL** → Core tool for querying and analysis  
- **PostgreSQL** → Database management system  
- **Visual Studio Code** → Writing and executing queries  
- **Git & GitHub** → Version control and sharing my project  

---
## 🔎 The Analysis  

Each query in this project investigates a different aspect of the **data analyst job market**.  

---

### 1️⃣ Top-Paying Data Analyst Jobs  

To identify the **highest-paying roles**, I filtered data analyst positions by:  
- Average yearly salary  
- Location (remote jobs only)  

This query highlights the best-paying opportunities in the field.  

```sql
SELECT	
    job_id,
    job_title,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date,
    name AS company_name
FROM job_postings_fact
LEFT JOIN company_dim 
    ON job_postings_fact.company_id = company_dim.company_id
WHERE job_title_short = 'Data Analyst' 
  AND job_location = 'Anywhere' 
  AND salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC
LIMIT 10;
```
![Top Paying Roles](assets/1_top_paying_roles.png)


### 2️⃣ Skills for Top-Paying Jobs  

To uncover what **skills are required for top-paying roles**, I joined the **job postings** with the **skills dataset**.  
This reveals which tools and technologies employers value most for high-compensation positions.  

```sql
WITH top_paying_jobs AS (
    SELECT	
        job_id,
        job_title,
        salary_year_avg,
        name AS company_name
    FROM job_postings_fact
    LEFT JOIN company_dim 
        ON job_postings_fact.company_id = company_dim.company_id
    WHERE job_title_short = 'Data Analyst' 
      AND job_location = 'Anywhere' 
      AND salary_year_avg IS NOT NULL
    ORDER BY salary_year_avg DESC
    LIMIT 10
)
SELECT 
    t.*,
    s.skills
FROM top_paying_jobs t
INNER JOIN skills_job_dim sj 
    ON t.job_id = sj.job_id
INNER JOIN skills_dim s 
    ON sj.skill_id = s.skill_id
ORDER BY salary_year_avg DESC;
```

📊 **Results & Insights**  

| Skill      | Count |
|------------|-------|
| SQL        | 8     |
| Python     | 7     |
| Tableau    | 6     |
| R          | 4     |
| Snowflake  | 3     |
| Pandas     | 2     |
| Excel      | 2     |

![Top Paying Roles](assets/2_top_paying_roles_skills.png)


### 3️⃣ In-Demand Skills for Data Analysts  

This query identifies the **skills most frequently requested** in job postings, highlighting areas with high demand.  

```sql
SELECT 
    s.skills,
    COUNT(sj.job_id) AS demand_count
FROM job_postings_fact j
INNER JOIN skills_job_dim sj 
    ON j.job_id = sj.job_id
INNER JOIN skills_dim s 
    ON sj.skill_id = s.skill_id
WHERE j.job_title_short = 'Data Analyst' 
  AND j.job_work_from_home = TRUE 
GROUP BY s.skills
ORDER BY demand_count DESC
LIMIT 5;
```
📊 **Results & Insights**

SQL and Excel remain the foundation, essential for data processing and analysis.  
Python, Tableau, and Power BI are critical for programming, visualization, and decision support.

## Top 5 Skills in Demand for Data Analysts (2023)

| Skill    | Demand Count |
|----------|--------------|
| SQL      | 7,291        |
| Excel    | 4,611        |
| Python   | 4,330        |
| Tableau  | 3,745        |
| Power BI | 2,609        |

### 4️⃣ Skills Based on Salary

This query explores the average salaries associated with different skills, showing which are the highest-paying.

```sql
SELECT 
    s.skills,
    ROUND(AVG(j.salary_year_avg), 0) AS avg_salary
FROM job_postings_fact j
INNER JOIN skills_job_dim sj 
    ON j.job_id = sj.job_id
INNER JOIN skills_dim s 
    ON sj.skill_id = s.skill_id
WHERE j.job_title_short = 'Data Analyst'
  AND j.salary_year_avg IS NOT NULL
  AND j.job_work_from_home = TRUE 
GROUP BY s.skills
ORDER BY avg_salary DESC
LIMIT 25;
```
📊 **Results & Insights**

**Big Data & ML Tools** → PySpark, Couchbase, DataRobot, Jupyter, Pandas, NumPy  
**DevOps & Deployment Tools** → GitLab, Kubernetes, Airflow  
**Cloud Platforms** → Elasticsearch, Databricks, GCP  

## Skills Associated with the Highest Average Salaries

| Skill         | Avg Salary ($) |
|---------------|----------------|
| PySpark       | 208,172        |
| Bitbucket     | 189,155        |
| Couchbase     | 160,515        |
| Watson        | 160,515        |
| DataRobot     | 155,486        |
| GitLab        | 154,500        |
| Swift         | 153,750        |
| Jupyter       | 152,777        |
| Pandas        | 151,821        |
| Elasticsearch | 145,000        |


### 5️⃣ Most Optimal Skills to Learn

This query combines demand and salary data to highlight the most strategic skills for career growth.

```sql
SELECT 
    s.skill_id,
    s.skills,
    COUNT(sj.job_id) AS demand_count,
    ROUND(AVG(j.salary_year_avg), 0) AS avg_salary
FROM job_postings_fact j
INNER JOIN skills_job_dim sj 
    ON j.job_id = sj.job_id
INNER JOIN skills_dim s 
    ON sj.skill_id = s.skill_id
WHERE j.job_title_short = 'Data Analyst'
  AND j.salary_year_avg IS NOT NULL
  AND j.job_work_from_home = TRUE 
GROUP BY s.skill_id
HAVING COUNT(sj.job_id) > 10
ORDER BY avg_salary DESC, demand_count DESC
LIMIT 25;
```
📊 **Results & Insights**

**Programming Languages** → Python & R remain essential, with high demand and strong salaries.  
**Cloud Tools** → Snowflake, Azure, AWS, BigQuery are increasingly valuable.  
**BI & Visualization** → Tableau, Looker drive demand for data storytelling.  
**Databases** → SQL Server, Oracle, NoSQL remain core for data management.  

## Top Skills by Demand & Salary

| Skill       | Demand Count | Avg Salary ($) |
|------------|--------------|----------------|
| Go         | 27           | 115,320        |
| Confluence | 11           | 114,210        |
| Hadoop     | 22           | 113,193        |
| Snowflake  | 37           | 112,948        |
| Azure      | 34           | 111,225        |
| BigQuery   | 13           | 109,654        |
| AWS        | 32           | 108,317        |
| Java       | 17           | 106,906        |
| SSIS       | 12           | 106,683        |
| Jira       | 20           | 104,918        |

Skills with the best balance of demand and salary

## 🧩 What I Learned

- **Complex SQL Queries** → Mastered joins, CTEs, and subqueries.  
- **Data Aggregation** → Used COUNT, AVG, GROUP BY for summaries.  
- **Analytical Thinking** → Translated business questions into SQL-driven insights.  

## 📌 Conclusions

- **Top-Paying Jobs** → Remote data analyst salaries range up to $650,000.  
- **Skills for Top Jobs** → SQL is critical, followed by Python and Tableau.  
- **Most In-Demand Skills** → SQL leads by a wide margin, with Excel, Python, Tableau, and Power BI close behind.  
- **High-Salary Skills** → Big Data, ML, and cloud tools command the top salaries.  
- **Optimal Skills** → SQL balances high demand and strong salary, making it the most valuable skill to learn.  

## 🚀 Closing Thoughts

This project was a chance to showcase my SQL skills while exploring the data analyst job market.  

It demonstrates my ability to:  
✔ Write advanced SQL queries  
✔ Extract insights from large datasets  
✔ Communicate results through tables and visuals  

The analysis provides a roadmap for prioritizing skill development and job search strategies in data analytics. Continuous learning and adaptation are key to staying competitive in this evolving field.

