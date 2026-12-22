
-- =========================================
-- CS FUNDAMENTALS — DBMS
-- Date: 22 December 2026
-- Topic: Aggregate Functions, GROUP BY, HAVING
-- Table: Students
-- =========================================


-- TASK A: AGGREGATE QUERIES

-- Query 1: Find the total number of students
SELECT COUNT(*) AS Total_Students
FROM Students;


-- Query 2: Calculate the average CGPA of all students
SELECT AVG(CGPA) AS Average_CGPA
FROM Students;


-- Query 3: Find the highest and lowest CGPA
SELECT
    MAX(CGPA) AS Highest_CGPA,
    MIN(CGPA) AS Lowest_CGPA
FROM Students;


-- Query 4: Count students in each department/branch
SELECT
    Branch,
    COUNT(*) AS Total_Students
FROM Students
GROUP BY Branch;


-- TASK B: GROUP BY AND HAVING

-- Query 5: Find the average CGPA for each branch
SELECT
    Branch,
    AVG(CGPA) AS Average_CGPA
FROM Students
GROUP BY Branch;


-- Query 6: Display branches whose average CGPA is greater than 8.5
SELECT
    Branch,
    AVG(CGPA) AS Average_CGPA
FROM Students
GROUP BY Branch
HAVING AVG(CGPA) > 8.5;


-- Query 7: Display branches having at least two students
SELECT
    Branch,
    COUNT(*) AS Total_Students
FROM Students
GROUP BY Branch
HAVING COUNT(*) >= 2;


-- Query 8: Find the branch with the highest average CGPA
SELECT
    Branch,
    AVG(CGPA) AS Average_CGPA
FROM Students
GROUP BY Branch
ORDER BY AVG(CGPA) DESC
LIMIT 1;


-- =========================================
-- TASK C: CONCEPTUAL UNDERSTANDING
-- =========================================

-- 1. GROUP BY creates groups of rows sharing
--    the same value in the specified column.

-- 2. WHERE filters individual rows before
--    grouping and aggregation.
--    HAVING filters groups after aggregation.

-- 3. Row filtering evaluates each record.
--    Group filtering evaluates the aggregate
--    result for each group.
