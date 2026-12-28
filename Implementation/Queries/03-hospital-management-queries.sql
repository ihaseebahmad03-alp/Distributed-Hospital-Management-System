-- Distributed Hospital Management System
-- Hospital Management Queries

-- 1. Display all hospitals
SELECT * FROM Hospital;

-- 2. Display all departments with hospital names
SELECT
H.Hospital_Name,
D.Department_Name
FROM Hospital H
JOIN Department D
ON H.Hospital_ID = D.Hospital_ID;

-- 3. Display doctors with their departments and hospitals
SELECT
Doc.Doctor_Name,
Doc.Specialization,
D.Department_Name,
H.Hospital_Name
FROM Doctor Doc
JOIN Department D
ON Doc.Department_ID = D.Department_ID
JOIN Hospital H
ON Doc.Hospital_ID = H.Hospital_ID;

-- 4. Display all patients with their hospital names
SELECT
P.Patient_ID,
P.Patient_Name,
P.Phone,
H.Hospital_Name
FROM Patient P
JOIN Hospital H
ON P.Hospital_ID = H.Hospital_ID;

-- 5. Display appointments with patient and doctor details
SELECT
A.Appointment_ID,
P.Patient_Name,
Doc.Doctor_Name,
A.Appointment_Date,
A.Status
FROM Appointment A
JOIN Patient P
ON A.Patient_ID = P.Patient_ID
JOIN Doctor Doc
ON A.Doctor_ID = Doc.Doctor_ID;

-- 6. Display medical records
SELECT
P.Patient_Name,
Doc.Doctor_Name,
M.Diagnosis,
M.Treatment,
M.Record_Date
FROM Medical_Record M
JOIN Patient P
ON M.Patient_ID = P.Patient_ID
JOIN Doctor Doc
ON M.Doctor_ID = Doc.Doctor_ID;

-- 7. Display billing information
SELECT
B.Bill_ID,
P.Patient_Name,
B.Amount,
B.Payment_Status,
B.Bill_Date
FROM Billing B
JOIN Patient P
ON B.Patient_ID = P.Patient_ID;

-- 8. Count patients in each hospital
SELECT
H.Hospital_Name,
COUNT(P.Patient_ID) AS Total_Patients
FROM Hospital H
LEFT JOIN Patient P
ON H.Hospital_ID = P.Hospital_ID
GROUP BY H.Hospital_Name;

-- 9. Display pending bills
SELECT *
FROM Billing
WHERE Payment_Status = 'Pending';

-- 10. Display scheduled appointments
SELECT *
FROM Appointment
WHERE Status = 'Scheduled';
