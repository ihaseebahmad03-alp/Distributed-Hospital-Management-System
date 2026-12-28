-- Sample Data for Distributed Hospital Management System

-- 1. Hospitals
INSERT INTO Hospital VALUES (1, 'Main Hospital', 'Faisalabad');
INSERT INTO Hospital VALUES (2, 'North Branch Hospital', 'Faisalabad North');
INSERT INTO Hospital VALUES (3, 'South Branch Hospital', 'Faisalabad South');

-- 2. Departments
INSERT INTO Department VALUES (101, 1, 'Cardiology');
INSERT INTO Department VALUES (102, 1, 'Neurology');
INSERT INTO Department VALUES (201, 2, 'Emergency');
INSERT INTO Department VALUES (202, 2, 'Pediatrics');
INSERT INTO Department VALUES (301, 3, 'Orthopedics');
INSERT INTO Department VALUES (302, 3, 'General Medicine');

-- 3. Doctors
INSERT INTO Doctor VALUES
(1001, 1, 101, 'Dr. Ahmed', 'Cardiologist', '03001234567');

INSERT INTO Doctor VALUES
(1002, 1, 102, 'Dr. Sara', 'Neurologist', '03001234568');

INSERT INTO Doctor VALUES
(2001, 2, 201, 'Dr. Ali', 'Emergency Specialist', '03001234569');

INSERT INTO Doctor VALUES
(3001, 3, 301, 'Dr. Hassan', 'Orthopedic Specialist', '03001234570');

-- 4. Patients
INSERT INTO Patient VALUES
(5001, 1, 'Usman Khan', 'Male',
DATE '2000-05-12', '03001111111', 'Faisalabad');

INSERT INTO Patient VALUES
(5002, 1, 'Ayesha Malik', 'Female',
DATE '1998-08-20', '03002222222', 'Faisalabad');

INSERT INTO Patient VALUES
(5003, 2, 'Bilal Ahmed', 'Male',
DATE '2002-03-15', '03003333333', 'Faisalabad North');

INSERT INTO Patient VALUES
(5004, 3, 'Fatima Noor', 'Female',
DATE '1999-11-10', '03004444444', 'Faisalabad South');

-- 5. Appointments
INSERT INTO Appointment VALUES
(7001, 1, 5001, 1001,
TIMESTAMP '2026-12-20 10:00:00', 'Completed');

INSERT INTO Appointment VALUES
(7002, 1, 5002, 1002,
TIMESTAMP '2026-12-21 11:00:00', 'Scheduled');

INSERT INTO Appointment VALUES
(7003, 2, 5003, 2001,
TIMESTAMP '2026-12-22 12:00:00', 'Completed');

INSERT INTO Appointment VALUES
(7004, 3, 5004, 3001,
TIMESTAMP '2026-12-23 09:30:00', 'Scheduled');

-- 6. Medical Records
INSERT INTO Medical_Record VALUES
(8001, 1, 5001, 1001, 'Blood pressure issue',
'Medication and regular monitoring', DATE '2026-12-20');

INSERT INTO Medical_Record VALUES
(8002, 2, 5003, 2001, 'Fever',
'Medication and rest', DATE '2026-12-22');

-- 7. Billing
INSERT INTO Billing VALUES
(9001, 1, 5001, 7001, 2500.00, 'Paid',
DATE '2026-12-20');

INSERT INTO Billing VALUES
(9002, 2, 5003, 7003, 1800.00, 'Pending',
DATE '2026-12-22');

-- 8. User Accounts
INSERT INTO User_Account VALUES
(1, 1, 'admin_main', 'DEMO_HASH_REPLACE_BEFORE_USE', 'Administrator');

INSERT INTO User_Account VALUES
(2, 2, 'admin_north', 'DEMO_HASH_REPLACE_BEFORE_USE', 'Administrator');

INSERT INTO User_Account VALUES
(3, 3, 'admin_south', 'DEMO_HASH_REPLACE_BEFORE_USE', 'Administrator');

COMMIT;
