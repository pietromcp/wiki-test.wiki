# Contesto
In Gesfin è possibile "bloccare" le aziende in modo che non compaiano nelle liste call e che quindi non vengano contattate dal call center.

La stored procedure `PrepareDataToReadModel` si occupa di escludere dalla tabella `AziendeContattabili` tutte le aziende che sono state "bloccate" per vari motivi.
La versione attuale (alla data del 06/02/2020) di `PrepareDataToReadModel` esegue, tra le altri, le query qui riportate:
```sql
-- Rimozione codici ateco 2007 non validi (issue 4456)
DELETE FROM #ComputedData WHERE Ateco2007 IN (SELECT A.Code FROM NotValidAteco2007 NV INNER JOIN Ateco2007Codes A on A.Id = NV.Ateco2007Id) 

-- Rimozione aziende espressamente dichiarate "Non contattabili" (ticket 3150)
DELETE FROM #ComputedData WHERE CompanyId IN (SELECT CompanyId FROM dbo.AziendeNonContattabili)

-- Rimozione aziende espressamente dichiarate "Non contattabili" per Ufficio Legale (ticket 4304)
DELETE FROM #ComputedData WHERE CompanyId IN (SELECT CompanyId FROM dbo.AziendeNonContattabiliUfficioLegale)

-- Rimozione aziende con negatività AIDA (issue 4404)
DELETE FROM #ComputedData WHERE CompanyId IN (SELECT CompanyId FROM dbo.CompaniesNegativita where Blocked = 1)

```

Le informazioni relative ad aziende "non contattabili" si trovano quindi in quattro tabelle diverse.

## Codici ateco non validi
In seguito alla issue #4456, vengono bloccate le aziende il cui codice ateco _2007_ è tra quelli presenti nella tabella `NotValidAteco2007`. Prima di questa issue erano analogamente bloccate le aziende il cui codice ateco _2002_ si trovava nella tabella `NotValidAteco2002`.

Per poter aggiornare i codici ateco 2007 non più validi procedere nel seguente modo:
- partendo dal file excel che NSA ci invierà, trasformarlo in file .csv, con questa struttura: [codiciAtecoNonValidi.csv](uploads/b5c5069740586e95244c6f34d7bd4fd0/codiciAtecoNonValidi.csv)
- posizionare tale file, con nome _codiciAtecoNonValidi.csv_, nella cartella `D:\\CodiciAteco2007NonValidi` sul server ove risiede l'istanza di SQL
- eseguire la SP `dbo.ImportaCodiciAteco2007NonValidi`: tale SP, oltre a censire i codici ateco 2007 non ancora censiti in Gesfin, va a "troncare" e ri-popolare ex-novo la tabella che `dbo.NotValidAteco2007` che contiene i codici ateco 2007 non validi.

## Aziende non contattabili
La tabella `AziendeNonContattabili` contiene le aziende bloccate tramite _inserimento manuale_ da parte di CodicePlastico su espressa richiesta di NSA. Solitamente NSA fornisce un elenco di aziende da bloccare. Vedi tutorial più avanti.
Questa tabella non è modificabile dagli utenti, ma viene usata in sola lettura.
Le "motivazioni" del blocco sono censite nella tabella `MotivazioniBloccoAziendeContattabili`.

## Aziende non contattabili per ufficio legale
La tabella `AziendeNonContattabiliUfficioLegale` contiene le aziende bloccate per "criticità legale". Le operazioni di inserimento/eliminazione per questa tabella vengono fatte dagli utenti di Gesfin tramite UI (possibilità di bloccare una singola azienda o effettuare un blocco massivo in sezione _Ufficio legale_ > _Aziende bloccate_.

## Aziende bloccate per negatività AIDA
La tabella `CompaniesNegativita` contiene le aziende bloccate per presenza di "negatività". L'inserimento in questa tabella avviene tramite le importazioni AIDA e la tabella non è modificabile tramite UI.  
N.B. A differenza delle altre tabelle, non è la _presenza_ dell'azienda nella tabella a determinarne il blocco, ma un apposito flag.


# Blocco aziende non contattabili
Segue un esempio di codice SQL utilizzato per sbloccare/bloccare più aziende in base a un file fornito da NSA (issue #4453)
```sql

-- inserimento nuove motivazioni di blocco
INSERT INTO MotivazioniBloccoAziendeContattabili
	(Id, Description, DisplayOrder, Enabled)
VALUES
	(8, 'Indebitamento non sostenibile', 8, 1),
	(9, 'Patrimonializzazione scarsa', 9, 1),
	(10, 'Crediti elevati', 10, 1),
	(11, 'Perdita eccessiva', 11, 1),
	(12, 'Calo eccessivo del fatturato', 12, 1),
	(13, 'Rimanenze eccessive', 13, 1)

-- backup 
SELECT * INTO Staging.AziendeNonContattabili_20191007
FROM AziendeNonContattabili

-- tabella di conversione
CREATE TABLE Staging.AziendeDaBloccare_20191007
(
	BusinessName VARCHAR(MAX),
	TaxCode VARCHAR(20),
	DescrizioneMotivazioneBlocco VARCHAR(100)
)
GO

BULK INSERT Staging.AziendeDaBloccare_20191007
FROM 'D:\aziende_da_bloccare_20191007.csv'
WITH
(
	FIELDTERMINATOR=';',
	ROWTERMINATOR = '\n',
	FIRSTROW= 2
)

ALTER TABLE Staging.AziendeDaBloccare_20191007 ADD 
	CompanyId UNIQUEIDENTIFIER,
	IdMotivazioneBlocco INT


BEGIN TRANSACTION


UPDATE A
SET A.CompanyId = B.Id
FROM
	Staging.AziendeDaBloccare_20191007 A
	INNER JOIN Companies B ON A.TaxCode = B.TaxCode

UPDATE A
SET A.IdMotivazioneBlocco  = B.Id
FROM
	Staging.AziendeDaBloccare_20191007 A
	INNER JOIN MotivazioniBloccoAziendeContattabili B ON A.DescrizioneMotivazioneBlocco = B.[Description]

-- check per eventuali errori
SELECT * FROM Staging.AziendeDaBloccare_20191007 
WHERE CompanyId IS NULL OR IdMotivazioneBlocco IS NULL

--DELETE FROM Staging.AziendeDaBloccare_20191007 
--WHERE CompanyId IS NULL OR IdMotivazioneBlocco IS NULL


--check aziende da sbloccare
SELECT * FROM 
	AziendeNonContattabili A
	INNER JOIN MotivazioniBloccoAziendeContattabili M ON A.IdMotivazioneBlocco = M.Id
	INNER JOIN Companies C on A.CompanyId = C.Id
	INNER JOIN CorporateDesignations CD ON CD.Id = C.CorporateDesignationId
	INNER JOIN Macrofamiglie MF on MF.Id = CD.IdMacrofamiglia
WHERE 
	M.Id = 6 --Problemi su compagine societaria
	 OR MF.Id = 5 --Altro
	 OR MF.Id = 2 --Società di persone


DELETE FROM AziendeNonContattabili WHERE CompanyId NOT IN
(
	SELECT CompanyId FROM AziendeNonContattabili A
		INNER JOIN MotivazioniBloccoAziendeContattabili M ON A.IdMotivazioneBlocco = M.Id
		INNER JOIN Companies C on A.CompanyId = C.Id
		INNER JOIN CorporateDesignations CD ON CD.Id = C.CorporateDesignationId
		INNER JOIN Macrofamiglie MF on MF.Id = CD.IdMacrofamiglia
	WHERE 
		M.Id = 6 --Problemi su compagine societaria
		 OR MF.Id = 5 --Altro
		 OR MF.Id = 2 --Società di persone
)

-- blocco aziende
INSERT INTO AziendeNonContattabili
	(CompanyId, IdMotivazioneBlocco, DataBlocco)
SELECT 
	CompanyId, IdMotivazioneBlocco, GETDATE()
FROM 
	Staging.AziendeDaBloccare_20191007
WHERE 
	CompanyId not in (SELECT CompanyId FROM AziendeNonContattabili)

ROLLBACK TRANSACTION
```