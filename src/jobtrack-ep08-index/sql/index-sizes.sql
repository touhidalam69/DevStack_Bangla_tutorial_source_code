-- Episode 8: how much disk each index of Jobs takes
SET NOCOUNT ON;
SELECT i.name AS [index], SUM(s.used_page_count) * 8 / 1024 AS mb
FROM sys.dm_db_partition_stats AS s
JOIN sys.indexes AS i
  ON i.object_id = s.object_id AND i.index_id = s.index_id
WHERE s.object_id = OBJECT_ID('Jobs')
GROUP BY i.name
ORDER BY mb DESC;
