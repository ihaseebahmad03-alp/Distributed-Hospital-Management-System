-- Distributed Hospital Management System
-- Two-Phase Commit (2PC) Demonstration
-- Oracle SQL

-- PHASE 1: PREPARE PHASE
-- Each participating database prepares its transaction.
-- In Oracle, distributed transactions use database links.

-- Example structure (requires configured database links):

-- UPDATE Patient@NORTH_DB
-- SET Address = 'Updated Address'
-- WHERE Patient_ID = 5003;

-- UPDATE Patient@SOUTH_DB
-- SET Address = 'Updated Address'
-- WHERE Patient_ID = 5004;

-- PHASE 2: COMMIT PHASE
-- The coordinator commits the transaction
-- only after all participating databases prepare successfully.

-- COMMIT;

-- If a participant cannot prepare successfully,
-- the coordinator can request rollback.

-- ROLLBACK;

-- LOCAL TRANSACTION DEMONSTRATION

SAVEPOINT Before_Update;

UPDATE Patient
SET Address = 'Temporary Test Address'
WHERE Patient_ID = 5001;

-- Verify the temporary update
SELECT *
FROM Patient
WHERE Patient_ID = 5001;

-- Undo the temporary update
ROLLBACK TO Before_Update;

-- Verify the original address
SELECT *
FROM Patient
WHERE Patient_ID = 5001;

COMMIT;

-- NOTE:
-- This script demonstrates a local savepoint and
-- documents the distributed 2PC workflow.
-- Actual distributed 2PC requires configured Oracle
-- databases, database links, and transaction coordination.
