# Phase 2: Database Fragmentation Design

## 1. Introduction

Database fragmentation is the process of dividing a database table into smaller parts called fragments and storing them at different database locations.

In the Distributed Hospital Management System, fragmentation will distribute hospital records across three hospital branches:

1. Main Hospital
2. North Branch Hospital
3. South Branch Hospital

## 2. Objectives of Fragmentation

- Improve local data access.
- Reduce unnecessary data transfer.
- Distribute database workload.
- Organize hospital records by branch.
- Support distributed database operations.

## 3. Types of Fragmentation

### 3.1 Horizontal Fragmentation

Horizontal fragmentation divides a table into multiple subsets of rows based on a specific condition.

For example, patient records can be divided according to Hospital_ID.

### 3.2 Vertical Fragmentation

Vertical fragmentation divides a table into subsets of columns while preserving the primary key for reconstruction.

For example, patient personal information and patient contact information can be stored in separate fragments.

### 3.3 Hybrid Fragmentation

Hybrid fragmentation combines horizontal and vertical fragmentation.

## 4. Proposed Fragmentation Strategy

The system will primarily use horizontal fragmentation for branch-specific records.

Assume the following hospital IDs:

- 1 = Main Hospital
- 2 = North Branch
- 3 = South Branch

### 4.1 Patient Table

Main Hospital Fragment:
Patients where Hospital_ID = 1.

North Branch Fragment:
Patients where Hospital_ID = 2.

South Branch Fragment:
Patients where Hospital_ID = 3.

### 4.2 Appointment Table

Appointments will be divided according to Hospital_ID.

### 4.3 Medical Record Table

Medical records will be distributed according to the hospital branch associated with the patient.

### 4.4 Billing Table

Billing records will be divided according to the hospital branch responsible for the patient's appointment.

## 5. Fragmentation Conditions

The following SQL conditions demonstrate horizontal fragmentation:

```sql
-- Main Hospital
SELECT * FROM Patient
WHERE Hospital_ID = 1;

-- North Branch
SELECT * FROM Patient
WHERE Hospital_ID = 2;

-- South Branch
SELECT * FROM Patient
WHERE Hospital_ID = 3;
```

## 6. Fragmentation Diagram

```mermaid
flowchart TD
    A[Central Patient Table]
    A --> B[Main Hospital Fragment]
    A --> C[North Branch Fragment]
    A --> D[South Branch Fragment]

    B --> E[Hospital ID = 1]
    C --> F[Hospital ID = 2]
    D --> G[Hospital ID = 3]
```

## 7. Correctness of Fragmentation

The fragmentation strategy should satisfy the following properties:

### Completeness
All original patient records must be included in the fragments.

### Reconstruction
The original patient table can be reconstructed by combining all three fragments using UNION ALL.

### Disjointness
Each patient record should belong to only one branch fragment based on Hospital_ID.

## 8. Advantages

- Faster local access to branch-specific records.
- Reduced unnecessary communication.
- Better workload distribution.
- Improved database organization.
- Support for distributed query processing.

## 9. Conclusion

Horizontal fragmentation will allow the Distributed Hospital Management System to distribute branch-specific hospital records across multiple database locations.

This approach provides the foundation for implementing a practical distributed database environment.
```

## 3. Commit message

Write:

`Add database fragmentation design`

Leave the extended description empty and tap **Commit changes**.

---

**Next:** We'll prepare the Database Replication Design, explaining how shared hospital information will be copied and maintained across branches.

Send me "Done" once uploaded.
