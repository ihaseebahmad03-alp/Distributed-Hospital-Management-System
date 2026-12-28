-- Distributed Hospital Management System
-- Testing and Verification
-- Oracle SQL

-- 1. Verify hospital records
SELECT * FROM Hospital;

-- 2. Verify department records
SELECT * FROM Department;

-- 3. Verify doctor records
SELECT * FROM Doctor;

-- 4. Verify patient records
SELECT * FROM Patient;

-- 5. Verify appointment records
SELECT * FROM Appointment;

-- 6. Verify medical records
SELECT * FROM Medical_Record;

-- 7. Verify billing records
SELECT * FROM Billing;

-- 8. Test patient fragmentation
SELECT * FROM Main_Patient;
SELECT * FROM North_Patient;
SELECT * FROM South_Patient;

-- 9. Test distributed patient query
SELECT * FROM Main_Patient
UNION ALL
SELECT * FROM North_Patient
UNION ALL
SELECT * FROM South_Patient;

-- 10. Test patient count by hospital
SELECT Hospital_ID, COUNT(*) AS Total_Patients
FROM Patient
GROUP BY Hospital_ID;

-- 11. Test pending bills
SELECT *
FROM Billing
WHERE Payment_Status = 'Pending';

-- 12. Test scheduled appointments
SELECT *
FROM Appointment
WHERE Status = 'Scheduled';

-- 13. Verify replicated hospital data
SELECT * FROM Hospital_Replica;

-- 14. Verify replicated doctor data
SELECT * FROM Doctor_Replica;

-- 15. Verify backup records
SELECT * FROM Patient_Backup;

-- 16. Verify database table availability
SELECT TABLE_NAME
FROM USER_TABLES
ORDER BY TABLE_NAME;

-- NOTE:
-- These are verification queries.
-- Actual test results must be recorded
-- after executing the scripts in Oracle Database.
