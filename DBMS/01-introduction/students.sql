
-- =========================================
-- DBMS: Introduction to SQL
-- Table: Students
-- =========================================

-- 1. RESET TABLE FOR REPEATABLE PRACTICE
DROP TABLE IF EXISTS Students;

-- 2. CREATE TABLE
CREATE TABLE Students (
    Student_ID INTEGER PRIMARY KEY,
    Name TEXT NOT NULL,
    Age INTEGER,
    Branch TEXT,
    CGPA REAL
);

-- 3. INSERT SIX SAMPLE RECORDS
INSERT INTO Students
(Student_ID, Name, Age, Branch, CGPA)
VALUES
(101, 'Neha', 21, 'IT', 8.9),
(102, 'Rahul', 22, 'EXTC', 8.2),
(103, 'Priya', 20, 'IT', 9.1),
(104, 'Amit', 21, 'Mechanical', 7.8),
(105, 'Sneha', 22, 'EXTC', 8.7),
(106, 'Karan', 20, 'IT', 8.5);

-- =========================================
-- PREVIOUS SQL PRACTICE
-- =========================================

-- 4. SELECT: Retrieve all records
SELECT * FROM Students;

-- 5. SELECT: Retrieve specific columns
SELECT Name, CGPA FROM Students;

-- 6. WHERE: Filter by branch
SELECT * FROM Students
WHERE Branch = 'IT';

-- 7. WHERE: Filter by CGPA
SELECT Name FROM Students
WHERE CGPA > 8.5;

-- =========================================
-- TODAY'S SQL PRACTICE
-- =========================================

-- 8. ORDER BY: Highest CGPA first
SELECT Name, CGPA
FROM Students
ORDER BY CGPA DESC;

-- 9. DISTINCT: Retrieve unique ages
SELECT DISTINCT Age
FROM Students;

-- 10. DISTINCT + ORDER BY
SELECT DISTINCT Age
FROM Students
ORDER BY Age ASC;

-- 11. LIMIT: Three students with highest CGPA
SELECT * FROM Students
ORDER BY CGPA DESC
LIMIT 3;

-- 12. COMPARISON OPERATOR: Age greater than 20
SELECT Name, Age, CGPA
FROM Students
WHERE Age > 20;

-- 13. AND: IT students with CGPA above 8.5
SELECT Name, Branch, CGPA
FROM Students
WHERE Branch = 'IT' AND CGPA > 8.5;

-- 14. OR: Students from IT or EXTC
SELECT Name, Branch
FROM Students
WHERE Branch = 'IT' OR Branch = 'EXTC';

-- 15. NOT: Students not from IT
SELECT Name, Branch
FROM Students
WHERE NOT Branch = 'IT';

-- =========================================
-- PREVIOUS UPDATE AND DELETE EXAMPLES
-- Run separately when practising these operations.
-- They are commented out to preserve sample data.
-- =========================================

-- UPDATE Students
-- SET CGPA = 9.2
-- WHERE Student_ID = 104;

-- DELETE FROM Students
-- WHERE Student_ID = 104;
