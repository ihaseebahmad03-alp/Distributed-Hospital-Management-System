-- Distributed Hospital Management System
-- Database Security
-- Oracle SQL

-- 1. Create application roles

CREATE ROLE Hospital_Admin;
CREATE ROLE Hospital_Doctor;
CREATE ROLE Hospital_Receptionist;
CREATE ROLE Hospital_Billing_Staff;

-- 2. Grant permissions to roles

GRANT SELECT, INSERT, UPDATE, DELETE
ON Patient TO Hospital_Admin;

GRANT SELECT, INSERT, UPDATE, DELETE
ON Appointment TO Hospital_Admin;

GRANT SELECT, INSERT, UPDATE, DELETE
ON Medical_Record TO Hospital_Admin;

GRANT SELECT, INSERT, UPDATE, DELETE
ON Billing TO Hospital_Admin;

-- Doctor permissions

GRANT SELECT ON Patient TO Hospital_Doctor;
GRANT SELECT, INSERT, UPDATE
ON Medical_Record TO Hospital_Doctor;

GRANT SELECT, INSERT, UPDATE
ON Appointment TO Hospital_Doctor;

-- Receptionist permissions

GRANT SELECT, INSERT, UPDATE
ON Patient TO Hospital_Receptionist;

GRANT SELECT, INSERT, UPDATE
ON Appointment TO Hospital_Receptionist;

-- Billing staff permissions

GRANT SELECT ON Patient TO Hospital_Billing_Staff;

GRANT SELECT, INSERT, UPDATE
ON Billing TO Hospital_Billing_Staff;

-- 3. Verify created roles

SELECT ROLE
FROM DBA_ROLES
WHERE ROLE IN (
'HOSPITAL_ADMIN',
'HOSPITAL_DOCTOR',
'HOSPITAL_RECEPTIONIST',
'HOSPITAL_BILLING_STAFF'
);

-- 4. Example user assignment
-- Run after creating the relevant database users.

-- GRANT Hospital_Admin TO admin_user;
-- GRANT Hospital_Doctor TO doctor_user;
-- GRANT Hospital_Receptionist TO receptionist_user;
-- GRANT Hospital_Billing_Staff TO billing_user;

-- Note:
-- Run this script using an authorized Oracle account.
-- DBA_ROLES access may require DBA privileges.
