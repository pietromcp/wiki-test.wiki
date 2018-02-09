DECLARE @Value INT
SET @Value = 0

DECLARE @IdStreams TABLE (IdStream UniqueIdentifier NOT NULL)
DECLARE @IdAttachments TABLE (IdAttachment UniqueIdentifier NOT NULL)

BEGIN TRY
	PRINT 'First Statement in the TRY block'
	
	BEGIN transaction

	INSERT INTO @IdStreams (IdStream)
	SELECT IdStream FROM Staging.IdStreams
	WHERE Number > @Value * 500 AND Number <= (@Value +1) * 500

	INSERT INTO @IdAttachments (IdAttachment)
	SELECT Id
	FROM CompanyFileAttachments
	WHERE StreamId IN (SELECT IdStream FROM @IdStreams)

	INSERT INTO CompanyFileAttachmentStreamArchive (Id, [FileStream])
	SELECT * FROM CompanyFileAttachmentStream
	WHERE Id IN (SELECT IdStream FROM @IdStreams)

	INSERT INTO CompanyFileAttachmentsArchive (Id, CompanyFileId, FileName, Description, StreamId, FileType, IssueDate, UserId, CreationDate, LastUpdateDate)
	SELECT * FROM CompanyFileAttachments
	WHERE Id IN (SELECT IdAttachment FROM @IdAttachments)

	DELETE FROM CompanyFileAttachments
	WHERE Id in (SELECT IdAttachment FROM @IdAttachments)

	DELETE FROM CompanyFileAttachmentStream
	WHERE Id in (SELECT IdStream FROM @IdStreams)

	COMMIT transaction
	PRINT 'Last Statement in the TRY block'
END TRY
BEGIN CATCH
	PRINT 'Error, rolling back'
	ROLLBACK transaction
	
	DECLARE @ErrMsg nvarchar(4000), @ErrSeverity int
	SELECT @ErrMsg = ERROR_MESSAGE(), @ErrSeverity = ERROR_SEVERITY()

	RAISERROR(@ErrMsg, @ErrSeverity, 1)
END CATCH
