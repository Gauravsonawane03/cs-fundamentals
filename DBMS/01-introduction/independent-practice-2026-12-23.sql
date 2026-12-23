
-- =====================================================
-- CS FUNDAMENTALS: DBMS / SQL
-- Date: 23 December 2026
-- Topic: SQL JOINS
-- Database: students.db
-- =====================================================


-- =====================================================
-- TABLE RELATIONSHIP
-- =====================================================
-- Students.Department_ID is a FOREIGN KEY.
-- It references Departments.Department_ID (PRIMARY KEY).
--
-- INNER JOIN:
-- Returns only matching records from both tables.
--
-- LEFT JOIN:
-- Preserves all records from the left table.
--
-- RIGHT JOIN:
-- Preserves all records from the right table.
--
-- FULL OUTER JOIN:
-- Preserves all records from both tables.
--
-- SQLite 3.39.0+ supports RIGHT JOIN
-- and FULL OUTER JOIN.


-- =====================================================
-- QUERY 1: Retrieve students with department names
-- =====================================================

SELECT
    s.Name,
    d.Department_Name
FROM Students AS s
INNER JOIN Departments AS d
ON s.Department_ID = d.Department_ID;


-- =====================================================
-- QUERY 2: Find students belonging to IT
-- =====================================================

SELECT
    s.Name,
    d.Department_Name
FROM Students AS s
INNER JOIN Departments AS d
ON s.Department_ID = d.Department_ID
WHERE d.Department_Name = 'IT';


-- =====================================================
-- QUERY 3: Display all departments, including those
--          without students
-- =====================================================

SELECT
    d.Department_Name,
    s.Name
FROM Departments AS d
LEFT JOIN Students AS s
ON d.Department_ID = s.Department_ID;


-- =====================================================
-- QUERY 4: Count students in each department
-- =====================================================

SELECT
    d.Department_Name,
    COUNT(s.Student_ID) AS Total_Students
FROM Departments AS d
LEFT JOIN Students AS s
ON d.Department_ID = s.Department_ID
GROUP BY d.Department_Name;


-- =====================================================
-- QUERY 5: Find departments without students
-- =====================================================

SELECT
    d.Department_ID,
    d.Department_Name
FROM Departments AS d
LEFT JOIN Students AS s
ON d.Department_ID = s.Department_ID
WHERE s.Student_ID IS NULL;


-- =====================================================
-- QUERY 6: RIGHT JOIN
-- Preserve all departments
-- =====================================================

SELECT
    d.Department_Name,
    s.Name
FROM Students AS s
RIGHT JOIN Departments AS d
ON s.Department_ID = d.Department_ID;


-- =====================================================
-- QUERY 7: FULL OUTER JOIN
-- Preserve records from both tables
-- =====================================================

SELECT
    d.Department_Name,
    s.Name
FROM Students AS s
FULL OUTER JOIN Departments AS d
ON s.Department_ID = d.Department_ID;


-- =====================================================
-- END OF PRACTICE
-- =====================================================
