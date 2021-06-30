Per il cambio di stato del check analisi va impostato lo stato fascicolo a:
 - null: in caso di esito positivo
 - 12: in caso di esito negativo.

Verificare che ci sia un record per il check analisi tramite la query:

`SELECT * FROM CompanyFilesCheckAnalisi WHERE Id = 'XXX'`

Nel caso non vi siano record, va attivato il check analisi seguendo la wiki https://gitlab.com/codiceplastico/NsaGroup/backlog-nsa/-/wikis/gesfin1/Configurazione-check-analisi

Altrimenti si eseguono le istruzioni di seguito.

**Da Negativo a Positivo:**
```
DECLARE @IdFascicolo AS UNIQUEIDENTIFIER = 'XXX' 
DECLARE @IdUser AS INT


BEGIN TRANSACTION

SELECT @IdUser = LastUpdateUserId  FROM CompanyFilesCheckAnalisi WHERE Id = @IdFascicolo

DELETE FROM CompanyFileStateHistory WHERE CompanyFileId = @IdFascicolo AND StateId = 12 

UPDATE 
  dbo.CompanyFilesCheckAnalisi
SET
  	CheckDate = GETDATE(),
  	Result = 1 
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
      , null AS IdStato 
      , @IdUser AS IdUser
    FOR JSON PATH, INCLUDE_NULL_VALUES, WITHOUT_ARRAY_WRAPPER
  )
  )

--ROLLBACK TRANSACTION
--COMMIT TRANSACTION

```

**Da Positivo a Negativo:**
```
DECLARE @IdFascicolo AS UNIQUEIDENTIFIER = 'XXX' 
DECLARE @IdUser AS INT


BEGIN TRANSACTION

SELECT @IdUser = LastUpdateUserId  FROM CompanyFilesCheckAnalisi WHERE Id = @IdFascicolo

DELETE FROM CompanyFileStateHistory WHERE CompanyFileId = @IdFascicolo AND StateId is null

UPDATE 
  dbo.CompanyFilesCheckAnalisi
SET
  	CheckDate = GETDATE(),
  	Result = 0 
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
      , 12 AS IdStato
      , @IdUser AS IdUser
    FOR JSON PATH, INCLUDE_NULL_VALUES, WITHOUT_ARRAY_WRAPPER
  )
  )

--ROLLBACK TRANSACTION
--COMMIT TRANSACTION

```