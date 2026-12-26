CREATE DATABASE college;
USE college;
CREATE TABLE student(
    roll_no INT,
    name VARCHAR(30),
    age INT 
    );
    
RENAME TABLE student TO students;

CREATE DATABASE IF NOT EXISTS instagram;
USE instagram;
 CREATE TABLE user(
     id INT, 
     name VARCHAR(30) , 
     email VARCHAR(50) ,
     followers INT ,
	 following INT 
    );
    
INSERT INTO user 
VALUES (101,'Pavan','pavan@123.com',1111,199);

ALTER TABLE user
MODIFY COLUMN name VARCHAR(30) NOT NULL;

ALTER TABLE user
MODIFY COLUMN id INT UNIQUE;

DESCRIBE user;
SHOW TABLES;
	
CREATE TABLE post(
   id INT PRIMARY KEY,
   content VARCHAR(50),
   user_id INT,
   FOREIGN KEY (user_id) REFERENCES user(id)
);
DESCRIBE post;

SELECT * FROM user;
SELECT * FROM students;


