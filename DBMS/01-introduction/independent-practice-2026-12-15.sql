
-- =========================================
-- DBMS: Independent SQL Practice
-- Date: 15 December 2026
-- Topics: Aggregate Functions, GROUP BY, HAVING
-- Table: Students
-- =========================================


-- Query 1: Calculate overall student statistics
-- Total students, total CGPA, average, minimum and maximum CGPA

SELECT
    COUNT(*) AS Total_Students,
    SUM(CGPA) AS Total_CGPA,
    AVG(CGPA) AS Average_CGPA,
    MIN(CGPA) AS Lowest_CGPA,
    MAX(CGPA) AS Highest_CGPA
FROM Students;


-- Query 2: Count the number of students in each branch

SELECT
    Branch,
    COUNT(*) AS Total_Students
FROM Students
GROUP BY Branch;


-- Query 3: Count students older than 20 in each branch
-- Sort branches by student count in descending order

SELECT
    Branch,
    COUNT(*) AS Total_Students
FROM Students
WHERE Age > 20
GROUP BY Branch
ORDER BY Total_Students DESC;


-- Query 4: Find the highest CGPA in each branch
-- Display only branches with a highest CGPA greater than 8.5

SELECT
    Branch,
    MAX(CGPA) AS Highest_CGPA
FROM Students
GROUP BY Branch
HAVING MAX(CGPA) > 8.5;


-- Query 5: Show branch-wise student statistics
-- Include only branches with an average CGPA >= 8.5

SELECT
    Branch,
    COUNT(*) AS Total_Students,
    AVG(CGPA) AS Average_CGPA,
    MAX(CGPA) AS Highest_CGPA
FROM Students
GROUP BY Branch
HAVING AVG(CGPA) >= 8.5;
