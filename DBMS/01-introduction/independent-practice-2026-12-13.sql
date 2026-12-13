
-- =========================================
-- DBMS: Independent SQL Practice
-- Date: 13 December 2026
-- Table: Students
-- =========================================

-- Query 1: CGPA greater than or equal to 8.5
SELECT Name, CGPA
FROM Students
WHERE CGPA >= 8.5;


-- Query 2: IT students older than 20
-- Sort by CGPA descending
SELECT Name, Age, CGPA
FROM Students
WHERE Branch = 'IT' AND Age > 20
ORDER BY CGPA DESC;


-- Query 3: IT or EXTC students with CGPA >= 8.5
SELECT Name, Branch, CGPA
FROM Students
WHERE (Branch = 'IT' OR Branch = 'EXTC')
AND NOT (CGPA < 8.5)
ORDER BY CGPA DESC;


-- Query 4: Unique branches in alphabetical order
SELECT DISTINCT Branch
FROM Students
ORDER BY Branch ASC;


-- Query 5: Two youngest IT students
SELECT Name, Age, Branch
FROM Students
WHERE Branch = 'IT'
ORDER BY Age ASC
LIMIT 2;
