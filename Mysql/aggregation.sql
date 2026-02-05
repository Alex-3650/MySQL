

SELECT department_id,SUM(salary)
FROM employees
GROUP BY department_id;

SELECT department_id,Count(id) AS 'Number of employees'
FROM employees
GROUP BY department_id;

SELECT department_id,ROUND(AVG(salary),2) AS 'Average Salary'
FROM employees
GROUP BY department_id;

SELECT department_id,ROUND(MIN(salary),2) AS 'Min Salary'
FROM employees
GROUP BY department_id
HAVING `Min Salary`>800;


SELECT * FROM categories;

SELECT COUNT(name)
FROM products
WHERE  category_id=2 AND price>8
GROUP BY category_id;

SELECT category_id,ROUND(AVG(price),2) AS 'Average Price',ROUND(MIN(price),2) AS 'Cheapest Product',ROUND(MAX(price),2) AS 'Most Expensive Product'
FROM products
GROUP BY category_id;