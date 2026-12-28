Test Cases – Distributed Hospital Management System

1. Introduction

Testing is performed to verify that the Distributed Hospital Management System works correctly across the Main Hospital, North Branch, and South Branch.

2. Functional Test Cases

Test ID| Test Scenario| Expected Result
TC-01| Add a new patient| Patient record is saved successfully
TC-02| Register a doctor| Doctor information is stored
TC-03| Book an appointment| Appointment is created successfully
TC-04| View patient records| Correct patient information is displayed
TC-05| Generate a bill| Billing information is saved
TC-06| Search patient by ID| Correct patient record is found
TC-07| Access data from another branch| Authorized distributed data is retrieved
TC-08| Login with invalid credentials| Access is denied
TC-09| Update shared doctor information| Updated information is synchronized
TC-10| Restore a branch database backup| Database is restored and verified

3. Distributed Database Testing

The following areas will be tested:

- Data fragmentation between hospital branches.
- Replication of shared information.
- Distributed query execution.
- Transaction consistency.
- Network communication between branches.
- Failure handling and database recovery.

4. Testing Status

The above test cases are planned for implementation. Their actual results will be recorded after the system is developed and tested.

5. Conclusion

These test cases provide a structured way to evaluate the functionality, security, reliability, and distributed database operations of the hospital management system.
