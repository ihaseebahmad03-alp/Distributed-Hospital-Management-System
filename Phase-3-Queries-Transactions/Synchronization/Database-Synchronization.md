# Phase 3: Database Synchronization

## 1. Introduction

Database synchronization is the process of maintaining consistent information across multiple database locations.

In the Distributed Hospital Management System, synchronization will coordinate updates between the Main Hospital, North Branch, and South Branch databases.

## 2. Objectives

- Maintain consistent shared information.
- Propagate database updates.
- Reduce data conflicts.
- Coordinate replicated information.
- Support reliable distributed operations.

## 3. Synchronization Requirements

The system requires synchronization for:

1. Hospital information.
2. Department information.
3. Shared doctor directory.
4. Hospital branch information.

Branch-specific patient records and medical records will primarily be maintained at their respective locations.

## 4. Synchronization Methods

### 4.1 Synchronous Synchronization

In synchronous synchronization, updates are coordinated with participating database locations before the operation is considered complete.

### 4.2 Asynchronous Synchronization

In asynchronous synchronization, updates are committed at the primary location and propagated to other locations afterward.

### 4.3 Scheduled Synchronization

In scheduled synchronization, database updates are transferred at predefined intervals.

## 5. Proposed Synchronization Strategy

The project will use a primary source for shared hospital information.

When shared information is updated:

1. The authorized user makes a change.
2. The primary database validates the change.
3. The transaction is committed.
4. The update is propagated to participating branch databases.
5. Branch databases update their replicated information.
6. Synchronization status is recorded.

## 6. Synchronization Example

Suppose the Main Hospital updates the contact information of a shared department.

The updated department information must be propagated to the North and South Branch databases.

This ensures that all branches access the latest shared information.

## 7. Synchronization Diagram

```mermaid id="sync01"
flowchart TD
    A[Update Shared Information]
    B[Primary Database]
    C[Validate and Commit]
    D[Main Hospital Database]
    E[North Branch Database]
    F[South Branch Database]
    G[Record Synchronization Status]

    A --> B
    B --> C
    C --> D
    C --> E
    C --> F
    D --> G
    E --> G
    F --> G
```

## 8. Synchronization Challenges

- Network communication failures.
- Conflicting database updates.
- Delayed data propagation.
- Duplicate records.
- Replication failures.
- Maintaining transaction consistency.

## 9. Conflict Management

The system will use the following approaches:

- Assign a primary source for shared information.
- Validate updates before synchronization.
- Use unique identifiers for database records.
- Record update timestamps.
- Monitor synchronization status.
- Resolve conflicting updates through controlled procedures.

## 10. Advantages

- Improved data consistency.
- Better information sharing.
- Reduced data conflicts.
- Reliable access to shared records.
- Improved distributed database management.

## 11. Conclusion

Database synchronization is essential for maintaining consistent shared hospital information across distributed database locations.

The proposed synchronization strategy will coordinate updates and improve the reliability of the Distributed Hospital Management System.
```

## 3. Commit message

Write:

`Add database synchronization documentation`

Leave the extended description empty and tap **Commit changes**.

---

## 4. Progress

<box border radius="lg" padding={3} gap={2}>
  **Phase 3**
  <title size="2xl" color="success">3 documents</title>
  - <icon name="check-circle-filled" color="success" size="xs"/> Distributed Queries
  - <icon name="check-circle-filled" color="success" size="xs"/> Distributed Transactions
  - <icon name="clock" color="secondary" size="xs"/> Database Synchronization — upload now
</box>

After this, we'll move to **Phase 4: Database Security, Failure Handling and Recovery**.

Send me "Done" once uploaded.
