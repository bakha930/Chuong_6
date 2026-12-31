\echo == 6.12a
SELECT Name FROM STUDENT WHERE Class = 4 AND Major = 'CS';
\echo == 6.12b
SELECT DISTINCT C.Course_name FROM COURSE C JOIN SECTION S ON C.Course_number = S.Course_number
WHERE S.Instructor = 'King' AND S.Year IN ('07','08');
\echo == 6.12c
SELECT S.Course_number, S.Semester, S.Year, COUNT(G.Student_number) AS No_of_students
FROM SECTION S LEFT JOIN GRADE_REPORT G ON S.Section_identifier = G.Section_identifier
WHERE S.Instructor = 'King' GROUP BY S.Section_identifier, S.Course_number, S.Semester, S.Year;
\echo == 6.12d
SELECT ST.Name, C.Course_name, C.Course_number, C.Credit_hours, S.Semester, S.Year, G.Grade
FROM STUDENT ST JOIN GRADE_REPORT G ON ST.Student_number = G.Student_number
JOIN SECTION S ON G.Section_identifier = S.Section_identifier
JOIN COURSE C ON S.Course_number = C.Course_number
WHERE ST.Class = 4 AND ST.Major = 'CS';
\echo == 6.13
BEGIN;
INSERT INTO STUDENT VALUES ('Johnson', 25, 1, 'Math');
UPDATE STUDENT SET Class = 2 WHERE Name = 'Smith';
INSERT INTO COURSE VALUES ('Knowledge Engineering', 'cs4390', 3, 'cs');
DELETE FROM STUDENT WHERE Name = 'Smith' AND Student_number = 17;
SELECT * FROM STUDENT;
ROLLBACK;
