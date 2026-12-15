-- Episode 8: a million test applications, to see a real-sized table
-- (GENERATE_SERIES needs SQL Server 2022 or newer)
SET NOCOUNT ON;
INSERT INTO Jobs (Company, Role, Status, AppliedOn)
SELECT CONCAT('Company ', value),
       CHOOSE(value % 8 + 1, 'Junior .NET Developer', 'Angular Developer',
              'Backend Developer', 'Full Stack Developer', 'QA Engineer',
              'Software Engineer', 'DevOps Engineer', 'Data Engineer'),
       CASE WHEN value % 20 < 10 THEN 'Applied'
            WHEN value % 20 < 16 THEN 'Rejected'
            WHEN value % 20 < 19 THEN 'Interview'
            ELSE 'Offer' END,
       DATEADD(day, -(value * 37 % 1461), '2026-12-15')
FROM GENERATE_SERIES(1, 1000000);

SELECT COUNT(*) AS jobs FROM Jobs;
