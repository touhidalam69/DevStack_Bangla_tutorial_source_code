-- the jobs page, as EF Core sends it (from the log): page 1, 5 rows
SET STATISTICS IO, TIME ON;
DECLARE @p int = 0, @p1 int = 5;
SELECT [j].[Id], [j].[AppliedOn], [j].[Company], [j].[Role], [j].[Status]
FROM [Jobs] AS [j]
ORDER BY [j].[AppliedOn] DESC, [j].[Id] DESC
OFFSET @p ROWS FETCH NEXT @p1 ROWS ONLY;
