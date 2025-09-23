SELECT
    skills,
    ROUND (AVG(salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND
    salary_year_avg IS NOT NULL
    -- job_work_from_home = True
GROUP BY
    skills
ORDER BY
    avg_salary DESC
LIMIT 25

/*
Here are some quick insights from the list of top-paying skills for data analysts:

🔑 Key Trends in Top-Paying Skills

1. Emerging Tech & Niche Tools Dominate

Blockchain (Solidity – $179K) and AI frameworks (MXNet, Keras, PyTorch, TensorFlow, Hugging Face) are among the highest, showing how cutting-edge skills in AI/ML and Web3 command strong premiums.

Niche platforms like Couchbase and DataRobot are also highly rewarded, reflecting demand for specialized knowledge.

2. DevOps & Cloud Infrastructure Are Critical

Tools like Terraform, Puppet, Ansible, Airflow, Kafka, VMware, GitLab, Bitbucket all feature strongly.

This shows that data analysts who can bridge analytics with infrastructure and automation are especially valuable.

3. Programming Languages Still Pay Off

Go (Golang – $155K) and Scala ($115K) show that strong engineering-oriented languages are in demand when paired with data analysis.

Even Perl ($124K) still shows up, largely for legacy systems maintenance.

4. AI/ML & Deep Learning Ecosystem Skills Pay Well

The spread: MXNet ($149K), Keras ($127K), PyTorch ($125K), TensorFlow ($121K).

Suggests demand is not just for generic ML knowledge but framework-specific expertise.

5. Productivity & Collaboration Tools Are Gaining Ground

Skills in Notion ($118K), Atlassian ($118K), GitLab ($134K), Twilio ($138K) indicate that workflow and collaboration expertise can also translate into higher earnings for data analysts.

6. Legacy Tech Still Has Value

SVN ($400K) is a huge outlier (likely due to rarity + specialized demand in certain industries that still run on old systems).

Shows that being one of the few experts in a dying skill can still pay massively.

📊 Overall Takeaway

The highest-paying analyst roles are not just about crunching data—they’re about engineering, automation, and scaling insights across modern (and sometimes legacy) systems.

If you’re starting: focus on AI/ML tools + DevOps/cloud skills.

If you’re experienced: consider niche or legacy tech where few experts remain.
*/