-- the jobs page filtered by status, as EF Core sends it
SET STATISTICS IO, TIME ON;
DECLARE @status nvarchar(20) = N'Offer', @p int = 0, @p1 int = 5;
SELECT COUNT(*)
FROM [Jobs] AS [j]
WHERE [j].[Status] = @status;
SELECT [j].[Id], [j].[AppliedOn], [j].[Company], [j].[Role], [j].[Status]
FROM [Jobs] AS [j]
WHERE [j].[Status] = @status
ORDER BY [j].[AppliedOn] DESC, [j].[Id] DESC
OFFSET @p ROWS FETCH NEXT @p1 ROWS ONLY;
