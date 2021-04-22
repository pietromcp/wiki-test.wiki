Per il cambio di stato del check analisi va impostato lo stato fascicolo a:
 - 1: in caso di esito positivo
 - 12: in caso di esito negativo.

Verificare che ci sia un record per il check analisi tramite la query:

`SELECT * FROM CompanyFilesCheckAnalisi WHERE Id = 'XXX'`

Nel caso non vi siano record, va attivato il check analisi seguendo la wiki https://gitlab.com/codiceplastico/NsaGroup/backlog-nsa/-/wikis/gesfin1/Configurazione-check-analisi

Altrimenti si eseguono le istruzioni di seguito:

```
DECLARE @IdFascicolo AS UNIQUEIDENTIFIER = 'XXX' 
DECLARE @IdUser AS INT


BEGIN TRANSACTION

SELECT @IdUser = LastUpdateUserId  FROM CompanyFilesCheckAnalisi WHERE Id = @IdFascicolo

DELETE FROM CompanyFileStateHistory WHERE CompanyFileId = @IdFascicolo AND StateId = 12 -- 1 IN CASO DI PASSAGGIO A CHECK ANALISI NEGATIVO

UPDATE 
  dbo.CompanyFilesCheckAnalisi
SET
  	CheckDate = GETDATE(),
  	Result = 1 -- 0 IN CASO DI PASSAGGIO A CHECK ANALISI NEGATIVO
WHERE 
  Id = @IdFascicolo 

INSERT INTO dbo.WorkflowMessages (
  MessageType
  , [Status]
  , [CreationDate]
  , [Parameters]
) VALUES (
  'CambioStatoFascicoloMessage'
  , 1 
  , GETDATE()
  , (
    SELECT
       @IdFascicolo AS IdFascicolo
      , null AS IdStato -- 12 IN CASO DI CHECK ANALISI NEGATIVO
      , @IdUser AS IdUser
    FOR JSON PATH, INCLUDE_NULL_VALUES, WITHOUT_ARRAY_WRAPPER
  )
  )

--ROLLBACK TRANSACTION
--COMMIT TRANSACTION

```