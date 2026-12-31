-- Bài 6.5: định nghĩa cơ sở dữ liệu UNIVERSITY (Hình 1.2, 2.1) kèm dữ liệu mẫu
CREATE TABLE STUDENT (Name VARCHAR(30) NOT NULL, Student_number INT PRIMARY KEY, Class INT, Major VARCHAR(10));
CREATE TABLE COURSE (Course_name VARCHAR(40) NOT NULL, Course_number VARCHAR(10) PRIMARY KEY, Credit_hours INT CHECK (Credit_hours > 0), Department VARCHAR(10));
CREATE TABLE PREREQUISITE (
  Course_number VARCHAR(10) REFERENCES COURSE ON DELETE CASCADE ON UPDATE CASCADE,
  Prerequisite_number VARCHAR(10) REFERENCES COURSE ON DELETE RESTRICT ON UPDATE CASCADE,
  PRIMARY KEY (Course_number, Prerequisite_number));
CREATE TABLE SECTION (Section_identifier INT PRIMARY KEY,
  Course_number VARCHAR(10) NOT NULL REFERENCES COURSE ON UPDATE CASCADE,
  Semester VARCHAR(10), Year CHAR(2), Instructor VARCHAR(30));
CREATE TABLE GRADE_REPORT (
  Student_number INT REFERENCES STUDENT ON DELETE CASCADE ON UPDATE CASCADE,
  Section_identifier INT REFERENCES SECTION ON UPDATE CASCADE,
  Grade CHAR(1), PRIMARY KEY (Student_number, Section_identifier));
INSERT INTO STUDENT VALUES ('Smith',17,1,'CS'),('Brown',8,2,'CS');
INSERT INTO COURSE VALUES ('Intro to Computer Science','CS1310',4,'CS'),('Data Structures','CS3320',4,'CS'),('Discrete Mathematics','MATH2410',3,'MATH'),('Database','CS3380',3,'CS');
INSERT INTO PREREQUISITE VALUES ('CS3380','CS3320'),('CS3380','MATH2410'),('CS3320','CS1310');
INSERT INTO SECTION VALUES (85,'MATH2410','Fall','07','King'),(92,'CS1310','Fall','07','Anderson'),(102,'CS3320','Spring','08','Knuth'),(112,'MATH2410','Fall','08','Chang'),(119,'CS1310','Fall','08','Anderson'),(135,'CS3380','Fall','08','Stone');
INSERT INTO GRADE_REPORT VALUES (17,112,'B'),(17,119,'C'),(8,85,'A'),(8,92,'A'),(8,102,'B'),(8,135,'A');
