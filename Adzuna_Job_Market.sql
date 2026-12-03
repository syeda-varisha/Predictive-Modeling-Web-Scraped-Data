CREATE DATABASE IF NOT EXISTS india_job_market;
USE india_job_market;
DROP TABLE IF EXISTS jobs;
select* from jobs;

-- Task 1 — Top Job Roles --
SELECT job_role, COUNT(*) AS job_count FROM jobs WHERE job_role IS NOT NULL GROUP BY job_role ORDER BY job_count DESC LIMIT 10;

-- Task 2 — Jobs by City --
SELECT city, COUNT(*) AS job_count FROM jobs WHERE city IS NOT NULL and city not in ('India (Unspecified)', 'Other') GROUP BY city ORDER BY job_count DESC LIMIT 10;

-- Data Quality — Unspecified / Other Locations --
SELECT city, COUNT(*) AS job_count, ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM jobs),2) AS percentage
FROM jobs WHERE city IN ('India (Unspecified)', 'Other') GROUP BY city ORDER BY job_count DESC;

-- Task 3 — Experience Level Analysis --  
select experience_level,count(*) as job_count, ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM jobs where experience_level is not NULL), 2) as percentage  from jobs group by experience_level order by job_count desc;

-- Task 4 — Salary by Job Role --  
SELECT job_role, COUNT(salary_avg) AS salary_records, ROUND(AVG(salary_avg), 0) AS avg_salary FROM jobs WHERE job_role IS NOT NULL and salary_avg IS NOT NULL GROUP BY job_role HAVING COUNT(salary_avg) >= 20 ORDER BY avg_salary DESC LIMIT 10;

-- Task 5 — Salary by Experience Level -- 
SELECT experience_level, COUNT(salary_avg) AS salary_records, ROUND(AVG(salary_avg), 0) AS avg_salary FROM jobs WHERE experience_level is not null and salary_avg IS NOT NULL GROUP BY experience_level HAVING COUNT(salary_avg) >= 20 ORDER BY avg_salary DESC;

-- Task 6 — Top Hiring Companies --  
select company, count(*) as job_count from jobs where company is not null  AND TRIM(company) <> '' AND LOWER(TRIM(company)) <> 'unknown'group by company order by job_count desc limit 10;

-- Task 7 — Job Posted by Year  --  
select  posting_year, count(*) as job_count from jobs where posting_year IS NOT NULL group by posting_year order by posting_year;

-- Task 8 — Monthly Hiring Trend -- 
SELECT posting_year, posting_month,posting_month_name,COUNT(*) AS job_count ,  ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER (PARTITION BY posting_year),2) AS yearly_percentag FROM jobs WHERE posting_year IS NOT NULL
GROUP BY posting_year,posting_month,posting_month_name ORDER BY posting_year, posting_month;

-- Task 9 — Job Role & Experience Analysis -- 
select job_role, experience_level, COUNT(*) AS job_count FROM jobs WHERE job_role IS NOT NULL AND experience_level IS NOT NULL
GROUP BY job_role, experience_level ORDER BY job_count DESC LIMIT 15;

-- Task 10 —  Salary Availability by Job Role --
SELECT  job_role,COUNT(*) AS total_jobs, COUNT(salary_avg) AS salary_records, ROUND(COUNT(salary_avg) * 100.0 / COUNT(*),2) AS salary_availability_percentage FROM jobs WHERE job_role IS NOT NULL GROUP BY job_role HAVING COUNT(*) >= 20 ORDER BY salary_availability_percentage DESC LIMIT 15;

-- Task 11 — Top 10 Individual Skills --
SELECT TRIM(skill) AS skill, COUNT(*) AS job_count FROM jobs
JOIN JSON_TABLE(CONCAT('["',REPLACE(REPLACE(skills, '"', '\\"'), ', ', '","'),'"]'),
    '$[*]' COLUMNS (skill VARCHAR(100) PATH '$')) AS s WHERE skills IS NOT NULL AND TRIM(skills) <> '' GROUP BY TRIM(skill) ORDER BY job_count DESC LIMIT 10;
    
-- Task 12 — Highest-Paying Companies --
SELECT   company,COUNT(salary_avg) AS salary_records, ROUND(AVG(salary_avg), 0) AS avg_salary FROM jobs WHERE company IS NOT NULL
AND TRIM(company) <> '' AND LOWER(TRIM(company)) <> 'unknown' AND salary_avg IS NOT NULL GROUP BY company HAVING COUNT(salary_avg) >= 10 ORDER BY avg_salary DESC LIMIT 10;

-- Task 13 — High-Demand + High-Salary Cities --
SELECT city, COUNT(*) AS job_count, COUNT(salary_avg) AS salary_records, ROUND(AVG(salary_avg), 0) AS avg_salary FROM jobs
WHERE city IS NOT NULL AND city NOT IN ('India (Unspecified)', 'Other') GROUP BY city HAVING COUNT(*) >= 20 AND COUNT(salary_avg) >= 10 ORDER BY avg_salary DESC LIMIT 10;

-- Task 14 — High-Demand + High-Salary Job Roles --
SELECT job_role, COUNT(*) AS job_count, COUNT(salary_avg) AS salary_records, ROUND(AVG(salary_avg), 0) AS avg_salary FROM jobs
WHERE job_role IS NOT NULL  AND job_role <> 'Other' GROUP BY job_role HAVING COUNT(*) >= 100 AND COUNT(salary_avg) >= 20 ORDER BY avg_salary DESC LIMIT 10;

-- Task 15 — Experience Level vs Salary --
SELECT experience_level, COUNT(*) AS total_jobs, COUNT(salary_avg) AS salary_records, ROUND(AVG(salary_avg), 0) AS avg_salary
FROM jobs WHERE experience_level IS NOT NULL GROUP BY experience_level HAVING COUNT(salary_avg) >= 20 ORDER BY avg_salary DESC;

-- Task 16 — Top Skills by Job Role --
SELECT job_role, TRIM(skill) AS skill, COUNT(*) AS skill_count FROM jobs CROSS JOIN JSON_TABLE( CONCAT( '["', replace (REPLACE(skills, '"', '\\"'),', ','","' ),'"]' ), '$[*]' COLUMNS (skill VARCHAR(100) PATH '$')) AS jt WHERE skills IS NOT NULL   AND TRIM(skills) <> ''   AND job_role IS NOT NULL   AND job_role <> 'Other' GROUP BY job_role, TRIM(skill) ORDER BY job_role,skill_count DESC;

-- Task 17 — Job Freshness / Age Analysis --
SELECT listing_recency, COUNT(*) AS job_count,ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM jobs),2) AS percentage FROM jobs
WHERE listing_recency IS NOT NULL GROUP BY listing_recency ORDER BY job_count DESC;

-- =========================================================
-- BIGGEST FINDINGS
-- =========================================================

/*
Roles: Data Scientist, AI/ML, and Data Engineer combine relatively high salaries with substantial demand.

Skills: Machine Learning, SQL, and Python are among the strongest overall skills. Python and SQL are especially versatile across
multiple roles, while Power BI, Spark, Java, and Machine Learning are more specialized.

Cities: Bangalore is the strongest combination of job volume + salary, followed by Hyderabad. Noida has high average salary but
considerably fewer jobs.

Experience: Salary rises clearly from Entry Level → Mid Level → Manager → Senior.

Companies: Accenture and Amazon are the biggest hiring companies by listing count in the dataset.

Freshness: 42.84% of listings are from the last 30 days, while 23.15% are older than a year.

Important Data Caveat: Salary information is incomplete, so salary conclusions should always mention the number of salary records.

The unusually high 2026 volume, particularly July and August, should not automatically be interpreted as a genuine hiring boom. It may reflect the dataset's collection/recentness pattern.



