# 1 - Recuperare ultima versione del database
Questa wiki illustra la procedura per il ricalcolo delle assegnazioni tramite l'esecuzione dell'applicazione `Geolocalization` (situata nel repository codebase chiamato "earth"). 
L'ultima versione del database è disponibile sul server PRODSQL03.nsa.local (192.168.1.115) nella cartella `D:\CodicePlasticoData\backup earth (geolocalizzazione)`. Il nome del file è `earth_mongodump_yyyymmdd.zip` (per esempio `earth_mongodump_20220823.zip`).

Dopo aver estratto i file dall'archivio zip, posizionarsi nella directory in cui si trovano i file `.bson` ed eseguire il seguente comando Linux per ripristinare le collection nel proprio db Mongo `earth` su localhost.
```
for filename in *.bson; do mongorestore --db earth $filename; done
```

> Se la vostra istanza locale di mongo si trova in un container docker, copiare prima i file all'interno del container con:
```
docker cp nomedirectory nomecontainer:/tmp
```

# 2 - Ricalcolo assegnazione
Una volta clonato il repository seguire **in ordine** questi step.
Le funzioni da chiamare sono in Program.cs.
1. `AllineaAziende(Milano)` e `AllineaAziende(Roma)`
2. `EliminaAziendeNonPiuARomaNeMilano()`: (Il metodo è stato aggiunto l'8 maggio 2017). Ci siamo accorti che nell'allinea aziende si recuperano le aziende (di Milano/Roma) da g1, le nuove si aggiungono, le modificate si aggiornano, ma si ignorano le aziende che sono presenti nel db locali (quindi che in passato avevano o sede legale o sede operativa a Milano/Roma, e che quindi la LoadCompaniesByCityId aveva restituito), ma che ora la Load non ci restituisce più (perché non hanno né sede legale né sede operativa né a Milano né a Roma). Quindi abbiamo delle aziende in locale con dei dati sporchi, perché continuano a rimanere con sede legale/operativa a Roma/Milano(e quindi ad essere potenzialmente coinvolti nelle assegnazioni) ma in g1 queste aziende non sono più né a Milano né a Roma. Questo metodo ha lo scopo di eliminare dal database locale tali aziende.
3. `CalcolaCoordinateAziende()`: Eseguire il metodo più volte (basta anche posizionarsi in debug alla fine del foreach e poi riportare il cursore alla riga in cui viene valorizzata la variabile “aziende”). Una query utile per capire quante ne mancano da geolocalizzare: `db.getCollection('aziende').count({CoordinateRicercate: {$eq: false}})`.
Alcune aziende (poche) non potranno essere geolocalizzate perché prive di comune o di latitudine e longitudine.
4. `AllineaBanche()`: aggiorna le banche confrontandole con quelle di gesfin3.
5. `AllineaFiliali()`: aggiorna le filiali confrontandole con quelle di gesfin3. Imposta il `coordinateValide `a false per tutte le filiali per cui è necessario ricalcolare le coordinate (perché nuove o perché hanno cambiato comune/indirizzo).
6. `CalcolaCoordinateFiliali()`: Eseguire il metodo più volte (basta anche posizionarsi in debug alla fine del foreach e poi riportare il cursore alla riga in cui viene valorizzata la variabile `filiali`). Continuare ad eseguirlo finché il `Count` della variabile `filiali` continua a descrescere a ogni esecuzione.
7. Droppare la collection di mongo chiamata “assegnazioni”, se presente. 
8. `CalcolaAssegnazioni()`: È un metodo che ci mette diversi minuti. 

# 3 - Esportazione risultati della collection "assegnazioni"

1. Eseguire la mongoexport con i seguenti valori:
`C:\MongoDb\bin>mongoexport -h localhost:27017 -d earth -c assegnazioni -f IdAzienda,CodiceFiscaleAzienda,CodiceBanca,CodiceFiliale  --csv -o assegnazioni.csv`
Se la propria istanza locale di MongoDb usa una porta differente dalla standard 27017, specificarla dopo `localhost:`.
Dopo `-f` sono indicate tutte le proprietà del documento da esportare.
2. Una volta esportato il documento controllare che (è consigliabile aprire il documento con Sublime, visto che si tratta di un documento molto grande):
    1. La prima riga deve contenere i nomi delle colonne, senza doppi apici e separati da virgole
    2. Tutte le righe contenenti i dati devono avere **tutti** i dati racchiusi tra doppi apici e separati da virgole. Uno shortcut di sublime per aggiungere, se non presenti, i doppi apici è il seguente: ctrl+H `,` -> `","`    e poi     con regex abilitata: `^` -> `"`   `$` -> `"`  , ricordandosi di toglierle poi manualmente nella prima riga (riga di intestazione) e nell’ultima riga (vuota, che è eliminata nel prossimo passaggio). Per ottenere lo stesso risultato è possibile utilizzare il comando `sed -i 's/\([^,]*\)/"\1"/g' assegnazioni.csv`

    3. Non deve essere presente l’ultima riga vuota. L’ultima riga deve coincidere con l’ultima riga dei dati.

3. **Postporre** al nome della tabella esportata la data corrente in formato "_yyyymmdd".

# 4 - Copia del database
**Fare** una copia del database di MongoDb da mettere sul server PRODSQL03 (per avere sempre un backup dell'ultimo database), ad esclusione della collection `assegnazioni`:
```
mongodump -d earth --port 27017 -o <OUTPUT_DIRECTORY> --excludeCollection assegnazioni
```
Creare uno ZIP della directory `earth` esportata e denominarlo `earth_mongodump_yyyymmdd.zip` (ad esempio, earth_mongodump_20220823.zip).

# 5 - Importare il contenuto del file csv in tabella di staging in produzione 
L'importazione viene eseguita utilizzando la seguente query. 
Per la query:
    * Spostare il file csv sul disco D del server di produzione ove è presente SQL SERVER.
    * Modificare la data nella data corrente in formato "_yyyymmdd".
    * Nella query di bulk insert che segue, se dovesse andare in errore la bulk, impostare il row terminator a '0x0a'
    * La query aggiunge ai dati importati da MongoDb anche gli Id banca/filiale per poter poi fare le join per confrontare i dati sulle assegnazioni salvate.

```sql
CREATE TABLE Staging.AssegnazioniRomaMilano_yyyymmdd
(
IdAzienda VARCHAR(100),
CodiceFiscaleAzienda VARCHAR(100),
CodiceBanca VARCHAR(100),
CodiceFiliale VARCHAR(100)
)
GO

BULK INSERT Staging.AssegnazioniRomaMilano_yyyymmdd
FROM 'D:\assegnazioni_yyyymmdd.csv'
WITH
(
	FIELDTERMINATOR=',',
	ROWTERMINATOR = '0x0a',
	FIRSTROW= 2
)

UPDATE Staging.AssegnazioniRomaMilano_yyyymmdd
SET 
	IdAzienda= REPLACE( IdAzienda,'"',''),
	CodiceFiscaleAzienda= REPLACE( CodiceFiscaleAzienda,'"',''),
	CodiceBanca= REPLACE( CodiceBanca,'"',''),
	CodiceFiliale= REPLACE( CodiceFiliale,'"','')
	
ALTER TABLE Staging.AssegnazioniRomaMilano_yyyymmdd ADD 
	IdBanca INT,
	IdFiliale INT
	
--correzione codice filiale per banca del mezzogiorno
UPDATE Staging.AssegnazioniRomaMilano_yyyymmdd
SET CodiceBanca ='BDM–MCC',
 CodiceFiliale = 'BDM–MCC0'
where CodiceBanca = 'BDMÔÇôMCC' and
CodiceFiliale = 'BDMÔÇôMCC0'

UPDATE Staging.AssegnazioniRomaMilano_yyyymmdd
SET IdBanca = B.Id
FROM 
	Banks B
	INNER JOIN Staging.AssegnazioniRomaMilano_yyyymmdd T ON 
B.Code = T.CodiceBanca
	
UPDATE Staging.AssegnazioniRomaMilano_yyyymmdd
SET IdFiliale = BS.Id
FROM 
	BankSubsidiaries BS
	INNER JOIN Staging.AssegnazioniRomaMilano_yyyymmdd T ON 
BS.Code = T.CodiceFiliale
	
SELECT * FROM Staging.AssegnazioniRomaMilano_yyyymmdd WHERE IdBanca IS NULL
SELECT * FROM Staging.AssegnazioniRomaMilano_yyyymmdd WHERE IdFiliale IS NULL
```

# 6 - Aggiornamento delle assegnazioni salvate sul database
Infine, per l'aggiornamento delle assegnazioni salvate su database usare la seguente query.
Per la query:
    * Sostituire la data con la data corrente in formato _yyyymmdd

```sql
use RobinHood

-- COPIA A FINI BACKUP DELLA TABELLA ASSIGNEDBANK (punto di ripristino in caso di errori di aggiornamento)
SELECT * INTO Staging.AssignedBanks_yyyymmdd FROM AssignedBanks

BEGIN TRANSACTION

-- si cercano le aziende che hanno assegnata una filiale differente rispetto a quella calcola con la nuova assegnazione (il confronto avviene tra aziende con stesso codice e stesso codice banca) e che non risultano essere clienti della banca
SELECT
	AB.*,
	T.Idfiliale,
	T.IdBanca
FROM
	AssignedBanks AB
	INNER JOIN Staging.AssegnazioniRomaMilano_yyyymmdd T ON AB.CompanyId = T.IdAzienda AND AB.BankId = T.IdBanca
WHERE
	AB.BankSubsidiaryId <> T.IdFiliale
	AND (TipoCliente IS NULL OR TipoCliente <> 1)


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
	INNER JOIN Staging.AssegnazioniRomaMilano_yyyymmdd T ON 
AB.CompanyId = T.IdAzienda AND AB.BankId = T.IdBanca
WHERE
	AB.BankSubsidiaryId <> T.IdFiliale
	AND (TipoCliente IS NULL OR TipoCliente <> 1)


-- Query di verifica : dopo aver eseguito l’update, non si dovrebbero ottenere più record da questa select
SELECT
	AB.*,
	T.Idfiliale,
	T.IdBanca
FROM
	AssignedBanks AB
	INNER JOIN Staging.AssegnazioniRomaMilano_yyyymmdd T ON 
 	AB.CompanyId = T.IdAzienda AND AB.BankId = T.IdBanca
WHERE
	AB.BankSubsidiaryId <> T.IdFiliale
	AND (TipoCliente IS NULL OR TipoCliente <> 1)

-- Safety rollback per la prima esecuzione. Per rendere l’update definitivo sostituire con COMMIT TRANSACTION
ROLLBACK TRANSACTION
```