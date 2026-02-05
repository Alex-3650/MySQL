CREATE TABLE students(
student_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(30)
);
CREATE TABLE exams(
exam_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(30)
);
CREATE TABLE students_exams
(student_id INT ,
exam_id INT ,
PRIMARY KEY(student_id,exam_id),

FOREIGN KEY (student_id)
REFERENCES students(student_id),

FOREIGN KEY (exam_id)
REFERENCES exams(exam_id)
);

INSERT INTO students VALUES
(1,'Mila'),
(2,'Toni'),
(3,'Ron');

INSERT INTO exams VALUES
(101,'Spring MVC'),
(102,'Neo4j'),
(103,'Oracle 11g');

INSERT INTO students_exams VALUES
(1,101),
(1,102),
(2,101),
(3,103),
(2,102),
(2,103);


CREATE TABLE teachers(
teacher_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(30),
manager_id INT
);

INSERT INTO teachers VALUES
(101,'John',NULL),
(102,'Maya',106),
(103,'Silvia',106),
(104,'Ted',105),
(105,'Mark',101),
(106,'Greta',101);

ALTER TABLE teachers
ADD FOREIGN KEY(manager_id)
REFERENCES teachers (teacher_id);