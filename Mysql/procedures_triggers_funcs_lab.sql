

-- DELIMITER ##
-- CREATE FUNCTION ufn_count_employees_by_town(town_name VARCHAR(20))
-- RETURNS INT
-- DETERMINISTIC
-- BEGIN
-- DECLARE e_count INT;
-- SET e_count:=(
--     SELECT  COUNT(*) 
--         FROM employees e
-- 		JOIN addresses  a
--         ON a.address_id = e.address_id
--         JOIN towns t 
-- 		 ON t.town_id =a.town_id
-- 	    WHERE t.name = town_name);
-- RETURN e_count;
-- END##
-- DELIMITER ;
-- 1
DELIMITER ##
CREATE FUNCTION ufn_count_employees_by_(town_name VARCHAR(20))
RETURNS INT
READS SQL DATA
BEGIN
DECLARE e_count INT;
SET e_count:=(
    SELECT  COUNT(*) 
        FROM employees e
		JOIN addresses  a
        ON a.address_id = e.address_id
        JOIN towns t 
		 ON t.town_id =a.town_id
	    WHERE t.name = town_name);
RETURN e_count;
END##
DELIMITER ;

SELECT e.first_name,e.salary
FROM employees e
JOIN departments d
ON e.department_id=d.department_id
WHERE d.name ='Finance'
ORDER BY e.first_name,e.salary;


UPDATE employees e
SET e.salary=e.salary*1.05
WHERE e.department_id =(SELECT d.id FROM departments d 
                        WHERE d.name ='Finance');

-- 2
DELIMITER %%
CREATE PROCEDURE usp_raise_salaries(department_name VARCHAR(50))
BEGIN
	UPDATE employees e
	SET e.salary=e.salary*1.05
	WHERE e.department_id =(
           SELECT d.department_id
		   FROM departments d 
		   WHERE d.name =department_name);
           
     SELECT e.first_name,e.salary
     FROM employees e
     JOIN departments d ON e.department_id=d.department_id
         WHERE d.name =department_name
         ORDER BY e.first_name,e.salary;      
				
END %%
DELIMITER ;

CALL usp_raise_salaries('Finance');

DELIMITER %%
DROP PROCEDURE usp_raise_salary_by_id;
CREATE PROCEDURE usp_raise_salary_by_id(id INT)
BEGIN
DECLARE e_count INT;
SET e_count:=(SELECT COUNT(employee_id) FROM employees WHERE employee_id=id);
START TRANSACTION;
	UPDATE employees e
	SET e.salary=e.salary*1.05 
	WHERE e.employee_id=id;

IF(e_count=0) THEN
   ROLLBACK;
ELSE 
   COMMIT;
END IF;  

END %%
DELIMITER ;

SELECT e.salary FROM employees e
WHERE e.employee_id = 305;

CALL usp_raise_salary_by_id(305);

DELIMITER %%

CREATE TRIGGER tr_add_town_address
AFTER INSERT
ON towns
FOR EACH ROW
  INSERT INTO addresses(address_text,town_id)
    VALUES (CONCAT_WS(' ',NEW.name,'Center'),NEW.town_id);

END %%
DELIMITER ;

INSERT INTO towns(name) VALUES
('New'),('Old');

SELECT t.name,a.address_text
FROM towns t
JOIN addresses a ON a.town_id=t.town_id
ORDER BY t.town_id DESC;

-- 4
CREATE TABLE deleted_employees AS
SELECT e.employee_id,e.first_name,e.last_name,e.middle_name,e.job_title,e.department_id,e.salary
FROM employees e;

ALTER TABLE deleted_employees 
MODIFY employee_id INT PRIMARY KEY AUTO_INCREMENT;

DELIMITER %%
DROP TRIGGER   tr_deleted_employee;
CREATE TRIGGER tr_deleted_employee
AFTER DELETE
ON employees
FOR EACH ROW
BEGIN
   INSERT INTO deleted_employees VALUES
          (OLD.employee_id,OLD.first_name,OLD.last_name,OLD.middle_name,OLD.job_title,OLD.department_id,OLD.salary);
END %%   
DELIMITER ;

DELETE FROM employees e
WHERE e.employee_id =5;
SELECT * FROM deleted_employees;