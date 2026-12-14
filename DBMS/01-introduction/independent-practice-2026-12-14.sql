-- =========================================
-- DBMS: Independent SQL Practice
-- Date: 14 December 2026
-- Focus: Logical Grouping and Precedence
-- Table: Students
-- =========================================


-- Query 1: Students with CGPA >= 8.5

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
-- Parentheses group the OR conditions

SELECT Name, Branch, CGPA
FROM Students
WHERE (Branch = 'IT' OR Branch = 'EXTC')
AND NOT (CGPA < 8.5)
ORDER BY CGPA DESC;


-- Query 4: Students not from Mechanical
-- CGPA greater than 8

SELECT Name, Branch, CGPA
FROM Students
WHERE (NOT Branch = 'Mechanical') AND CGPA > 8
ORDER BY CGPA ASC;


-- Query 5: Combined conditions using AND and OR

SELECT Name, Age, Branch, CGPA
FROM Students
WHERE (Branch = 'IT' OR Branch = 'EXTC')
AND (Age < 22)
AND (CGPA < 8.5 OR CGPA > 9)
ORDER BY CGPA DESC;