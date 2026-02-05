CREATE DATABASE IF NOT EXISTS demo;
USE demo;

CREATE TABLE mountains(
id INT PRIMARY KEY AUTO_INCREMENT ,
name VARCHAR(30) UNIQUE NOT NULL
);

CREATE TABLE peaks(
id INT PRIMARY KEY AUTO_INCREMENT ,
name VARCHAR(30) UNIQUE NOT NULL,
mountain_id INT NOT NULL,
CONSTRAINT fk_peaks_mountains
FOREIGN KEY (mountain_id)
REFERENCES mountains (id)
);


SELECT c.id ,v.vehicle_type,CONCAT_WS(' ',c.first_name,c.last_name) AS driver_name
FROM campers AS c
JOIN vehicles AS v
ON v.driver_id = c.id;



CREATE TABLE mountains(
id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(50)
);

CREATE TABLE peaks(
id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(50),
mountain_id INT,

CONSTRAINT fk_peaks_mountains
FOREIGN KEY (mountain_id)
REFERENCES mountains(id)
ON DELETE CASCADE
);

INSERT INTO mountains (name) VALUES 
('Vitosha'),
('Rila'),
('Stara Planina');


INSERT INTO peaks (name,mountain_id) VALUES 
('Cherni Vruh',1),('Musala',2),('Maliovica',2),('Botev',3);


DELETE FROM mountains
WHERE id=2;

SELECT * FROM
mountains AS m
JOIN peaks AS p
ON p.mountain_id=m.id;


SELECT r.starting_point AS route_starting_point,
r.end_point AS route_ending_poin,
r.leader_id,
CONCAT_WS(' ',c.first_name,c.last_name) AS leader_name
FROM routes AS r
JOIN campers AS c
ON c.id=r.leader_id;



USE demo;

CREATE TABLE clients(
id INT(11) PRIMARY KEY AUTO_INCREMENT,
client_name VARCHAR(100)
);
CREATE TABLE projects(
id INT(11) PRIMARY KEY AUTO_INCREMENT,
client_id INT ,
project_lead_id INT,
CONSTRAINT fk_projects_clients
FOREIGN KEY(client_id)
REFERENCES clients(id)

);
CREATE TABLE employees(
id INT(11) PRIMARY KEY AUTO_INCREMENT,
first_name VARCHAR(30),
last_name VARCHAR(30),
project_id INT(11),
CONSTRAINT fk_employees_projects
FOREIGN KEY(project_id)
REFERENCES projects(id)
);

ALTER TABLE projects
ADD FOREIGN KEY (project_lead_id)
REFERENCES employees(id);

