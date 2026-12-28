Performance Evaluation – Distributed Hospital Management System

1. Introduction

Performance evaluation measures how efficiently the Distributed Hospital Management System performs database operations across the Main Hospital, North Branch, and South Branch.

2. Performance Evaluation Factors

2.1 Query Response Time

Measures the time required to retrieve patient, doctor, appointment, and billing information.

2.2 Transaction Processing

Evaluates how efficiently the system processes transactions such as patient registration and appointment booking.

2.3 Network Communication

Measures the effect of communication between different hospital branches on database operations.

2.4 Data Availability

Evaluates whether hospital databases remain accessible during normal operations and after failures.

2.5 Data Synchronization

Checks how efficiently replicated information is updated across the hospital branches.

3. Evaluation Scenarios

1. Retrieve patient records from the local hospital database.
2. Retrieve patient records from another hospital branch.
3. Execute a distributed query across all three branches.
4. Register multiple patients.
5. Update shared doctor information.
6. Test database access after a branch connection failure.

4. Performance Measurement

The following measurements will be recorded during actual system testing:

Metric| Measurement
Query Response Time| Time taken to execute a query
Transaction Time| Time taken to complete a transaction
Synchronization Time| Time required to update replicated data
Availability| Whether the database is accessible
Recovery Time| Time required to restore database operations

5. Evaluation Results

Actual performance values will be added after implementation and testing. No performance measurements are claimed at this documentation stage.

6. Conclusion

Performance evaluation helps identify delays, communication problems, and synchronization issues. It will help assess the efficiency and reliability of the Distributed Hospital Management System after implementation.
