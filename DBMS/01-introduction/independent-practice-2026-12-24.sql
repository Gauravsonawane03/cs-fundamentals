
-- ============================================
-- DBMS: Independent JOIN Practice
-- Date: 2026-12-24
-- Tables: Students and Departments
-- ============================================

-- QUERY 1: INNER JOIN
-- Retrieve student names with their department names.
-- Only matching records are returned.

SELECT
    s.Name,
    d.Department_Name
FROM Students AS s
INNER JOIN Departments AS d
ON s.Department_ID = d.Department_ID;


-- ============================================
-- QUERY 2: LEFT JOIN
-- Display all departments and their students.
-- Departments without students should also appear.

SELECT
    d.Department_Name,
    s.Name
FROM Departments AS d
LEFT JOIN Students AS s
ON d.Department_ID = s.Department_ID;


-- ============================================
-- QUERY 3: Find departments without students
-- Use LEFT JOIN and IS NULL.

SELECT
    d.Department_ID,
    d.Department_Name
FROM Departments AS d
LEFT JOIN Students AS s
ON d.Department_ID = s.Department_ID
WHERE s.Student_ID IS NULL;


-- ============================================
-- QUERY 4: Count students in each department
-- Include departments with zero students.

SELECT
    d.Department_Name,
    COUNT(s.Student_ID) AS Total_Students
FROM Departments AS d
LEFT JOIN Students AS s
ON d.Department_ID = s.Department_ID
GROUP BY d.Department_Name;


-- ============================================
-- QUERY 5: RIGHT JOIN
-- Preserve all departments using RIGHT JOIN.

SELECT
    d.Department_Name,
    s.Name
FROM Students AS s
RIGHT JOIN Departments AS d
ON s.Department_ID = d.Department_ID;


-- ============================================
-- QUERY 6: FULL OUTER JOIN
-- Preserve matching and unmatched records
-- from both tables.

SELECT
    d.Department_Name,
    s.Name
FROM Students AS s
FULL OUTER JOIN Departments AS d
ON s.Department_ID = d.Department_ID;


-- ============================================
-- QUERY 7: Filter students by department
-- Retrieve students belonging to IT.

SELECT
    s.Name,
    d.Department_Name
FROM Students AS s
INNER JOIN Departments AS d
ON s.Department_ID = d.Department_ID
WHERE d.Department_Name = 'IT';


-- ============================================
-- END OF INDEPENDENT JOIN PRACTICE
-- ============================================
