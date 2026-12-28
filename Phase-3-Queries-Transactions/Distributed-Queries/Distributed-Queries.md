# Phase 3: Distributed Queries

## 1. Introduction

Distributed queries are database queries that retrieve or manipulate information stored at multiple database locations.

In the Distributed Hospital Management System, distributed queries will allow authorized users to access information from the Main Hospital, North Branch, and South Branch databases.

## 2. Objectives

- Retrieve information from multiple hospital branches.
- Combine records from distributed databases.
- Support centralized reporting.
- Improve information sharing.
- Demonstrate distributed SQL operations.

## 3. Distributed Database Locations

The project uses three database locations:

1. Main Hospital Database
2. North Branch Database
3. South Branch Database

Each database maintains branch-specific information and participates in distributed operations.

## 4. Types of Distributed Queries

### 4.1 Local Query

A local query retrieves information from one database location.

Example:

```sql
SELECT *
FROM Patient
WHERE Hospital_ID = 1;
```

### 4.2 Remote Query

A remote query retrieves information from another database location through an established database connection.

### 4.3 Global Query

A global query retrieves information from multiple database locations and combines the results.

Example:

```sql
SELECT Patient_ID, Patient_Name, Hospital_ID
FROM Main_Patient

UNION ALL

SELECT Patient_ID, Patient_Name, Hospital_ID
FROM North_Patient

UNION ALL

SELECT Patient_ID, Patient_Name, Hospital_ID
FROM South_Patient;
```

The above example assumes that the three branch tables are accessible within the same query environment. Actual remote access will be configured during implementation.

## 5. Distributed Query Examples

### 5.1 Retrieve Patients from All Branches

```sql
SELECT * FROM Main_Patient
UNION ALL
SELECT * FROM North_Patient
UNION ALL
SELECT * FROM South_Patient;
```

### 5.2 Count Patients at Each Branch

```sql
SELECT 'Main Hospital' AS Branch, COUNT(*) AS Total_Patients
FROM Main_Patient

UNION ALL

SELECT 'North Branch', COUNT(*)
FROM North_Patient

UNION ALL

SELECT 'South Branch', COUNT(*)
FROM South_Patient;
```

### 5.3 Retrieve Appointment Information

```sql
SELECT
    Appointment_ID,
    Patient_ID,
    Doctor_ID,
    Appointment_Date,
    Appointment_Status
FROM Appointment
WHERE Appointment_Status = 'Scheduled';
```

### 5.4 Retrieve Pending Bills

```sql
SELECT *
FROM Billing
WHERE Payment_Status = 'Pending';
```

## 6. Distributed Query Processing

The proposed query processing procedure includes:

1. Receive the user query.
2. Identify the required database location.
3. Connect to the relevant database.
4. Execute the query.
5. Collect the returned records.
6. Combine results when necessary.
7. Display the final result.

## 7. Distributed Query Diagram

```mermaid
flowchart TD
    A[Authorized User]
    B[Query Coordinator]
    C[Main Hospital Database]
    D[North Branch Database]
    E[South Branch Database]
    F[Combined Query Results]

    A --> B
    B --> C
    B --> D
    B --> E
    C --> F
    D --> F
    E --> F
    F --> A
```

## 8. Challenges

- Network communication delays.
- Database connection failures.
- Query execution costs.
- Data consistency.
- Combining results from different locations.

## 9. Conclusion

Distributed queries provide a way to retrieve and combine hospital information from multiple database locations.

They support centralized reporting and information sharing across the Distributed Hospital Management System. 
