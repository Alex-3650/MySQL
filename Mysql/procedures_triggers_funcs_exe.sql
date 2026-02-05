-- 1
DELIMITER %%
CREATE PROCEDURE usp_get_employees_salary_above_35000()
BEGIN
    SELECT e.first_name,e.last_name
    FROM employees e
    WHERE e.salary>35000
    ORDER BY e.first_name,e.last_name,e.employee_id;
END %% 
DELIMITER ;


-- 2
DELIMITER %%
CREATE PROCEDURE usp_get_employees_salary_above(target_salary DECIMAL(12,4))
BEGIN
    SELECT e.first_name,e.last_name
    FROM employees e
    WHERE e.salary>=target_salary
    ORDER BY e.first_name,e.last_name,e.employee_id;
END %% 
DELIMITER ;

-- 3
DELIMITER $$
CREATE PROCEDURE usp_get_towns_starting_with(chars VARCHAR(10))
BEGIN
		SELECT t.name AS town_name
        FROM towns t
        WHERE t.name LIKE CONCAT(chars,'%')
        ORDER BY town_name;
END$$
DELIMITER ;

CALL usp_get_towns_starting_with('B');
-- 4
DELIMITER $$
DROP PROCEDURE usp_get_employees_from_town;
CREATE PROCEDURE usp_get_employees_from_town(town_name VARCHAR(30))
BEGIN
		SELECT  e.first_name,e.last_name
        FROM employees e
        JOIN addresses a ON e.address_id=a.address_id
        JOIN towns t ON t.town_id=a.town_id
        WHERE t.name=town_name
            ORDER BY e.first_name,e.last_name,e.employee_id;
END$$
DELIMITER ;

-- 5
DELIMITER $$
CREATE FUNCTION ufn_get_salary_level(salary DECIMAL(19,4))
RETURNS VARCHAR(10)
DETERMINISTIC
BEGIN
DECLARE salary_level VARCHAR(10) DEFAULT 'High';
	IF(salary<30000) THEN
		SET salary_level='Low';
	ELSEIF (salary BETWEEN 30000 AND 50000) THEN
		SET salary_level='Average';
	END IF;  
RETURN salary_level;
END $$
DELIMITER ;
-- 6
DELIMITER $$
CREATE PROCEDURE usp_get_employees_by_salary_level(salary VARCHAR(10))
BEGIN
       SELECT e.first_name,e.last_name
       FROM employees e
       WHERE ufn_get_salary_level(e.salary) =salary
       ORDER BY e.first_name DESC, e.last_name DESC;
END $$
DELIMITER ;

CALL usp_get_employees_by_salary_level('high');
-- 7
DELIMITER $$
CREATE FUNCTION ufn_is_word_comprised(set_of_letters varchar(50), word varchar(50))
RETURNS TINYINT
NO SQL
BEGIN
DECLARE result TINYINT;
	SET result=(SELECT word REGEXP  CONCAT('^[',set_of_letters,']+$'));
RETURN result;
END $$
DELIMITER ;

-- 8
DELIMITER $$

CREATE PROCEDURE usp_get_holders_full_name()
BEGIN
    SELECT CONCAT_WS(' ',ah.first_name,ah.last_name) AS full_name
    FROM account_holders ah
    ORDER BY full_name,ah.id;
END $$
DELIMITER ;
CALL usp_get_holders_full_name();

-- 10
DELIMITER $$
CREATE PROCEDURE usp_get_holders_with_balance_higher_than( amount DECIMAL(12,4))
BEGIN
	    SELECT ah.first_name,ah.last_name
		FROM account_holders ah
		JOIN accounts a
		ON a.account_holder_id=ah.id
		GROUP BY a.account_holder_id
        HAVING SUM(a.balance)>amount
        ORDER BY a.account_holder_id;	

END$$
DELIMITER ;
SELECT * FROM soft_uni.accounts;
-- 10
DELIMITER %%
CREATE FUNCTION ufn_calculate_future_value(init_sum DECIMAL(12,4),yearly_interest_rate DOUBLE,years INT)
RETURNS DECIMAL (12,4)
NO SQL
BEGIN
	DECLARE result DECIMAL (12,4);
	SET result=init_sum*POW((1+yearly_interest_rate),years);
	RETURN result;
END %%
DELIMITER ;

-- 11
DELIMITER $$
CREATE PROCEDURE usp_calculate_future_value_for_account(id INT,interest_rate DECIMAL(12,4))
BEGIN
	SELECT a.id AS 
			account_id,
			ah.first_name,
			ah.last_name,
			a.balance AS current_balance,
			ufn_calculate_future_value(a.balance,interest_rate,5) AS balance_in_5_years
	FROM account_holders ah
	JOIN accounts a 
	ON a.account_holder_id = ah.id
    WHERE a.id=id;
END $$
DELIMITER ;

CALL usp_calculate_future_value_for_account(1,0.1);

-- 12
DELIMITER %%
CREATE PROCEDURE usp_deposit_money(account_id INT, money DECIMAL(12,4))
BEGIN
 START TRANSACTION;

    IF(money<=0 OR ((SELECT COUNT(*) FROM accounts a WHERE a.id=account_id ) = 0)  ) THEN
		ROLLBACK;
    ELSE
		UPDATE accounts a
		SET a.balance = a.balance + money
		WHERE a.id = account_id;
		COMMIT;
    END IF;
END %%
DELIMITER ;
-- 13

DELIMITER &&
CREATE PROCEDURE usp_withdraw_money(account_id INT, money_amount DECIMAL(12,4))
BEGIN
   START TRANSACTION;
    IF(money_amount<=0 OR ((SELECT COUNT(*) FROM accounts a WHERE a.id=account_id ) = 0)  ) THEN
		ROLLBACK;
     ELSEIF ( (SELECT a.balance FROM accounts a WHERE id = account_id ) < money_amount)  THEN
        ROLLBACK;
     ELSE 
        UPDATE accounts a
        SET a.balance=a.balance-money_amount
        WHERE a.id = account_id;
        COMMIT;
     END IF;   
END&&
DELIMITER ;

SELECT balance
FROM accounts 
WHERE id =3;

-- 14
DELIMITER %%
CREATE PROCEDURE usp_transfer_money(from_account_id INT, to_account_id INT, amount DECIMAL(12,4))
BEGIN
	START TRANSACTION;
    IF(amount<=0 OR (SELECT COUNT(*)FROM accounts WHERE id=from_account_id)=0) THEN
       ROLLBACK;
     ELSEIF ((SELECT COUNT(*)FROM accounts WHERE id=to_account_id)=0   OR
		     (SELECT balance FROM accounts WHERE id=from_account_id) < amount) THEN
       ROLLBACK;
     ELSE 
        UPDATE accounts a
         SET a.balance=a.balance-amount
         WHERE id=from_account_id;
		UPDATE accounts a
         SET a.balance=a.balance+amount
         WHERE id=to_account_id;
     COMMIT;    
     END IF;
        
END %%
DELIMITER ;

SELECT * FROM accounts a
WHERE id IN(1,2);

CALL usp_transfer_money(1,2,10);

-- 15
-- logs(log_id, account_id, old_sum, new_sum)

CREATE TABLE logs(
log_id INT PRIMARY KEY AUTO_INCREMENT,
account_id INT NOT NULL,
old_sum DECIMAL(19,4)  NOT NULL,
new_sum DECIMAL(19,4)  NOT NULL
);

ALTER TABLE logs
ADD CONSTRAINT
FOREIGN KEY (account_id)
REFERENCES accounts(id);


DELIMITER %%
CREATE TRIGGER tr_accounts_update
AFTER UPDATE
ON accounts
FOR EACH ROW
BEGIN
     INSERT INTO logs(account_id,old_sum,new_sum) VALUES
            (NEW.id,OLD.balance,NEW.balance);
END %%
DELIMITER ;
-- 16
-- notification_emails(id, recipient, subject, body)

CREATE TABLE notification_emails(
id INT PRIMARY KEY AUTO_INCREMENT, 
recipient INT NOT NULL, 
subject VARCHAR(50) NOT NULL, 
body VARCHAR(100) NOT NULL,
 CONSTRAINT fk_emails_logs
 FOREIGN KEY (recipient)
 REFERENCES logs(account_id)
);

DELIMITER $$
CREATE TRIGGER tr_logs_insert
AFTER INSERT
ON logs
FOR EACH ROW
BEGIN
    INSERT INTO notification_emails (recipient, subject, body) VALUES
    (NEW.account_id,
    CONCAT("Balance change for account: ",NEW.account_id),
    CONCAT ("On ",DATE_FORMAT(NOW(),'%b %d %Y')," at ",DATE_FORMAT(NOW(),'%r')," your balance was changed from ", ROUND(NEW.old_sum,0) ," to ", ROUND(NEW.new_sum,0),"."));
END $$
DELIMITER ;






