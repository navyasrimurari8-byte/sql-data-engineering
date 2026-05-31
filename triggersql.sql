/*A trigger in MySQL is a set of SQL statements that reside in a system catalog. It is a special type of stored procedure 
that is invoked automatically in response to an event. 
Each trigger is associated with a table, which is activated on any DML statement such as INSERT, UPDATE, or DELETE.
*/

CREATE TABLE students (age INT, name varchar(150));
DELIMITER //

CREATE TRIGGER agecheck BEFORE INSERT ON dbtest.students
FOR EACH ROW
BEGIN
  IF NEW.age < 0 THEN
    SET NEW.age = 0;
  END IF;
END;//

DELIMITER ;

INSERT INTO students VALUES (-10,'Ram'),(20,'Laxman');
SELECT * FROM students;

  