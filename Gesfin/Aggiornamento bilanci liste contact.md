[LIsteCall-ok (1).xls](/projects/nsa/notebook/raw/Attachments/LIsteCall-ok%20(1).xls) # Aggiornamento bilanci liste contact
## Intro
La richiesta da parte di NSA di aggiornare la voce "Anni Bilanci" all'interno dei filtri delle liste contact fa riferimento alla sezione
**Calls > Gestione filtri **
----> *selezionare _Azioni > Modifica_ dal menu a tendina di uno dei filtri in elenco* per entrare nella pagina di dettaglio

## Procedimento
NSA invia un file excel come quello in allegato, dove per ogni filtro (indicato per nome) viene specificato se deve essere aggiornato o no

Esportare il file in formato .csv utilizzando excel, caricarlo sul server di destinazione (es. nel percorso "D:\")
E lanciare le seguenti query da SQL manager **facendo il backup della tabella `CustomFilters`** e **sostituendo opportunamente le date delle tabelle di staging.**

``` SQL
-- backup tabella CustomFilters attuale
SELECT * INTO Staging.CustomFilters_20180807 FROM CustomFilters --modificare data

-- creo tabella di appoggio per importare csv
CREATE TABLE Staging.liste_call_da_aggiornare_20180807 ( --modificare data
	NomeLista varchar(255),
	Banca varchar(100),
	NumeroAziende int,
	Prodotto varchar(100),
	DataCreazione varchar(10),
	DataAggiornamento varchar(10),
	DaAggiornare varchar(2),
);

-- importo csv
BULK INSERT Staging.liste_call_da_aggiornare_20180807 --modificare data
FROM 'D:\liste_call_da_aggiornare_20180807.csv' --modificare percorso
WITH
	(
		FIRSTROW = 2,
		FIELDTERMINATOR = ';',
		ROWTERMINATOR = '\n'
	)

--verifico quali filtri sono da aggiornare
SELECT NomeLista FROM Staging.liste_call_da_aggiornare_20180807 WHERE DaAggiornare = 'si' --modificare data

--seleziono gli id dei filtri da aggiornare
SELECT CF.Id From CustomFilters CF INNER JOIN Staging.liste_call_da_aggiornare_20180807 LC ON CF.Name = LC.NomeLista WHERE LC.DaAggiornare = 'si' --modificare data

--uso la query precedente per andare a sostituire l'xml nella colonna 'Query' di CustomFilters
BEGIN TRANSACTION
-- dove il tag "AnnoBilancio" è già presente ne sostituisco il contenuto
UPDATE CustomFilters SET Query = (
	SELECT CAST(REPLACE(CAST(Query as Varchar(MAX)),'<AnnoBilancio>2015;2016</AnnoBilancio>', '<AnnoBilancio>2016;2017</AnnoBilancio>') AS Text)
) 
WHERE Id IN (
	SELECT CF.Id FROM CustomFilters CF INNER JOIN Staging.liste_call_da_aggiornare_20180807 LC ON CF.Name = LC.NomeLista WHERE LC.DaAggiornare = 'si'
)
AND Query like '%AnnoBilancio%'

-- dove il tag "AnnoBilancio" non è presente lo inserisco dopo il tag Nome (si potrebbe inserire dopo qualsiasi altro tag)
UPDATE CustomFilters SET Query = (
	SELECT CAST(REPLACE(CAST(Query as Varchar(MAX)),'</Nome>', '</Nome>    <AnnoBilancio>2016;2017</AnnoBilancio>') AS Text)
) 
WHERE Id IN (
	SELECT CF.Id FROM CustomFilters CF INNER JOIN Staging.liste_call_da_aggiornare_20180807 LC ON CF.Name = LC.NomeLista WHERE LC.DaAggiornare = 'si'
)
AND Query not like '%AnnoBilancio%'

ROLLBACK TRANSACTION --committare la transazione
```

Se qualcosa andasse storto tutti i dati precendentemente contenuti in `CustomFilters` sono recuperabili da `Staging.CustomFilters_20180807`.