-- 1
SELECT e.employee_id,e.job_title,a.address_id,a.address_text
FROM employees e
JOIN addresses a
ON e.address_id=a.address_id
ORDER BY a.address_id
LIMIT 5;

-- 2
SELECT e.first_name,e.last_name,t.name,a.address_text
FROM employees e
JOIN addresses a
ON e.address_id=a.address_id
JOIN towns t
ON t.town_id=a.town_id
ORDER BY e.first_name,e.last_name
LIMIT 5;
-- 3
SELECT e.employee_id, e.first_name,e.last_name,d.name
FROM employees e
JOIN departments d
ON d.department_id=e.department_id
WHERE d.name ='Sales'
ORDER BY e.employee_id DESC;

-- 4

SELECT e.employee_id,e.first_name,e.salary,d.name AS department_name
FROM employees e
JOIN departments d
ON d.department_id=e.department_id
WHERE e.salary>=15000
ORDER BY d.department_id DESC
LIMIT 5;


-- 5
SELECT e.employee_id,e.first_name
FROM employees e
LEFT JOIN employees_projects ep
ON e.employee_id=ep.employee_id
WHERE ep.project_id IS NULL
ORDER BY e.employee_id DESC
LIMIT 3;

-- 6
SELECT e.first_name,e.last_name,e.hire_date,d.name
FROM employees e
JOIN departments d
ON e.department_id=d.department_id
WHERE (e.hire_date> '1999-01-01')AND d.name IN ('Sales','Finance')
ORDER BY e.hire_date;

-- 7
SELECT e.employee_id,e.first_name,p.name AS project_name
FROM employees e
JOIN employees_projects ep
ON e.employee_id=ep.employee_id
JOIN projects p
ON p.project_id=ep.project_id
WHERE DATE(p.start_date)>'2002-08-13'  AND p.end_date IS NULL
ORDER BY e.first_name,project_name
LIMIT 5;
-- 8
SELECT e.employee_id,e.first_name, IF(DATE(p.start_date)>='2005-01-01',NULL,p.name ) AS project_name
FROM employees e
JOIN employees_projects ep
ON e.employee_id=ep.employee_id
JOIN projects p
ON p.project_id=ep.project_id
WHERE e.employee_id=24
ORDER BY project_name;

-- 10
SELECT e.employee_id,concat_ws(' ',e.first_name,e.last_name) AS employee_name,concat_ws(' ',m.first_name,m.last_name) AS manager_name,d.name AS department_name
FROM departments d
JOIN
employees e
ON e.department_id=d.department_id
JOIN employees m
ON e.manager_id=m.employee_id
ORDER BY e.employee_id
LIMIT 5;


-- 11
SELECT MIN(t.min_average_salary)
FROM(
SELECT  AVG(e.salary) AS min_average_salary
FROM departments d
JOIN employees e
ON e.department_id=d.department_id
GROUP BY d.department_id
ORDER BY  AVG(e.salary)
) AS t;

-- 12

SELECT c.country_code,m.mountain_range,p.peak_name,p.elevation
FROM countries c
JOIN mountains_countries mc
ON mc.country_code=c.country_code
JOIN mountains m
ON mc.mountain_id= m.id
JOIN peaks p
ON p.mountain_id=m.id
WHERE c.country_code ='BG' AND p.elevation>=2835
ORDER BY p.elevation DESC;
-- 13
 
 SELECT c.country_code,COUNT(*)
FROM countries c
JOIN mountains_countries mc
ON mc.country_code=c.country_code
JOIN mountains m
ON mc.mountain_id= m.id
WHERE c.country_code IN('BG','RU','US') 
GROUP BY c.country_code
ORDER BY COUNT(*) DESC;
-- 14

SELECT c.country_name,r.river_name
FROM countries c
LEFT JOIN countries_rivers cr
ON c.country_code=cr.country_code
LEFT JOIN rivers r
ON cr.river_id=r.id
WHERE c.continent_code='AF'
ORDER BY c.country_name
LIMIT 5;

-- 15

SELECT  c.continent_code,c.currency_code,COUNT(*) AS currency_usage
FROM countries c
GROUP BY  c.continent_code,c.currency_code
HAVING currency_usage=(
SELECT COUNT(*) AS 'usage'
FROM countries 
WHERE continent_code=c.continent_code
GROUP BY currency_code
HAVING COUNT(*)>1
ORDER BY COUNT(*) DESC 
LIMIT 1
)
ORDER BY c.continent_code,c.currency_code;

-- 16

SELECT count(*) AS country_count
FROM countries c
LEFT JOIN mountains_countries mc
ON c.country_code=mc.country_code
WHERE mc.country_code IS NULL;

-- 17
SELECT c.country_name,MAX(p.elevation),MAX(r.length)
FROM rivers r
JOIN countries_rivers cr ON r.id=cr.river_id
JOIN countries c ON c.country_code=cr.country_code
JOIN mountains_countries mc ON c.country_code=mc.country_code
JOIN peaks p ON mc.mountain_id=p.mountain_id
GROUP BY  c.country_name
ORDER BY MAX(p.elevation) DESC,MAX(r.length) DESC, c.country_name
LIMIT 5;

