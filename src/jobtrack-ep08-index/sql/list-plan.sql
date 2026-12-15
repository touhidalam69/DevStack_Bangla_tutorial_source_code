-- the same query with its actual plan: one row per step, with Rows
SET NOCOUNT ON;
SET STATISTICS PROFILE ON;
DECLARE @p int = 0, @p1 int = 5;
SELECT [j].[Id], [j].[AppliedOn], [j].[Company], [j].[Role], [j].[Status]
FROM [Jobs] AS [j]
ORDER BY [j].[AppliedOn] DESC, [j].[Id] DESC
OFFSET @p ROWS FETCH NEXT @p1 ROWS ONLY;
