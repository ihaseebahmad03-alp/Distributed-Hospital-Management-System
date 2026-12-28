-- Distributed Hospital Management System
-- Main Database Schema

CREATE TABLE Hospital (
    Hospital_ID INT PRIMARY KEY,
    Hospital_Name VARCHAR(100) NOT NULL,
    Location VARCHAR(150) NOT NULL
);

CREATE TABLE Department (
    Department_ID INT PRIMARY KEY,
    Hospital_ID INT NOT NULL,
    Department_Name VARCHAR(100) NOT NULL,
    FOREIGN KEY (Hospital_ID)
        REFERENCES Hospital(Hospital_ID)
);

CREATE TABLE Doctor (
    Doctor_ID INT PRIMARY KEY,
    Hospital_ID INT NOT NULL,
    Department_ID INT NOT NULL,
    Doctor_Name VARCHAR(100) NOT NULL,
    Specialization VARCHAR(100),
    Phone VARCHAR(20),
    FOREIGN KEY (Hospital_ID)
        REFERENCES Hospital(Hospital_ID),
    FOREIGN KEY (Department_ID)
        REFERENCES Department(Department_ID)
);

CREATE TABLE Patient (
    Patient_ID INT PRIMARY KEY,
    Hospital_ID INT NOT NULL,
    Patient_Name VARCHAR(100) NOT NULL,
    Gender VARCHAR(20),
    Date_Of_Birth DATE,
    Phone VARCHAR(20),
    Address VARCHAR(200),
    FOREIGN KEY (Hospital_ID)
        REFERENCES Hospital(Hospital_ID)
);

CREATE TABLE Appointment (
    Appointment_ID INT PRIMARY KEY,
    Hospital_ID INT NOT NULL,
    Patient_ID INT NOT NULL,
    Doctor_ID INT NOT NULL,
    Appointment_Date TIMESTAMP NOT NULL,
    Status VARCHAR(30) DEFAULT 'Scheduled',
    FOREIGN KEY (Hospital_ID)
        REFERENCES Hospital(Hospital_ID),
    FOREIGN KEY (Patient_ID)
        REFERENCES Patient(Patient_ID),
    FOREIGN KEY (Doctor_ID)
        REFERENCES Doctor(Doctor_ID)
);

CREATE TABLE Medical_Record (
    Record_ID INT PRIMARY KEY,
    Hospital_ID INT NOT NULL,
    Patient_ID INT NOT NULL,
    Doctor_ID INT NOT NULL,
    Diagnosis VARCHAR(500),
    Treatment VARCHAR(500),
    Record_Date DATE NOT NULL,
    FOREIGN KEY (Hospital_ID)
        REFERENCES Hospital(Hospital_ID),
    FOREIGN KEY (Patient_ID)
        REFERENCES Patient(Patient_ID),
    FOREIGN KEY (Doctor_ID)
        REFERENCES Doctor(Doctor_ID)
);

CREATE TABLE Billing (
    Bill_ID INT PRIMARY KEY,
    Hospital_ID INT NOT NULL,
    Patient_ID INT NOT NULL,
    Appointment_ID INT,
    Amount DECIMAL(10,2) NOT NULL,
    Payment_Status VARCHAR(30) DEFAULT 'Pending',
    Bill_Date DATE NOT NULL,
    FOREIGN KEY (Hospital_ID)
        REFERENCES Hospital(Hospital_ID),
    FOREIGN KEY (Patient_ID)
        REFERENCES Patient(Patient_ID),
    FOREIGN KEY (Appointment_ID)
        REFERENCES Appointment(Appointment_ID)
);

CREATE TABLE User_Account (
    User_ID INT PRIMARY KEY,
    Hospital_ID INT NOT NULL,
    Username VARCHAR(50) NOT NULL UNIQUE,
    Password_Hash VARCHAR(255) NOT NULL,
    Role VARCHAR(30) NOT NULL,
    FOREIGN KEY (Hospital_ID)
        REFERENCES Hospital(Hospital_ID)
);

-- Indexes for commonly searched records

CREATE INDEX idx_patient_hospital
ON Patient(Hospital_ID);

CREATE INDEX idx_doctor_hospital
ON Doctor(Hospital_ID);

CREATE INDEX idx_appointment_patient
ON Appointment(Patient_ID);

CREATE INDEX idx_appointment_doctor
ON Appointment(Doctor_ID);

CREATE INDEX idx_medical_patient
ON Medical_Record(Patient_ID);

CREATE INDEX idx_billing_patient
ON Billing(Patient_ID);
