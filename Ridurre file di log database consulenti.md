USE LittleJohn;
GO

-- Truncate the log by changing the database recovery model to SIMPLE.
ALTER DATABASE LittleJohn
SET RECOVERY SIMPLE;
GO

-- Shrink the truncated log file to 1 MB.
DBCC SHRINKFILE (LittleJohn_Log, 1);
GO

-- Reset the database recovery model.
ALTER DATABASE LittleJohn
SET RECOVERY FULL;
GO