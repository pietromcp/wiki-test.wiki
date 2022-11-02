```
CREATE PROCEDURE [dbo].[AggiornaConsulenteFascicolo]
@CompanyFileId uniqueidentifier,
@NewConsultantId int
AS

BEGIN

begin transaction changeConsultant
	BEGIN TRY
	    print 'Inizio procedura'
		
		declare @OldConsultantId int
		select @OldConsultantId = ConsultantId from CompanyFiles where Id = @CompanyFileId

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

		--modifica idempotente per scatenare change tracking
		update CompanyFileAttachments
		set IssueDate = IssueDate
		where CompanyFileId = @CompanyFileId

		--SELECT * FROm Sync.CompanyFiles_tracking WHERE Id =  @CompanyFileId 
		--SELECT * FROM Sync.Documents_tracking WHERE CompanyFileId = @CompanyFileId
		
		insert INTO StoredProcedureLog ([Description]) VALUES ('[AggiornaConsulenteFascicolo] CompanyFile='+convert(nvarchar(50), @CompanyFileId) + '; VecchioConsulente='+ cast(@OldConsultantId as VARCHAR) + '; NuovoConsulente='+ cast(@NewConsultantId as VARCHAR))
	    
	    print 'Procedura terminata correttamente'
		commit transaction changeConsultant
		
	END TRY
	BEGIN CATCH
		declare @ErrorMessage varchar(max)
		SELECT @ErrorMessage = ERROR_MESSAGE()  
		print 'Procedura andata in errore'
		print @ErrorMessage
		rollback transaction changeConsultant
	END CATCH;  
	
END
```


Esempio di codice per chiamarla (alternativo a chiamarla da UI)

```
USE [RobinHood]
GO

DECLARE	@return_value int

EXEC	@return_value = [dbo].[AggiornaConsulenteFascicolo]
		@CompanyFileId = 'C1728F50-1051-4DEA-A469-A8240095AFC4',
		@NewConsultantId = 100

SELECT	'Return Value' = @return_value

GO
```
