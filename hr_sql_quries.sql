SELECT 
    CF_attrition label,
    COUNT(*) AS employee_count
FROM hr_tabels
GROUP BY CF_attrition label ;

DESCRIBE hr_tabels;

SHOW COLUMNS FROM hr_tabels;

SELECT 
    CF_attrition label,
    COUNT(*) AS employee_count
FROM hr_tabels
GROUP BY CF_attrition label;

ALTER TABLE hr_tabels
CHANGE COLUMN `CF_attrition label` cf_attrition_label VARCHAR(50);

-- Active vs Ex-Employees

SELECT cf_attrition_label, COUNT(*)
FROM hr_tabels
GROUP BY cf_attrition_label;

-- Attrition Rate

SELECT 
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_tabels;

-- Gender-wise employee count

SELECT Gender, COUNT(*) AS total_employees
FROM hr_tabels
GROUP BY Gender;


-- Gender-wise attrition


SELECT Gender, COUNT(*) AS attrition_count
FROM hr_tabels
WHERE Attrition = 'Yes'
GROUP BY Gender;


-- Department-wise employee count

SELECT Department, COUNT(*) AS total_employees
FROM hr_tabels
GROUP BY Department;

-- Age Band distribution

SELECT CF_age_band, COUNT(*) AS employee_count
FROM hr_tabels
GROUP BY CF_age_band
ORDER BY CF_age_band;

-- the above query give us error so lets do a bit differnt way.
SELECT 
    CASE
        WHEN Age BETWEEN 18 AND 24 THEN '18–24'
        WHEN Age BETWEEN 25 AND 34 THEN '25–34'
        WHEN Age BETWEEN 35 AND 44 THEN '35–44'
        WHEN Age BETWEEN 45 AND 54 THEN '45–54'
        ELSE '55+'
    END AS age_band,
    COUNT(*) AS employee_count
FROM hr_tabels
GROUP BY age_band
ORDER BY age_band;

-- Check Job Satisfaction values (1–4 only)

SELECT JobSatisfaction, COUNT(*) AS cnt
FROM hr_tabels
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;

SHOW COLUMNS FROM hr_tabels;


ALTER TABLE hr_tabels
CHANGE `Job Satisfaction` job_satisfaction INT,
CHANGE `Environment Satisfaction` environment_satisfaction INT,
CHANGE `Work Life Balance` work_life_balance INT;

SELECT job_satisfaction, COUNT(*)
FROM hr_tabels
GROUP BY job_satisfaction;

-- Education Field-wise attrition

SELECT 
    `Education Field`,
    COUNT(*) AS attrition_count
FROM hr_tabels
WHERE Attrition = 'Yes'
GROUP BY `Education Field`;

-- Overtime impact Overtime vs Attrition

SELECT 
    `Over Time`,
    COUNT(*) AS attrition_count
FROM hr_tabels
WHERE Attrition = 'Yes'
GROUP BY `Over Time`;
