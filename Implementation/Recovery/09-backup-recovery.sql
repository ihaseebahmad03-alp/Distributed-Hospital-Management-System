-- Distributed Hospital Management System
-- Backup and Recovery Demonstration
-- Oracle SQL

-- 1. Create a backup copy of patient records

CREATE TABLE Patient_Backup AS
SELECT * FROM Patient;

-- 2. Create a backup copy of appointment records

CREATE TABLE Appointment_Backup AS
SELECT * FROM Appointment;

-- 3. Create a backup copy of billing records

CREATE TABLE Billing_Backup AS
SELECT * FROM Billing;

-- 4. Verify backup records

SELECT * FROM Patient_Backup;

SELECT * FROM Appointment_Backup;

SELECT * FROM Billing_Backup;

-- 5. Compare original and backup record counts

SELECT
(SELECT COUNT() FROM Patient) AS Original_Count,
(SELECT COUNT() FROM Patient_Backup) AS Backup_Count
FROM DUAL;

-- 6. Example recovery into a separate table
-- Run only if the recovery table does not already exist.

-- CREATE TABLE Patient_Restored AS
-- SELECT * FROM Patient_Backup;

-- 7. Verify restored records

-- SELECT * FROM Patient_Restored;

COMMIT;

-- Note:
-- These are logical table copies for demonstration.
-- Production Oracle backups should use RMAN
-- and appropriate recovery procedures.
