# Phase 2: Entity Relationship Diagram (ERD)

## 1. Introduction

The Entity Relationship Diagram represents the logical database structure of the Distributed Hospital Management System.

It identifies the main entities, their attributes, primary keys, foreign keys, and relationships.

## 2. Main Entities

### 2.1 Hospital
- Hospital_ID (Primary Key)
- Hospital_Name
- Location
- Contact_Number

### 2.2 Department
- Department_ID (Primary Key)
- Department_Name
- Hospital_ID (Foreign Key)

### 2.3 Patient
- Patient_ID (Primary Key)
- Patient_Name
- Gender
- Date_of_Birth
- Contact_Number
- Address
- Hospital_ID (Foreign Key)

### 2.4 Doctor
- Doctor_ID (Primary Key)
- Doctor_Name
- Specialization
- Contact_Number
- Department_ID (Foreign Key)

### 2.5 Appointment
- Appointment_ID (Primary Key)
- Patient_ID (Foreign Key)
- Doctor_ID (Foreign Key)
- Hospital_ID (Foreign Key)
- Appointment_Date
- Appointment_Status

### 2.6 Medical_Record
- Record_ID (Primary Key)
- Patient_ID (Foreign Key)
- Doctor_ID (Foreign Key)
- Diagnosis
- Treatment
- Record_Date

### 2.7 Billing
- Bill_ID (Primary Key)
- Patient_ID (Foreign Key)
- Appointment_ID (Foreign Key)
- Total_Amount
- Payment_Status
- Bill_Date

### 2.8 User_Account
- User_ID (Primary Key)
- Username
- Password_Hash
- Role
- Hospital_ID (Foreign Key)

## 3. Entity Relationships

1. One hospital can have many departments.
2. One hospital can register many patients.
3. One department can have many doctors.
4. One patient can book many appointments.
5. One doctor can attend many appointments.
6. One patient can have many medical records.
7. One doctor can create many medical records.
8. One patient can have many bills.
9. One appointment can have an associated bill.
10. One hospital can have many user accounts.

## 4. ER Diagram

```mermaid
erDiagram
    HOSPITAL ||--o{ DEPARTMENT : contains
    HOSPITAL ||--o{ PATIENT : registers
    HOSPITAL ||--o{ USER_ACCOUNT : employs
    DEPARTMENT ||--o{ DOCTOR : has
    PATIENT ||--o{ APPOINTMENT : books
    DOCTOR ||--o{ APPOINTMENT : attends
    HOSPITAL ||--o{ APPOINTMENT : schedules
    PATIENT ||--o{ MEDICAL_RECORD : owns
    DOCTOR ||--o{ MEDICAL_RECORD : creates
    PATIENT ||--o{ BILLING : receives
    APPOINTMENT ||--o| BILLING : generates

    HOSPITAL {
        int Hospital_ID PK
        string Hospital_Name
        string Location
        string Contact_Number
    }

    DEPARTMENT {
        int Department_ID PK
        string Department_Name
        int Hospital_ID FK
    }

    PATIENT {
        int Patient_ID PK
        string Patient_Name
        string Gender
        date Date_of_Birth
        string Contact_Number
        string Address
        int Hospital_ID FK
    }

    DOCTOR {
        int Doctor_ID PK
        string Doctor_Name
        string Specialization
        string Contact_Number
        int Department_ID FK
    }

    APPOINTMENT {
        int Appointment_ID PK
        int Patient_ID FK
        int Doctor_ID FK
        int Hospital_ID FK
        date Appointment_Date
        string Appointment_Status
    }

    MEDICAL_RECORD {
        int Record_ID PK
        int Patient_ID FK
        int Doctor_ID FK
        string Diagnosis
        string Treatment
        date Record_Date
    }

    BILLING {
        int Bill_ID PK
        int Patient_ID FK
        int Appointment_ID FK
        decimal Total_Amount
        string Payment_Status
        date Bill_Date
    }

    USER_ACCOUNT {
        int User_ID PK
        string Username
        string Password_Hash
        string Role
        int Hospital_ID FK
    }
```

## 5. Conclusion

The ER diagram provides the foundation for the relational database design.

It defines the relationships between hospital branches, departments, patients, doctors, appointments, medical records, billing, and user accounts.

These entities will be used in the implementation of the distributed database system.
```

## 3. Commit message

Use:

`Add hospital management ER diagram`

Leave the extended description empty and tap **Commit changes**.

## 4. Next step

After this, we'll design **Database Fragmentation**, where we'll distribute hospital records between the Main, North and South branches.

Send me "Done" after committing this file.

<SuggestAutomation label="Continue ADBMS database design tomorrow" emoji="📚"/>
