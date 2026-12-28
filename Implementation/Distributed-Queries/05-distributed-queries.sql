-- Distributed Hospital Management System
-- Distributed Query Processing
-- Oracle SQL

-- 1. Retrieve patients from all hospital branches
SELECT * FROM Main_Patient
UNION ALL
SELECT * FROM North_Patient
UNION ALL
SELECT * FROM South_Patient;

-- 2. Retrieve appointments from all branches
SELECT * FROM Main_Appointment
UNION ALL
SELECT * FROM North_Appointment
UNION ALL
SELECT * FROM South_Appointment;

-- 3. Retrieve medical records from all branches
SELECT * FROM Main_Medical_Record
UNION ALL
SELECT * FROM North_Medical_Record
UNION ALL
SELECT * FROM South_Medical_Record;

-- 4. Retrieve billing information from all branches
SELECT * FROM Main_Billing
UNION ALL
SELECT * FROM North_Billing
UNION ALL
SELECT * FROM South_Billing;

-- 5. Count total patients across all branches
SELECT COUNT(*) AS Total_Patients
FROM (
SELECT Patient_ID FROM Main_Patient
UNION ALL
SELECT Patient_ID FROM North_Patient
UNION ALL
SELECT Patient_ID FROM South_Patient
);

-- 6. Display patient distribution by branch
SELECT Hospital_ID, COUNT(*) AS Total_Patients
FROM (
SELECT * FROM Main_Patient
UNION ALL
SELECT * FROM North_Patient
UNION ALL
SELECT * FROM South_Patient
)
GROUP BY Hospital_ID;

-- 7. Find all scheduled appointments
SELECT *
FROM (
SELECT * FROM Main_Appointment
UNION ALL
SELECT * FROM North_Appointment
UNION ALL
SELECT * FROM South_Appointment
)
WHERE Status = 'Scheduled';
