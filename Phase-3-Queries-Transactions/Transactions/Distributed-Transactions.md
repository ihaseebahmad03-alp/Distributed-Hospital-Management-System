# Phase 3: Distributed Transaction Management

## 1. Introduction

A distributed transaction is a transaction that involves operations on multiple database locations.

In the Distributed Hospital Management System, transactions may involve the Main Hospital, North Branch, and South Branch databases.

The system aims to maintain data consistency and transaction reliability across participating databases.

## 2. Objectives

- Maintain data consistency.
- Coordinate transactions between databases.
- Prevent incomplete database updates.
- Handle transaction failures.
- Demonstrate distributed transaction processing.

## 3. ACID Properties

Distributed transactions should follow the ACID properties.

### 3.1 Atomicity

A transaction must either complete all its operations or have none of them applied.

### 3.2 Consistency

A transaction must maintain database integrity and valid relationships.

### 3.3 Isolation

Concurrent transactions should not interfere with each other's intermediate operations.

### 3.4 Durability

Once a transaction is committed, its changes should remain stored even after a system failure.

## 4. Two-Phase Commit Protocol (2PC)

The Two-Phase Commit protocol coordinates transactions across multiple database locations.

It consists of two phases.

### Phase 1: Prepare Phase

1. The coordinator sends a prepare request to participating databases.
2. Each database checks whether it can commit the transaction.
3. Each participant responds with YES or NO.
4. Participants record the transaction state.

### Phase 2: Commit or Abort Phase

1. If all participants respond YES, the coordinator sends COMMIT.
2. If any participant responds NO, the coordinator sends ABORT.
3. Each participant completes the corresponding operation.
4. The final transaction status is recorded.

## 5. Example Scenario

Suppose a patient is transferred from the Main Hospital to the North Branch.

The transaction involves:

- Updating the patient's branch assignment.
- Registering the patient at the North Branch.
- Updating relevant hospital records.

These operations should be coordinated to avoid incomplete updates.

## 6. SQL Transaction Example

```sql
BEGIN TRANSACTION;

UPDATE Patient
SET Hospital_ID = 2
WHERE Patient_ID = 101;

INSERT INTO Appointment
(Appointment_ID, Patient_ID, Doctor_ID,
 Hospital_ID, Appointment_Date, Appointment_Status)
VALUES
(501, 101, 201, 2, '2026-12-29', 'Scheduled');

COMMIT;
```

If an operation fails, the transaction should be rolled back:

```sql
ROLLBACK;
```

Note: This example demonstrates a local SQL transaction. Actual distributed atomic commitment requires coordination between separate database participants.

## 7. Two-Phase Commit Diagram

```mermaid id="twophase01"
sequenceDiagram
    participant C as Coordinator
    participant M as Main Database
    participant N as North Database
    participant S as South Database

    C->>M: PREPARE
    C->>N: PREPARE
    C->>S: PREPARE

    M-->>C: YES
    N-->>C: YES
    S-->>C: YES

    C->>M: COMMIT
    C->>N: COMMIT
    C->>S: COMMIT

    M-->>C: Committed
    N-->>C: Committed
    S-->>C: Committed
```

## 8. Transaction Failure Handling

Possible transaction failures include:

- Network disconnection.
- Database server failure.
- Transaction timeout.
- Constraint violations.
- Communication failure between databases.

The coordinator and participating databases must use transaction logs and recovery procedures to handle failures.

## 9. Advantages

- Improved transaction reliability.
- Consistent updates across participating databases.
- Controlled transaction processing.
- Reduced risk of incomplete operations.
- Support for distributed database management.

## 10. Conclusion

Distributed transaction management is an important component of the Distributed Hospital Management System.

The Two-Phase Commit protocol provides a structured approach to coordinating transactions across multiple database locations.
