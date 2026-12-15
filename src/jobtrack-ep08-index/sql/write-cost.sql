-- Episode 8: what indexes cost on writes.
-- Inserts 200,000 rows, prints the time, then rolls back.
SET NOCOUNT ON;
DECLARE @t datetime2 = SYSDATETIME();
BEGIN TRAN;
INSERT INTO Jobs (Company, Role, Status, AppliedOn)
SELECT CONCAT('Extra ', value), 'QA Engineer', 'Applied',
       DATEADD(day, -(value % 900), '2026-12-15')
FROM GENERATE_SERIES(1, 200000);
PRINT CONCAT('insert 200,000 rows: ',
             DATEDIFF(ms, @t, SYSDATETIME()), ' ms');
ROLLBACK;
