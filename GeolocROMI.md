1.	Ricalcolo assegnazioni tramite esecuzione applicazione Geolocalization con db earth (reperibile su HAPPYDISK\_temp_..). 
Del Main (nel Program.cs della solution) eseguire nell’ordine in cui sono scritte le chiamate di funzioni, quindi:
a.	AllineaAziende(Milano) e AllineaAziende(Roma)
b.	CalcolaCoordinateAziende() -> ogni ip ha a disposizione un numero finito di geolocalizzazioni con chiamate ad api di google. Se aziende sono molto, necessita di appoggiarsi ad un proxy per eseguire il calcola coordinate di tutte le aziende.

c.	AllineaFiliali() -> aggiorna le filiali confrontandole con quelle di gesfin3. Imposta il coordinateValide a false per tutte le filiali per cui è necessario ricalcolare le coordinate (perché nuove o perché hanno cambiato comune/indirizzo).
d.	CalcolaCoordinateFiliali() -> Deve essere eseguito 2 volte: la prima calcola tutte le coordinate e imposta latitudine e longitudine di quelle che google ha geolocalizzato con una precisione maggiore di APPROXIMATE. La seconda volta bisogna lanciarlo in debug, perché verranno prese in considerazione tutte le aziende con indirizzi “problematici” e che google non è riuscito a localizzare (quindi bisogna intervenire manualmente e editare l’indirizzo prima di rifare la geolocalizzazione – variabile indirizzoCompleto del file GeocodingService (riga 18))

e.	CalcolaAssegnazioni() -> prima di lanciare questa chiamata, DROP COLLECTION ASSEGNAZIONI.

2.	Esportazione risultati collection Assegnazioni: 

C:\MongoDb\bin>mongoexport -h localhost:27300 -d earth -c assegnazioni -f IdAzienda,CodiceFiscaleAzienda,CodiceBanca,CodiceFiliale  --csv -o aziende.csv

-	localhost:27300 necessario solo se porta db mongo differente da porta standard. In questo caso porta = 27300.
-	Dopo il –f sono indicate tutte le proprietà del documento di mongo da esportare.

3.	Fare copia del db mongo da mettere sul nas (così rimane sempre un backup dell’ultimo db..)
mongodump -d earth --port 27300 -o D:\pathDoveVuoiEsportare

(per restorare il db: mongorestore -d storage D:\pathCartellaConDb\storage --port 27300..il restore deve essere fatto per ciascuna collection!)

4.	Importare il contenuto del csv in tabella di staging in produzione. 
(NOTE: 
•	**postporre al nome tabella la data corrente.** 
•	Il file csv deve essere copiato da locale al server di produzione con il db, rinominato in assegnazioni_dataCorrente e spostato su D. 
•	Ai dati importati da mongo vengono aggiunti i codici banca e codici filiali per poter poi fare le join per confrontare i dati sulle assegnazioni salvate.)

```
CREATE TABLE Staging.AssegnazioniRomaMilano_20141111
(
IdAzienda VARCHAR(100),
CodiceFiscaleAzienda VARCHAR(100),
CodiceBanca VARCHAR(100),
CodiceFiliale VARCHAR(100)
)
GO

BULK INSERT Staging.AssegnazioniRomaMilano_20141111
FROM 'D:\assegnazioni_20141111.csv'
WITH
(
	FIELDTERMINATOR=',',
	ROWTERMINATOR = '\n',
	FIRSTROW= 2
)

UPDATE Staging.AssegnazioniRomaMilano_20141111
SET 
	IdAzienda= REPLACE( IdAzienda,'"',''),
	CodiceFiscaleAzienda= REPLACE( CodiceFiscaleAzienda,'"',''),
	CodiceBanca= REPLACE( CodiceBanca,'"',''),
	CodiceFiliale= REPLACE( CodiceFiliale,'"','')
	
ALTER TABLE Staging.AssegnazioniRomaMilano_20141111 ADD 
	IdBanca INT,
	IdFiliale INT
	
UPDATE Staging.AssegnazioniRomaMilano_20141111
SET IdBanca = B.Id
FROM 
	Banks B
	INNER JOIN Staging.AssegnazioniRomaMilano_20141111 T ON 
B.Code = T.CodiceBanca
	
UPDATE Staging.AssegnazioniRomaMilano_20141111
SET IdFiliale = BS.Id
FROM 
	BankSubsidiaries BS
	INNER JOIN Staging.AssegnazioniRomaMilano_20141111 T ON 
BS.Code = T.CodiceFiliale
	
SELECT * FROM Staging.AssegnazioniRomaMilano_20141111 WHERE IdBanca IS NULL
SELECT * FROM Staging.AssegnazioniRomaMilano_20141111 WHERE IdFiliale IS NULL

5.	Aggiornamento delle assegnazioni salvate su db.
use RobinHood

-- COPIA A FINI BACKUP DELLA TABELLA ASSIGNEDBANK (punto di ripristino in caso di errori di aggiornamento)
SELECT * INTO Staging.AssignedBanks_20141111 FROM AssignedBanks

BEGIN TRANSACTION

-- si cercano le aziende che hanno assegnata una filiale differente rispetto a quella calcola con la nuova assegnazione (il confronto avviene tra aziende con stesso codice e stesso codice banca) e che non risultano essere clienti della banca
SELECT
	AB.*,
	T.Idfiliale,
	T.IdBanca
FROM
	AssignedBanks AB
	INNER JOIN Staging.AssegnazioniRomaMilano_20141111 T ON AB.CompanyId = T.IdAzienda AND AB.BankId = T.IdBanca
WHERE
	AB.BankSubsidiaryId <> T.IdFiliale
	AND (TipoCliente IS NULL OR TipoCliente =0)


-- si aggiorna il codice filiale delle aziende individuate con la select precedente, impostando assegnazioneManuale e utenteAssegnazione a 1. 
-- NB il tipo di assegnazione con cui sono memorizzate le aziende nella assignedBanks non è discriminante, quindi sovrascrivere record indipendentemente da tale valore.
UPDATE AssignedBanks
SET
	BankSubsidiaryId = T.IdFiliale,
	AssegnazioneManuale = 1,
	UtenteAssegnazione = 1,
	DataAssegnazione = GETDATE()
FROM
	AssignedBanks AB
	INNER JOIN Staging.AssegnazioniRomaMilano_20141111 T ON 
AB.CompanyId = T.IdAzienda AND AB.BankId = T.IdBanca
WHERE
	AB.BankSubsidiaryId <> T.IdFiliale
	AND (TipoCliente IS NULL OR TipoCliente =0)


-- Query di verifica : dopo aver eseguito l’update, non si dovrebbero ottenere più record da questa select
-- SELECT
--	AB.*,
--	T.Idfiliale,
--	T.IdBanca
-- FROM
--	AssignedBanks AB
--	INNER JOIN Staging.AssegnazioniRomaMilano_20141111 T ON 
-- 	AB.CompanyId = T.IdAzienda AND AB.BankId = T.IdBanca
--WHERE
--	AB.BankSubsidiaryId <> T.IdFiliale
--	AND (TipoCliente IS NULL OR TipoCliente =0)

-- Safety rollback per la prima esecuzione. Per rendere l’update definitivo sostituire con COMMIT TRANSACTION
ROLLBACK TRANSACTION

```

