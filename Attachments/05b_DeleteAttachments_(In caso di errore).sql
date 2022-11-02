DECLARE @IdStreams TABLE (IdStream UniqueIdentifier NOT NULL)
DECLARE @IdAttachments TABLE (IdAttachment UniqueIdentifier NOT NULL)

BEGIN TRY
	PRINT 'First Statement in the TRY block'
	BEGIN transaction

	INSERT INTO @IdStreams
	VALUES (
	--inserire una ventina di id presi dal csv che è stato copiato sul pc del consulente, con il seguente formato
	-- ('XXX'), ('YYY'), ('ZZZ')	
		)

	INSERT INTO @IdAttachments (IdAttachment)
	SELECT Id
	FROM CompanyFileAttachments
	WHERE StreamId IN (SELECT IdStream FROM @IdStreams)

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
