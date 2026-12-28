-- Distributed Hospital Management System
-- Data Replication Demonstration
-- Oracle SQL

-- 1. Create a replicated hospital directory
CREATE TABLE Hospital_Replica AS
SELECT * FROM Hospital;

-- 2. Create a replicated department directory
CREATE TABLE Department_Replica AS
SELECT * FROM Department;

-- 3. Create a replicated doctor directory
CREATE TABLE Doctor_Replica AS
SELECT * FROM Doctor;

-- 4. Verify replicated hospital records
SELECT * FROM Hospital_Replica;

-- 5. Verify replicated department records
SELECT * FROM Department_Replica;

-- 6. Verify replicated doctor records
SELECT * FROM Doctor_Replica;

-- 7. Check original and replica record counts
SELECT
(SELECT COUNT() FROM Hospital) AS Original_Hospitals,
(SELECT COUNT() FROM Hospital_Replica) AS Replica_Hospitals
FROM DUAL;

SELECT
(SELECT COUNT() FROM Doctor) AS Original_Doctors,
(SELECT COUNT() FROM Doctor_Replica) AS Replica_Doctors
FROM DUAL;

-- 8. Example: Insert a new hospital into the
-- original table and then update the replica.

-- INSERT INTO Hospital
-- VALUES (4, 'East Branch Hospital', 'Faisalabad East');

-- INSERT INTO Hospital_Replica
-- VALUES (4, 'East Branch Hospital', 'Faisalabad East');

COMMIT;
