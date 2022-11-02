Quando viene attivato un fascicolo Gesdoc, il fascicolo deve passare in carico agli operatori dell'ufficio analisi per effettuare un check di dettaglio per poter valutare se proseguire con la richiesta di finanziamento o bloccare ogni attività.   
Questa verifica è denominata attività di _check analisi_.   
Se il check analisi è in corso, tutti gli altri uffici non devono intervenire sul fascicolo, quindi sul fascicolo viene impostato lo stato `in fase di check analisi`.

Il flusso automatico di configurazione del check analisi a fronte di una nuova attivazione Gesdoc è presente in ambiente di produzione dal 11/12/2020.   
Tutti i fascicoli con data arrivo busta maggiore o uguale alla data di messa in produzione seguono automaticamente il nuovo flusso, ovvero viene creato (dall'integration di Robinhood - consumer `CompanyFileCheckAnalisiInitializer`) un nuovo check analisi (per la gestione dall'applicativo ufficio analisi) e lo stato fascicolo viene impostato a `in fase di check analisi`.      

Con la issue #5351 è stata introdotta una pagina di dettaglio relativa alle attività di check analisi nell'applicativo dell'Ufficio Analisi. Quando viene impostato l'esito del check analisi:
 - i dati in sola lettura vengono "congelati" in modo che aprendo la pagina di dettaglio in futuro, siano disponibili i dati presenti al momento della chiusura del check
 - viene generato un documento di tipo "controlli antifrode/antiriciclaggio" e allegato automaticamente al fascicolo

# Configurazione check analisi
Tutti i fascicoli con data arrivo busta antecedente al 11/12/2020 NON rientrano nel flusso automatico, quindi qualora fosse necessario effettuare il check analisi, si deve procedere con una configurazione manuale.    
Lo script da eseguire è:

```sql
--VERIFICA CHE PER IL FASCICOLO NON È EFFETTIVAMENTE CONFIGURATO IL CHECK
SELECT 
	*
FROM
	dbo.CompanyFilesCheckAnalisi
WHERE 
	Id = 'QUI ID FASCICOLO'

--SE IL FASCICOLO NON È PRESENTE, ALLORA PROCEDERE CON L'AGGIORNAMENTO, ALTRIMENTI SEGNALARE A NSA

BEGIN TRANSACTION

DECLARE @IdFascicolo UNIQUEIDENTIFIER;   
SET @IdFascicolo = 'QUI ID FASCICOLO'   

--CONFIGURAZIONE CHECK ANALISI
INSERT INTO dbo.CompanyFilesCheckAnalisi (
	[Id]
    ,[CheckDate]
    ,[LastUpdateDate]
    ,[LastUpdateUserId]
    ,[CreationDate]
    ,[Result]
    ,[StandBy]
    ,[Priority]
    ,[AssigneeId]
) VALUES (
	@IdFascicolo
	, NULL 
	, GETUTCDATE()
	, 1
	, GETUTCDATE()
	, NULL  
	, 0  
	, 0  
	, NULL
)

--AGGIORNAMENTO STATO FASCICOLO
UPDATE
	CompanyFiles
SET
	StateId = 17
WHERE 
	Id = @IdFascicolo

--AGGIORNAMENTO DATA ULTIMA MODIFICA STATO
UPDATE
	CompanyFilesExtension
SET
	DataModificaStato = GETDATE()
WHERE 
	Id = @IdFascicolo

--AGGIORNAMENTO HISTORY VARIAZIONE STATO FASCICOLO
INSERT INTO CompanyFileStateHistory
	(CompanyFileId, StateId, UserId, [Date])
VALUES
	(@IdFascicolo, 17, 1, GETDATE())


ROLLBACK TRANSACTION
--COMMIT TRANSACTION

```

# Cambio esito check analisi

Per il cambio di stato del check analisi va impostato lo stato fascicolo a:
 - null: in caso di esito positivo
 - 12: in caso di esito negativo.

**N.B. Prima di effettuare le modifiche, verificare sempre che NSA non abbia effettuato ulteriori operazioni sullo stato del fascicolo, altrimenti chiedere indicazioni**

## Da Negativo a Positivo:
```sql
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

ROLLBACK TRANSACTION
--COMMIT TRANSACTION

```

## Da Positivo a Negativo:

```sql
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

ROLLBACK TRANSACTION
--COMMIT TRANSACTION

```

# Annullamento impostazione esito check analisi
* Impostare a NULL `Result` e `CheckDate` nella tabella `dbo.CompanyFilesCheckAnalisi`
* Eliminare lo "snapshot" dei dati storicizzati in seguito alla chiusura del check dalla tabella `dbo.CompanyFilesCheckAnalisiDetailsSnapshot`
* Impostare a NULL `CompanyFileAttachmentId` nella tabella `dbo.CompanyFilesCheckAnalisiData`
* Eliminare il documento di tipo "controlli antifrode/antiricilaggio" allegato automaticamente al fascicolo in fase di chiusura del check (pagina di dettaglio del fascicolo, tab Elenco Allegati premere bottone cancella in corrispondenza dell'allegato Controlli Antifrode/Antiriciclaggio)
* Ripristinare lo stato pratica "in fase di check analisi" (come prima dell'impostazione dell'esito)
* **N.B. Prima di effettuare le modifiche, verificare sempre che NSA non abbia effettuato ulteriori operazioni sullo stato del fascicolo, altrimenti chiedere indicazioni**

```sql
BEGIN TRANSACTION

DECLARE @IdFascicolo AS UNIQUEIDENTIFIER = 'xxx' 
DECLARE @IdUser AS INT
DECLARE @AttachmentId AS UNIQUEIDENTIFIER = (SELECT CompanyFileAttachmentId FROM CompanyFilesCheckAnalisiData WHERE Id = @IdFascicolo)
DECLARE @AttachmentStreamId AS UNIQUEIDENTIFIER = (SELECT StreamId FROM CompanyFileAttachments WHERE Id = @AttachmentId)

SELECT @IdUser = LastUpdateUserId  FROM CompanyFilesCheckAnalisi WHERE Id = @IdFascicolo

DELETE FROM CompanyFileStateHistory WHERE CompanyFileId = @IdFascicolo 


UPDATE 
  dbo.CompanyFilesCheckAnalisi
SET
  	CheckDate = NULL,
  	Result = NULL
WHERE 
  Id = @IdFascicolo 

DELETE FROM dbo.CompanyFilesCheckAnalisiDetailsSnapshot WHERE Id = @IdFascicolo

UPDATE dbo.CompanyFilesCheckAnalisiData set CompanyFileAttachmentId = null WHERE Id = @IdFascicolo

DELETE FROM CompanyFileAttachments WHERE Id = @AttachmentId
DELETE FROM CompanyFileAttachmentStream WHERE Id = @AttachmentStreamId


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
      , 17 AS IdStato 
      , @IdUser AS IdUser
    FOR JSON PATH, INCLUDE_NULL_VALUES, WITHOUT_ARRAY_WRAPPER
  )
  )

-- QUERY PER VERIFICA
SELECT * FROM CompanyFilesCheckAnalisi WHERE Id = @IdFascicolo
select * FROM CompanyFilesCheckAnalisiDetailsSnapshot WHERE Id = @IdFascicolo
select * FROM CompanyFilesCheckAnalisiData WHERE Id = @IdFascicolo

SELECT * FROM CompanyFileAttachments WHERE Id = @AttachmentId
SELECT * FROM CompanyFileAttachmentStream WHERE Id = @AttachmentStreamId


ROLLBACK TRANSACTION
--COMMIT TRANSACTION
```