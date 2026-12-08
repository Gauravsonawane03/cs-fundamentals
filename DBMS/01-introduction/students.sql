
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

-- 3. INSERT RECORDS
INSERT INTO Students
(Student_ID, Name, Age, Branch, CGPA)
VALUES
(104, 'Neha', 21, 'IT', 8.9);

-- 4. SELECT: Retrieve all columns and records
SELECT * FROM Students;

-- 5. SELECT: Retrieve specific columns
SELECT Name, CGPA FROM Students;

-- 6. WHERE: Filter by branch
SELECT * FROM Students
WHERE Branch = 'IT';

-- 7. WHERE: Filter by CGPA
SELECT Name FROM Students
WHERE CGPA > 8.5;

-- 8. UPDATE: Modify existing record
UPDATE Students
SET CGPA = 9.2
WHERE Student_ID = 104;

-- Verify UPDATE
SELECT * FROM Students;

-- 9. DELETE: Remove a specific record
DELETE FROM Students
WHERE Student_ID = 104;

-- Verify DELETE
SELECT * FROM Students;

-- Verify that the table still exists
SELECT name FROM sqlite_master
WHERE type = 'table' AND name = 'Students';
