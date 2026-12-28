# Phase 2: Database Replication Design

## 1. Introduction

Database replication is the process of maintaining copies of database information at multiple database locations.

In the Distributed Hospital Management System, replication will be used to share important hospital information between the Main Hospital, North Branch, and South Branch.

## 2. Objectives of Replication

- Improve data availability.
- Support information sharing.
- Provide access to shared hospital information.
- Improve read performance.
- Maintain copies of important database records.
- Support database reliability.

## 3. Proposed Replication Strategy

The system will use selective replication.

Only selected tables containing shared information will be replicated between hospital branches.

The proposed replicated tables include:

1. Hospital
2. Department
3. Shared Doctor Directory

Patient records, appointments, medical records, and billing information will primarily remain at their respective branch databases.

## 4. Replication Locations

### 4.1 Main Hospital

The Main Hospital will maintain its local database and copies of selected shared information from other branches.

### 4.2 North Branch

The North Branch will maintain its local database and replicated shared information.

### 4.3 South Branch

The South Branch will maintain its local database and replicated shared information.

## 5. Types of Replication

### 5.1 Full Replication

Full replication maintains a complete copy of a selected database table at participating database locations.

### 5.2 Partial Replication

Partial replication maintains copies of selected records or tables at different locations.

### 5.3 Synchronous Replication

Changes are propagated to participating replicas as part of the same coordinated operation.

### 5.4 Asynchronous Replication

Changes are propagated to other replicas after the original transaction commits.

## 6. Proposed Replication Method

The project will demonstrate selective replication of shared hospital information.

The replicated information will include hospital and department details.

The system will use a primary source for shared information and coordinate updates to branch copies.

## 7. Replication Diagram

```mermaid id="replica01"
flowchart TD
    A[Main Hospital Database]
    B[North Branch Database]
    C[South Branch Database]

    A <--> B
    A <--> C
    B <--> C

    D[Shared Hospital Information]
    D --> A
    D --> B
    D --> C
```

## 8. Replication Challenges

- Maintaining data consistency.
- Handling network failures.
- Managing update conflicts.
- Synchronizing replicated information.
- Preventing unauthorized modifications.

## 9. Advantages of Replication

- Improved data availability.
- Better access to shared information.
- Reduced dependence on a single database location.
- Improved read performance.
- Increased database reliability.

## 10. Conclusion

Selective database replication will allow hospital branches to access shared hospital information through replicated database copies.

This strategy will support availability, information sharing, and reliability in the Distributed Hospital Management System.
```

## 3. Commit message

Use this exact message:

`Add database replication design`

Leave the extended description empty and tap **Commit changes**.

---

## 4. Project progress

<box border radius="lg" padding={3} gap={2}>
  **Development progress**
  <title size="2xl" color="success">Phase 2</title>
  <text color="secondary" size="xs">Four documentation components planned</text>
  - <icon name="check-circle-filled" color="success" size="xs"/> Database Architecture
  - <icon name="check-circle-filled" color="success" size="xs"/> ER Diagram
  - <icon name="check-circle-filled" color="success" size="xs"/> Fragmentation Design
  - <icon name="clock" color="secondary" size="xs"/> Replication Design — upload now
</box>

**After uploading:** We'll move to Phase 3, where we start implementing actual SQL queries and distributed transaction operations.

Send me "Done" when committed.
