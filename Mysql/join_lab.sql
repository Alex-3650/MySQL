SELECT  m.employee_id, CONCAT_WS(' ',m.first_name,m.middle_name,m.last_name) AS  full_name,m.department_id,d.name
FROM employees e
JOIN employees m
ON m.employee_id=e.manager_id
JOIN departments d
ON e.department_id=d.department_id
ORDER BY m.employee_id
LIMIT 5;

SELECT  e.employee_id, CONCAT_WS(' ',e.first_name,e.last_name) AS  full_name,d.department_id,d.name AS department_id
FROM employees e
JOIN departments d
ON  d.manager_id=e.employee_id
ORDER BY e.employee_id
LIMIT 5;


SELECT COUNT(e.employee_id)
FROM employees e
WHERE e.salary>(
SELECT AVG(em.salary)
FROM employees em
);


SELECT t.town_id,t.name AS town_name,a.address_text AS address_text
FROM addresses a
JOIN towns t
ON t.town_id=a.town_id
WHERE t.name IN ('San Francisco','Carnation','Sofia')
ORDER BY t.town_id,a.address_id;


SELECT  e.employee_id,e.first_name,e.last_name,e.department_id,e.salary
FROM employees e
WHERE e.manager_id IS NULL;
