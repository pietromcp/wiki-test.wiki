**ATTENZIONE: PROCEDURE NON PIÙ VALIDA.. DA AGGIORNARE**


L'impostazione dello sviluppatore su Gesfin1 scatena le operazioni di sincronizzazione del fascicolo con il portale bpm, quindi la sua rimozione da Gesfin1 prevede di eseguire operazioni sia lato Gesfin sia lato portale BPM.
**Dal db di Gesfin e' necessario:**
* cancellare SupervisorId dalla tabella CompanyFilesExtension;
* eliminare record relativo al fascicolo in oggetto dalla tabella CompanyFilesMirror (viene popolata per gestire la sincronizzazione con portale BPM);
* cancellare record relativi al fascicolo dalle tabelle dei comandi di Gesfinbanks (GesfinBanks.ActivateMonitorCommands, GesfinBanks.TraceWarrantyConcessionCommands, GesfinBanks.TraceWarrantySubmissionCommands, GesfinBanks.Commands).
**Dal db mongo del portale BPM si deve:**
* cancellare il documento relativo al fascicolo in oggetto.

**Nello specifico bisogna eseguire quanto segue:**

```
-- VERIFICA DEI DATI!!!
DECLARE @TaxCode VARCHAR(50)
SET @TaxCode = '03385311208'

SELECT
	C.BusinessName AS RagioneSociale,
	BS.[Description] AS Sviluppatore
FROM	
	Companies C
	INNER JOIN CompanyFiles CF ON C.Id = CF.CompanyId
	INNER JOIN CompanyFilesExtension CFE ON CF.Id = cFE.Id
	INNER JOIN BanksSupervisors BS ON BS.Id = CFE.SupervisorId
WHERE
	C.TaxCode = @TaxCode
-- STOP VERIFICA!

BEGIN TRANSACTION

DECLARE @CompanyFileId UNIQUEIDENTIFIER
SELECT
	@CompanyFileId = CF.Id
FROM	
	Companies C
	INNER JOIN CompanyFiles CF ON C.Id = CF.CompanyId
	INNER JOIN CompanyFilesExtension CFE ON CF.Id = cFE.Id
	INNER JOIN BanksSupervisors BS ON BS.Id = CFE.SupervisorId
WHERE
	C.TaxCode = @TaxCode

-- TOGLIAMO LO SVILUPPATORE DA GESFIN
UPDATE CompanyFilesExtension
SET
	SupervisorId = NULL
WHERE
	Id = @CompanyFileId

SELECT
	C.BusinessName AS RagioneSociale,
	BS.[Description] AS Sviluppatore
FROM	
	Companies C
	INNER JOIN CompanyFiles CF ON C.Id = CF.CompanyId
	INNER JOIN CompanyFilesExtension CFE ON CF.Id = cFE.Id
	INNER JOIN BanksSupervisors BS ON BS.Id = CFE.SupervisorId
WHERE
	C.TaxCode = @TaxCode

-- ALLINEIAMO LA TABELLA DEL GESFINBANKS.MIRROR (cancellazione di una riga)
SELECT * FROM GesfinBanks.CompanyFilesMirror WHERE Id = @CompanyFileId				-- DEVE RISULTARE UNA RIGA
DELETE FROM GesfinBanks.CompanyFilesMirror WHERE Id = @CompanyFileId
SELECT * FROM GesfinBanks.CompanyFilesMirror WHERE Id = @CompanyFileId				-- NON DEVE RISULTARE NULLA

-- CANCELLIAMO I COMANDI PRECEDENTEMENTE CREATI
SELECT COUNT(*) FROM GEsfinBanks.Commands WHERE DossierId = @CompanyFileId
DELETE FROM GesfinBanks.ActivateMonitorCommands WHERE Id IN (SELECT Id FROM GesfinBanks.Commands WHERE DossierId = @CompanyFileId)
DELETE FROM GesfinBanks.TraceWarrantyConcessionCommands WHERE Id IN (SELECT Id FROM GesfinBanks.Commands WHERE DossierId = @CompanyFileId)
DELETE FROM GesfinBanks.TraceWarrantySubmissionCommands WHERE Id IN (SELECT Id FROM GesfinBanks.Commands WHERE DossierId = @CompanyFileId)
DELETE FROM GesfinBanks.TraceIdMccCommands WHERE Id IN (SELECT Id FROM GesfinBanks.Commands WHERE DossierId = @CompanyFileId)
DELETE FROM GesfinBanks.TraceReferenceLawCommands WHERE Id IN (SELECT Id FROM GesfinBanks.Commands WHERE DossierId = @CompanyFileId)
DELETE FROM GesfinBanks.Commands WHERE DossierId = @CompanyFileId
SELECT COUNT(*) FROM GEsfinBanks.Commands WHERE DossierId = @CompanyFileId --DEVONO RISULTARE 0 COMANDI

ROLLBACK TRANSACTION
--COMMIT TRANSACTION
```

-- RICORDARSI DI CANCELLARE IL DOCUMENTO SU MONGO (192.168.1.132:27100)