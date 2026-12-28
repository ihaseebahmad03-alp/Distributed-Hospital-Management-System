-- Distributed Hospital Management System
-- Horizontal Fragmentation by Hospital_ID
-- Oracle SQL

-- 1. Patient Fragments

CREATE OR REPLACE VIEW Main_Patient AS
SELECT * FROM Patient
WHERE Hospital_ID = 1;

CREATE OR REPLACE VIEW North_Patient AS
SELECT * FROM Patient
WHERE Hospital_ID = 2;

CREATE OR REPLACE VIEW South_Patient AS
SELECT * FROM Patient
WHERE Hospital_ID = 3;

-- 2. Appointment Fragments

CREATE OR REPLACE VIEW Main_Appointment AS
SELECT * FROM Appointment
WHERE Hospital_ID = 1;

CREATE OR REPLACE VIEW North_Appointment AS
SELECT * FROM Appointment
WHERE Hospital_ID = 2;

CREATE OR REPLACE VIEW South_Appointment AS
SELECT * FROM Appointment
WHERE Hospital_ID = 3;

-- 3. Medical Record Fragments

CREATE OR REPLACE VIEW Main_Medical_Record AS
SELECT * FROM Medical_Record
WHERE Hospital_ID = 1;

CREATE OR REPLACE VIEW North_Medical_Record AS
SELECT * FROM Medical_Record
WHERE Hospital_ID = 2;

CREATE OR REPLACE VIEW South_Medical_Record AS
SELECT * FROM Medical_Record
WHERE Hospital_ID = 3;

-- 4. Billing Fragments

CREATE OR REPLACE VIEW Main_Billing AS
SELECT * FROM Billing
WHERE Hospital_ID = 1;

CREATE OR REPLACE VIEW North_Billing AS
SELECT * FROM Billing
WHERE Hospital_ID = 2;

CREATE OR REPLACE VIEW South_Billing AS
SELECT * FROM Billing
WHERE Hospital_ID = 3;

-- 5. Verify Patient Fragments

SELECT * FROM Main_Patient;

SELECT * FROM North_Patient;

SELECT * FROM South_Patient;

-- 6. Verify Appointment Fragments

SELECT * FROM Main_Appointment;

SELECT * FROM North_Appointment;

SELECT * FROM South_Appointment;
