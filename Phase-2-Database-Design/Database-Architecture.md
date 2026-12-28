# Phase 2: Distributed Database Design and Architecture

## 1. Introduction

The Distributed Hospital Management System uses a distributed database architecture to manage hospital information across multiple hospital branches.

The database is divided across different locations to improve data availability, accessibility, management, and sharing.

## 2. Proposed System Architecture

The proposed system consists of three hospital database locations:

1. Main Hospital Database
2. North Branch Hospital Database
3. South Branch Hospital Database

Each location maintains its local database while participating in the overall distributed database system.

A central coordination component manages communication, shared information, and distributed operations between the hospital branches.

## 3. Database Locations

### 3.1 Main Hospital Database

The main hospital database manages:

- Main hospital patients
- Doctors
- Appointments
- Medical records
- Billing information
- Hospital administration

It also coordinates shared database operations.

### 3.2 North Branch Hospital Database

The North Branch database manages:

- North Branch patients
- North Branch appointments
- Medical records
- Billing information
- Local hospital operations

### 3.3 South Branch Hospital Database

The South Branch database manages:

- South Branch patients
- South Branch appointments
- Medical records
- Billing information
- Local hospital operations

## 4. Distributed Database Architecture Diagram

The proposed architecture is illustrated below:

```mermaid
flowchart TD
    U[Authorized Users]
    C[Central Coordination Component]

    U --> C

    C <--> M[Main Hospital Database]
    C <--> N[North Branch Database]
    C <--> S[South Branch Database]

    M <--> N
    N <--> S
    S <--> M
```

## 5. Database Design Components

The system will contain the following main database tables:

1. Hospital
2. Department
3. Patient
4. Doctor
5. Appointment
6. Medical_Record
7. Billing
8. User_Account

Each table will contain appropriate primary keys and foreign keys to maintain relationships between records.

## 6. Distributed Database Fragmentation

Fragmentation divides database information into smaller parts and distributes those parts across different hospital locations.

The proposed system will use horizontal fragmentation for branch-specific records.

For example:

- Main Hospital stores its relevant patient records.
- North Branch stores its relevant patient records.
- South Branch stores its relevant patient records.

Each fragment will maintain the original table structure while containing records belonging to its assigned hospital branch.

## 7. Database Replication

Replication means maintaining copies of selected database information at multiple locations.

The system will use replication for selected shared information, such as:

- Hospital information
- Department information
- Shared doctor directory

Replication will help authorized hospital branches access common information.

## 8. Distributed Query Processing

The system will support queries that retrieve information from different hospital databases.

For example, an authorized administrator may retrieve patient information from all three hospital branches through a distributed query.

## 9. Distributed Transaction Management

Transactions involving multiple database locations will be coordinated to maintain data consistency.

The system will use the Two-Phase Commit concept for coordinating distributed transactions.

## 10. Database Synchronization

Synchronization will help maintain consistent information between database locations.

Changes to replicated information will be coordinated between participating databases.

## 11. Database Security

The system will provide role-based access for authorized users.

Different access permissions will be assigned to administrators, doctors, receptionists, and other authorized staff.

## 12. Conclusion

The proposed distributed database architecture provides a structured approach to managing hospital information across multiple locations.

It establishes the foundation for implementing fragmentation, replication, distributed queries, transaction management, synchronization, security, and recovery.
```

## 3. Commit changes

Use this commit message:

`Add distributed database architecture`

Leave the extended description empty and commit directly to the main branch.

---

## 4. What's coming next?

After this document, we'll prepare:

1. **ER Diagram** — all entities and their relationships.
2. **Fragmentation Design** — how data is divided between branches.
3. **Replication Design** — which data is shared between branches.

These will form the core of our distributed database design.

When you've committed this file, send me **Done**.

I'll also be able to remind you tomorrow to continue with the database design.

<SuggestAutomation label="Remind me to continue ADBMS project tomorrow" emoji="📚"/>
