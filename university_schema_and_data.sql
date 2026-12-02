USE university;

DROP TABLE IF EXISTS PROFESSOR;
DROP TABLE IF EXISTS STUDENT;
DROP TABLE IF EXISTS COURSE;
DROP TABLE IF EXISTS DEPARTMENT;
DROP TABLE IF EXISTS UNIVERSITY;

-- Create UNIVERSITY table
CREATE TABLE UNIVERSITY (
    UNI_ID INT PRIMARY KEY,
    UNI_NAME VARCHAR(250) NOT NULL UNIQUE,
    UNI_DEAN VARCHAR(100),
    UNI_PHONE VARCHAR(100),
    LOCATION VARCHAR(250),
    OPENING_TIMES TIME,
    STUDENT_POPULATION INT,
    STAFF_POPULATION INT
);

-- Create DEPARTMENT table
CREATE TABLE DEPARTMENT (
    DEPT_ID INT PRIMARY KEY,
    DEPT_NAME VARCHAR(250) NOT NULL UNIQUE,
    DEPT_HEAD VARCHAR(250),
    DEPT_PHONE VARCHAR(250),
    UNIVERSITY VARCHAR(250),
    FOREIGN KEY (UNIVERSITY) REFERENCES UNIVERSITY(UNI_NAME)
);

-- Create COURSE table
CREATE TABLE COURSE (
    COURSE_ID INT PRIMARY KEY,
    COURSE_NAME VARCHAR(250) NOT NULL UNIQUE,
    COURSE_LEVEL int,
    COURSE_DEGREE VARCHAR(250),
    ENROLLMENT_LIMIT INT,
    STUDENTS_TAKING INT,
    START_DATE DATE,
    END_DATE DATE,
    UNIVERSITY VARCHAR(250),
    DEPARTMENT VARCHAR(250),
    DURATION_YRS FLOAT,
    Delivery VARCHAR(250),
    FOREIGN KEY (UNIVERSITY) REFERENCES UNIVERSITY(UNI_NAME),
    FOREIGN KEY (DEPARTMENT) REFERENCES DEPARTMENT(DEPT_NAME)
);

-- Create STUDENT table
CREATE TABLE STUDENT (
    STUDENT_ID INT PRIMARY KEY,
    FIRST_NAME VARCHAR(250) NOT NULL UNIQUE,
    SURNAME VARCHAR(250) NOT NULL UNIQUE,
    DOB DATE NOT NULL,
    ADDRESS VARCHAR(250),
    COURSE VARCHAR(250),
    GRADE FLOAT,
    YEAR INT,
    STATUS VARCHAR(250),
    FEES INT,
    LAST_PAID DATE,
    UNIVERSITY VARCHAR(250),
    PHONE_NUM VARCHAR(250),
    EMAIL VARCHAR(250),
    CREDITS_ACHIEVED INT,
    ENROLLMENT_DATE DATE,
    FOREIGN KEY (COURSE) REFERENCES COURSE(COURSE_NAME),
    FOREIGN KEY (UNIVERSITY) REFERENCES UNIVERSITY(UNI_NAME)
);

-- Create PROFESSOR table
CREATE TABLE PROFESSOR (
	PROFESSOR_ID INT PRIMARY KEY,
	FIRST_NAME VARCHAR(250) NOT NULL UNIQUE,
	SURNAME VARCHAR(250) NOT NULL UNIQUE,
	DOB DATE NOT NULL,
	ADDRESS VARCHAR(250),
	COURSE VARCHAR(250),
	JOB_TITLE VARCHAR(250),
	UNIVERSITY VARCHAR(250),
	DEPARTMENT VARCHAR(250),
	EMAIL VARCHAR(250),
	EMPLOYMENT_DATE DATE,
	DAYS_OFF INT,
	FOREIGN KEY (COURSE) REFERENCES COURSE(COURSE_NAME),
	FOREIGN KEY (UNIVERSITY) REFERENCES UNIVERSITY(UNI_NAME),
	FOREIGN KEY (DEPARTMENT) REFERENCES DEPARTMENT(DEPT_NAME)
);

-- Insert data into UNIVERSITY table
INSERT INTO UNIVERSITY (UNI_ID, UNI_NAME,UNI_DEAN,UNI_PHONE, LOCATION,OPENING_TIMES, STUDENT_POPULATION, STAFF_POPULATION) VALUES 
(1, 'Technological University Dublin','Carl Heinz','01-220 2500', 'County Dublin','08:00', 30000, 3250);


-- Insert data into DEPARTMENT table
INSERT INTO DEPARTMENT (DEPT_ID, DEPT_NAME, DEPT_HEAD, DEPT_PHONE, UNIVERSITY) VALUES 
(1, 'Department of Computer Science', 'Dr Kevin Smith', '012205615', 'Technological University Dublin'),
(2, 'Department of Engineering', 'Dr John Doe', '012345678', 'Technological University Dublin'),
(3, 'Department of Media Studies', 'Dr Jane Smith', '012345679', 'Technological University Dublin'),
(4, 'Department of Business', 'Dr Mary Johnson', '012345680', 'Technological University Dublin'),
(5, 'Department of Hospitality', 'Dr Alan Brown', '012345681', 'Technological University Dublin'),
(6, 'Department of Architecture', 'Dr Emily Davis', '012345682', 'Technological University Dublin'),
(7, 'Department of Science', 'Dr Michael Wilson', '012345683', 'Technological University Dublin'),
(8, 'Department of Law', 'Dr Sarah Taylor', '012345684', 'Technological University Dublin'),
(9, 'Department of Mathematics', 'Dr Peter Nolan', '012345685', 'Technological University Dublin'),
(10, 'Department of Economics', 'Dr Rachel Green', '012345686', 'Technological University Dublin');


-- Insert data into COURSE table
INSERT INTO COURSE (COURSE_ID, COURSE_NAME, ENROLLMENT_LIMIT,STUDENTS_TAKING, START_DATE, END_DATE, UNIVERSITY, DEPARTMENT, DURATION_YRS,COURSE_LEVEL,COURSE_DEGREE,Delivery) VALUES 
(860, 'Information Technology (Computing)', 150, 34 , '2023-09-03', '2027-07-20', 'Technological University Dublin', 'Department of Computer Science', 4,'8','Higher Bachelors','In Person'),
(861, 'Engineering (Common Entry)', 180,73, '2023-09-01', '2027-05-31', 'Technological University Dublin', 'Department of Engineering', 3,'6','Advanced Certificate','In Person'),
(862, 'Creative Digital Media', 200,18, '2023-09-01', '2027-05-31', 'Technological University Dublin', 'Department of Media Studies', 2,'5','Lower Certificate','Online'),
(863, 'Digital Forensics and Cybersecurity', 200, 207, '2023-09-03', '2027-07-20', 'Technological University Dublin', 'Department of Computer Science', 4,'8','Higher Bachelors','In Person'),
(864, 'International Business', 150, 52 , '2023-09-01', '2027-05-31', 'Technological University Dublin', 'Department of Business', 4,'10','PHD','In Person'),
(865, 'Hospitality Management', 130,13, '2023-09-01', '2027-05-31', 'Technological University Dublin', 'Department of Hospitality', 4,'8','Higher Bachelors','In Person'),
(866, 'Architecture', 100, 32, '2023-09-01', '2028-05-31', 'Technological University Dublin', 'Department of Architecture', 5,'9','Masters','In Person'),
(867, 'Pharmaceutical Science', 140, 64, '2023-09-01', '2027-05-31', 'Technological University Dublin', 'Department of Science', 2,'7','Ordinary Bachelors','In Person'),
(868, 'Business', 160,'95', '2023-09-01', '2027-05-31', 'Technological University Dublin', 'Department of Law', 4,'6','Advanced Certificate','In Person'),
(869, 'Computer Engineering', 90,134, '2023-09-01', '2027-05-31', 'Technological University Dublin', 'Department of Engineering', 4,'8','Higher Bachelors','In Person'),
(870, 'Biomedical Science', 110,16, '2023-09-01', '2027-05-31', 'Technological University Dublin', 'Department of Science', 4,'7','Ordinary Bachelors','In Person');
-- Insert data into STUDENT table
INSERT INTO STUDENT (STUDENT_ID, FIRST_NAME, SURNAME, DOB, ADDRESS, COURSE,GRADE , YEAR ,STATUS ,FEES, LAST_PAID,UNIVERSITY, PHONE_NUM, EMAIL, CREDITS_ACHIEVED, ENROLLMENT_DATE) VALUES
(1, 'Alex', 'Murphy', '2005-04-18', '12 Hillside Park, Navan, County Meath', 'Digital Forensics and Cybersecurity','3.7', '2' ,'Studying','1250', '2024-10-12','Technological University Dublin', '0870000000', 'alex.murphy@example.com', 25, '2023-09-03'),
(2, 'Emma', 'Byrne', '2005-08-14', '23 Oak Road, Drogheda, County Louth', 'Information Technology (Computing)','3.9','1','Studying','200', '2024-09-03','Technological University Dublin', '0851234567', 'emmabyrne@example.com', 20, '2023-09-03'),
(3, 'Ethan', 'Kelly', '2006-01-12', '78 River Street, Galway City, County Galway', 'Engineering (Common Entry)','3.2', '1','Studying','2250', '2024-03-01','Technological University Dublin', '0839876543', 'ethankelly@example.com', 18, '2023-09-03'),
(4, 'Ava', 'O\'Connor', '2005-03-09', '14 Cloverfield, Dundalk, County Louth', 'International Business','3.8', '2','Studying','2300', '2024-07-09','Technological University Dublin', '0862345678', 'avaoconnor@example.com', 22, '2023-09-03'),
(5, 'Jack', 'Murphy', '2006-05-20', '12 Sunrise Drive, Carlow Town, County Carlow', 'Pharmaceutical Science','3.3', '4','Studying','2800', '2023-012-03','Technological University Dublin', '0898765432', 'jackmurphy@example.com', 24, '2023-09-03'),
(6, 'Sophie', 'Walsh', '2006-11-05', '9 Beechwood Crescent, Mullingar, County Westmeath', 'Digital Forensics and Cybersecurity','3.8', '3','Studying','400', '2024-09-03','Technological University Dublin', '0876543210', 'sophiewalsh@example.com', 16, '2023-09-03'),
(7, 'Liam', 'Nolan', '2005-07-30', '88 Maple Grove, Bray, County Wicklow', 'Computer Engineering','2.3','4' ,'Studying','3250', '2024-02-04','Technological University Dublin', '0857654321', 'liamnolan@example.com', 23, '2023-09-03'),
(8, 'Mia', 'McCarthy', '2005-09-21', '56 Elmwood Road, Swords, County Dublin', 'Creative Digital Media','2.8','3','Studying','1200', '2024-07-18', 'Technological University Dublin', '0862341234', 'miamccarthy@example.com', 21, '2023-09-03'),
(9, 'Noah', 'Ryan', '2006-04-15', '34 Willow Avenue, Clonmel, County Tipperary', 'Hospitality Management','3.8','2','Studying','1700', '2024-04-28', 'Technological University Dublin', '0853214321', 'noahryan@example.com', 19, '2023-09-03'),
(10, 'Grace', 'Doyle', '2005-12-18', '67 Aspen Hill, Waterford City, County Waterford', 'Biomedical Science','3.1','1','Studying','800', '2024-11-20', 'Technological University Dublin', '0875432123', 'gracedoyle@example.com', 17, '2023-09-03');



-- Insert data into PROFESSOR table
INSERT INTO PROFESSOR (PROFESSOR_ID, FIRST_NAME, SURNAME,JOB_TITLE, DOB, ADDRESS, COURSE, UNIVERSITY, DEPARTMENT, EMAIL, EMPLOYMENT_DATE,DAYS_OFF) VALUES
(1, 'John', 'Doe','Lecturer' ,'1975-03-02', '123 Main Street, Dublin 8', 'Digital Forensics and Cybersecurity', 'Technological University Dublin', 'Department of Computer Science', 'john.doe@example.com', '2012-03-19','120'),
(2, 'Mary', 'O\'Brien','Lecturer', '1980-07-15', '45 Ashfield Road, Galway City', 'Information Technology (Computing)', 'Technological University Dublin', 'Department of Computer Science', 'mary.obrien@example.com', '2015-06-01','90'),
(3, 'Liam', 'Murphy','Office Worker', '1968-11-10', '78 Maple Road, Cork City', 'Digital Forensics and Cybersecurity', 'Technological University Dublin', 'Department of Computer Science', 'liam.murphy@example.com', '2010-09-10','134'),
(4, 'Sarah', 'Walsh','Lecturer', '1985-04-20', '32 Oakwood Avenue, Limerick', 'Information Technology (Computing)', 'Technological University Dublin', 'Department of Computer Science', 'sarah.walsh@example.com', '2017-01-15','79'),
(5, 'Michael', 'Kelly','Office Worker', '1972-02-28', '56 Willow Park, Waterford City', 'Digital Forensics and Cybersecurity', 'Technological University Dublin', 'Department of Computer Science', 'michael.kelly@example.com', '2008-05-23','165'),
(6, 'Emma', 'Byrne','Lecturer', '1979-09-18', '89 Elm Street, Kilkenny', 'Information Technology (Computing)', 'Technological University Dublin', 'Department of Computer Science', 'emma.byrne@example.com', '2014-08-10','138'),
(7, 'James', 'Ryan','YearHead', '1982-06-30', '14 Beech Grove, Sligo', 'Digital Forensics and Cybersecurity', 'Technological University Dublin', 'Department of Computer Science', 'james.ryan@example.com', '2016-03-05','84'),
(8, 'Olivia', 'Nolan','Lecturer', '1976-12-25', '65 Birch Lane, Carlow Town', 'Information Technology (Computing)', 'Technological University Dublin', 'Department of Computer Science', 'olivia.nolan@example.com', '2011-07-20','127'),
(9, 'Daniel', 'Healy','Lecturer', '1983-01-11', '23 Cedar Close, Wexford Town', 'Digital Forensics and Cybersecurity', 'Technological University Dublin', 'Department of Computer Science', 'daniel.healy@example.com', '2018-09-25','69'),
(10, 'Sophia', 'Moore','Lecturer', '1988-05-09', '47 Pine Crescent, Dundalk', 'Information Technology (Computing)', 'Technological University Dublin', 'Department of Computer Science', 'sophia.moore@example.com', '2022-11-12','54');

/* -- QUERY 1 
 UPDATE STUDENT
 SET YEAR = 2
 WHERE YEAR = 1 ;
 select * from student;
*/
/* -- Query2
UPDATE STUDENT
SET STATUS = 'Completed'
WHERE YEAR = 4;
select STUDENT_ID, FIRST_NAME , SURNAME, STATUS from student;
*/

/* -- Query 3
DELETE FROM STUDENT
WHERE FEES > 0 
  AND DATEDIFF(CURDATE(), LAST_PAID) > 180;
  select STUDENT_ID,FIRST_NAME,SURNAME,FEES from student;
*/

/* -- Query 4
SELECT FIRST_NAME,SURNAME,GRADE FROM student
ORDER BY GRADE DESC;
*/

/* -- Query 5
INSERT INTO UNIVERSITY VALUES 
(2, 'Dublin City University','Carolina Banks','01-700 2500','County Dublin','09:00' , 32500, 4000);
INSERT INTO DEPARTMENT VALUES 
(11, 'Department of Psychology', 'Dr Kevin Smith', '012205615', 'Technological University Dublin');
INSERT INTO COURSE (COURSE_ID, COURSE_NAME, ENROLLMENT_LIMIT,STUDENTS_TAKING, START_DATE, END_DATE, UNIVERSITY, DEPARTMENT, DURATION_YRS,COURSE_LEVEL,COURSE_DEGREE,Delivery) VALUES 
(871, 'Psychology',120, 35, '2024-09-01', '2028-05-31', 'Technological University Dublin', 'Department of Psychology', 4, '8', 'Higher Bachelors', 'In Person');
INSERT INTO STUDENT VALUES 
(11, 'Anna', 'Smith', '2005-04-10', '45 Maple Street, Dublin', 'Psychology', 3.5, 1, 'Studying', 2000, '2024-01-01', 'Technological University Dublin', '0861234567', 'anna.smith@example.com', 5, '2024-09-01');
INSERT INTO PROFESSOR (PROFESSOR_ID, FIRST_NAME, SURNAME,JOB_TITLE, DOB, ADDRESS, COURSE, UNIVERSITY, DEPARTMENT, EMAIL, EMPLOYMENT_DATE,DAYS_OFF) VALUES 
(11,'David','Taylor','Lecturer','1980-11-20','123 Elm Street, Dublin','Psychology','Technological University Dublin','Department of Psychology','david.taylor@ucd.ie', '2024-01-15', 100);
SELECT * FROM UNIVERSITY;
*/

/* -- Query 6
DELETE professor FROM PROFESSOR WHERE PROFESSOR_ID = 10; 
DELETE STUDENT FROM STUDENT WHERE STUDENT_ID = 10;
DELETE DEPARTMENT FROM DEPARTMENT WHERE DEPT_ID = 10;
DELETE COURSE FROM COURSE WHERE COURSE_ID = 870;
DELETE UNIVERSITY FROM UNIVERSITY WHERE UNI_ID = 2;
SELECT * FROM COURSE;
*/

/* -- Query 7
SELECT PROFESSOR_ID, FIRST_NAME, SURNAME, DAYS_OFF
FROM PROFESSOR
ORDER BY DAYS_OFF ASC;
*/

/* -- Query 8
SELECT COUNT(*) AS Business_Students
FROM STUDENT
WHERE COURSE LIKE '%Business%';
*/

/* -- Query 9
UPDATE professor
SET JOB_TITLE = 'Administrator'
WHERE JOB_TITLE = 'Office Worker';
select PROFESSOR_ID,FIRST_NAME,SURNAME,JOB_TITLE from PROFESSOR;
*/

/*-- Query 10
UPDATE COURSE
SET COURSE_DEGREE = 'Doctorial'
WHERE COURSE_DEGREE = 'PHD';
select COURSE_ID,COURSE_NAME,COURSE_DEGREE from COURSE;
*/

/* -- Query 11
 update COURSE
 SET DELIVERY = 'Online';
 select COURSE_ID,Delivery, COURSE_NAME from COURSE;
*/

/*-- Query 12
 ALTER TABLE UNIVERSITY MODIFY OPENING_TIMES VARCHAR(100);
 UPDATE UNIVERSITY 
 SET OPENING_TIMES = 'Closed to visitors';
 select * from UNIVERSITY;
 */
 
/*  -- Query 13
SET FOREIGN_KEY_CHECKS = 0;
DELETE FROM COURSE;
SET FOREIGN_KEY_CHECKS = 1;
select * FROM COURSE;
*/

/* -- Query 14
SET FOREIGN_KEY_CHECKS = 0;
DELETE FROM COURSE
WHERE COURSE_LEVEL <= 6;
SET FOREIGN_KEY_CHECKS = 1;
select COURSE_ID,COURSE_NAME,COURSE_LEVEL FROM COURSE
*/
 
/* -- Query 15
 UPDATE UNIVERSITY
 SET UNI_PHONE ='01-765 4321';
 SELECT * FROM UNIVERSITY;
*/
 
/*  -- QUERY 16
  UPDATE UNIVERSITY
  SET UNI_DEAN ='Michael Dean';
  SELECT * FROM UNIVERSITY;
  */
  
/* -- Query 17
  SELECT FIRST_NAME,SURNAME,EMPLOYMENT_DATE,JOB_TITLE FROM PROFESSOR
  WHERE datediff(CURDATE(), EMPLOYMENT_DATE) > 1461; 
*/
 
/* -- QUERY 18
 SELECT COURSE_ID,COURSE_NAME,DURATION_YRS,STUDENTS_TAKING FROM COURSE 
 WHERE DURATION_YRS > 1.5
 AND STUDENTS_TAKING >= 20
*/
 
/* -- QUERY 19
 SELECT FIRST_NAME, SURNAME, ADDRESS FROM STUDENT
 WHERE ADDRESS LIKE ('%Road%')
*/
 
/*  -- QUERY 20
DROP VIEW IF EXISTS student_course_professor;

CREATE VIEW student_course_professor AS
SELECT 
    STUDENT.FIRST_NAME AS StudentFirstName,
    STUDENT.SURNAME AS StudentSurname,
    COURSE.COURSE_NAME AS CourseName,
    PROFESSOR.FIRST_NAME AS ProfessorFirstName,
    PROFESSOR.SURNAME AS ProfessorSurname
FROM 
    STUDENT
JOIN 
    COURSE ON STUDENT.COURSE = COURSE.COURSE_NAME
JOIN 
    PROFESSOR ON COURSE.COURSE_NAME = PROFESSOR.COURSE;
    select * from student_course_professor;
*/