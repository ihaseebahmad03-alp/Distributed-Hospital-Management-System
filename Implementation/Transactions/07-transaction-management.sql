-- Distributed Hospital Management System
-- Transaction Management
-- Oracle SQL

-- 1. Start a transaction by registering a patient

INSERT INTO Patient (
Patient_ID,
Hospital_ID,
Patient_Name,
Gender,
Date_Of_Birth,
Phone,
Address
)
VALUES (
5010,
1,
'Test Patient',
'Male',
DATE '2001-01-15',
'03005555555',
'Faisalabad'
);

-- 2. Create an appointment for the patient

INSERT INTO Appointment (
Appointment_ID,
Hospital_ID,
Patient_ID,
Doctor_ID,
Appointment_Date,
Status
)
VALUES (
7010,
1,
5010,
1001,
TIMESTAMP '2026-12-29 10:00:00',
'Scheduled'
);

-- 3. Create a bill

INSERT INTO Billing (
Bill_ID,
Hospital_ID,
Patient_ID,
Appointment_ID,
Amount,
Payment_Status,
Bill_Date
)
VALUES (
9010,
1,
5010,
7010,
2000.00,
'Pending',
DATE '2026-12-29'
);

-- 4. Save all changes
COMMIT;

-- 5. Verify the transaction
SELECT * FROM Patient
WHERE Patient_ID = 5010;

SELECT * FROM Appointment
WHERE Appointment_ID = 7010;

SELECT * FROM Billing
WHERE Bill_ID = 9010;

-- 6. Example of transaction rollback
-- Use only when testing an uncommitted transaction.

-- UPDATE Patient
-- SET Address = 'Temporary Address'
-- WHERE Patient_ID = 5010;

-- ROLLBACK;
