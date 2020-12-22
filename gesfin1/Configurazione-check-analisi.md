Quando viene attivato un fascicolo Gesdoc, il fascicolo deve passare in carico agli operatori dell'ufficio analisi per effettuare un check di dettaglio per poter valutare se proseguire con la richiesta di finanziamento o bloccare ogni attività.   
Questa verifica è denominata attività di `check analisi`.   
Se il check analisi è in corso, tutti gli altri uffici non devono intervenire sul fascicolo, quindi sul fascicolo viene impostato lo stato di `in fase di check analisi`.

Il flusso automatico di configurazione del check analisi a fronte di una nuova attivazione Gesdoc è presente in ambiente di produzione dal 11/12/2020.    
Tutti i fascicoli con data arrivo busta maggiore o uguale alla data di messa in produzione seguono automaticamente il nuovo flusso, ovvero viene creato (dall'integration di Robinhood - consumer `CompanyFileCheckAnalisiInitializer`) un nuovo check analisi (per la gestione dall'applicativo ufficio analisi) e lo stato fascicolo viene impostato a `in fase di check analisi`.    
Tutti i fascicoli con data arrivo busta antecedente al 11/12/2020 NON rientrano nel flusso automatico, quindi qualora fosse necessario effettuare il check analisi, si deve procedere con una configurazione manuale. 

Lo script da eseguire è:

```
--VERIFICA CHE PER IL FASCICOLO NON È EFFETTIVAMENTE CONFIGURATO IL CHECK
SELECT *
FROM
dbo.CompanyFilesCheckAnalisi
WHERE Id = 'ID-FASCICOLO'

--SE IL FASCICOLO NON È PRESENTE, ALLORA PROCEDERE CON L'AGGIORNAMENTO, ALTRIMENTI SEGNALARE A NSA

BEGIN TRANSACTION

DECLARE @IdFascicolo UNIQUEIDENTIFIER;   
SET @IdFascicolo = 'QUI-ID-FASCICOLO'   

DECLARE @currentDate Datetime
SET @currentDate = GETUTCDATE()

--CONFIGURAZIONE CHECK ANALISI
INSERT INTO dbo.CompanyFilesCheckAnalisi ([Id]
        ,[CheckDate]
        ,[LastUpdateDate]
        ,[LastUpdateUserId]
        ,[CreationDate]
        ,[Result]
        ,[StandBy]
        ,[Priority]
        ,[AssigneeId])
VALUES (
@IdFascicolo
,NULL 
,@currentDate
,1
,@currentDate
,NULL  
,0  
,0  
,NULL
)

--AGGIORNAMENTO STATO FASCICOLO
UPDATE
	CompanyFiles
SET
	StateId = 17
WHERE Id = @IdFascicolo

--AGGIORNAMENTO DATA ULTIMA MODIFICA STATO
UPDATE
	CompanyFilesExtension
SET
	DataModificaStato = @currentDate
WHERE Id = @IdFascicolo

--AGGIORNAMENTO HISTORY VARIAZIONE STATO FASCICOLO
INSERT INTO CompanyFileStateHistory
(CompanyFileId, StateId, UserId, [Date])
VALUES(
@IdFascicolo,
17,
1,
@currentDate
)

ROLLBACK TRANSACTION
--COMMIT TRANSACTION

```
