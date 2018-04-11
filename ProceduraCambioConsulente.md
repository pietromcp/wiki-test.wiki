```
BEGIN TRANSACTION

DECLARE @CompanyFileId uniqueidentifier, @NewConsultantId int
SET @CompanyFileId = 'c6b1b3b6-7a18-483e-9f5e-a87100f7f5d4'
SET @NewConsultantId = 90

UPDATE CompanyFiles SET ConsultantId = @NewConsultantId WHERE Id = @CompanyFileId
UPDATE Documents SET ConsultantId = @NewConsultantId WHERE CompanyFileId = @CompanyFileId

UPDATE Sync.CompanyFiles_tracking 
SET
[local_create_peer_timestamp] = CAST(@@DBTS AS BIGINT)+1,
[last_change_datetime] = GETDATE() 
WHERE Id = @CompanyFileId

UPDATE Sync.Documents_tracking 
SET
[local_create_peer_timestamp] = CAST(@@DBTS AS BIGINT)+1,
[last_change_datetime] = GETDATE() 
WHERE CompanyFileId = @CompanyFileId

--TODO DA COMMENTARE QUANDO SI ANDRÀ IN PRODUZIONE CON LA NUOVA SYNC
--UPDATE Sync.CompanyFileAttachments_tracking
--SET
--[local_create_peer_timestamp] = CAST(@@DBTS AS BIGINT)+1,
--[last_change_datetime] = GETDATE() 
--WHERE CompanyFileId = @CompanyFileId
--and sync_row_is_tombstone = 0

--TODO DA COMMENTARE QUANDO SI ANDRÀ IN PRODUZIONE CON LA NUOVA SYNC
--UPDATE Sync.CompanyFileAttachmentStream_tracking
--SET
--[local_create_peer_timestamp] = CAST(@@DBTS AS BIGINT)+1,
--[last_change_datetime] = GETDATE() 
--WHERE Id in (SELECT StreamId FROM CompanyFileAttachments WHERE CompanyFileId = @CompanyFileId)
--and sync_row_is_tombstone = 0

--TODO DA SCOMMENTARE QUANDO SI ANDRÀ IN PRODUZIONE CON LA NUOVA SYNC
update CompanyFileAttachments
set IssueDate = IssueDate
where CompanyFileId = @CompanyFileId

SELECT * FROm Sync.CompanyFiles_tracking WHERE Id =  @CompanyFileId 
SELECT * FROM Sync.Documents_tracking WHERE CompanyFileId = @CompanyFileId
--select * from Sync.CompanyFileAttachments_tracking where CompanyFileId = @CompanyFileId and sync_row_is_tombstone = 0
--select * from Sync.CompanyFileAttachmentStream_tracking WHERE Id in (SELECT StreamId FROM CompanyFileAttachments WHERE CompanyFileId = @CompanyFileId) and sync_row_is_tombstone = 0

ROLLBACK TRANSACTION
```