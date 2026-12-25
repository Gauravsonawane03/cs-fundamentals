
-- =====================================================
-- CS FUNDAMENTALS — DBMS
-- Date: 25 December 2026
-- Topic: Aggregate Revision + Mixed JOIN Practice
-- =====================================================

-- DATABASE:
-- students.db
--
-- TABLES:
-- Students(Student_ID, Name, Age, Branch, CGPA, Department_ID)
-- Departments(Department_ID, Department_Name)

-- =====================================================
-- QUERY 1: Average CGPA by department
-- Find departments with average CGPA below 8.5.
-- =====================================================

SELECT
    d.Department_Name,
    AVG(s.CGPA) AS AVG_CGPA
FROM Students AS s
INNER JOIN Departments AS d
    ON s.Department_ID = d.Department_ID
GROUP BY d.Department_Name
HAVING AVG(s.CGPA) < 8.5;


-- =====================================================
-- QUERY 2: Count students in each department
-- Include departments with zero students.
-- =====================================================

SELECT
    d.Department_Name,
    COUNT(s.Student_ID) AS Total_Students
FROM Departments AS d
LEFT JOIN Students AS s
    ON d.Department_ID = s.Department_ID
GROUP BY d.Department_Name;


-- =====================================================
-- QUERY 3: Final mixed SQL challenge
-- Display department name, student count and average CGPA.
-- Include departments with zero students during the JOIN,
-- but display only departments with average CGPA > 8.
-- =====================================================

SELECT
    d.Department_Name,
    COUNT(s.Student_ID) AS Total_Students,
    AVG(s.CGPA) AS AVG_CGPA
FROM Departments AS d
LEFT JOIN Students AS s
    ON d.Department_ID = s.Department_ID
GROUP BY d.Department_Name
HAVING AVG(s.CGPA) > 8;


-- =====================================================
-- CONCEPTUAL REVISION
-- =====================================================

-- 1. WHERE filters individual rows before grouping.
-- 2. HAVING filters groups after aggregation.
-- 3. COUNT(s.Student_ID) counts matching students.
-- 4. COUNT(*) counts result rows, including unmatched
--    LEFT JOIN rows.
-- 5. LEFT JOIN preserves every row from the left table.
-- 6. INNER JOIN returns only matching rows.
-- 7. RIGHT JOIN preserves every row from the right table.
-- 8. FULL OUTER JOIN preserves matching and unmatched
--    rows from both tables.
-- 9. IS NULL identifies unmatched records when checking
--    a right-table column after a LEFT JOIN.
-- 10. AVG() returns NULL when a group has no non-NULL
--     values to average.

-- =====================================================
-- END OF PRACTICE
-- =====================================================
