# Aggiornamento bilanci liste contact
## Intro
La richiesta da parte di NSA di aggiornare la voce "Anni Bilanci" all'interno dei filtri delle liste contact fa riferimento alla sezione
**Calls > Gestione filtri **
----> *selezionare _Azioni > Modifica_ dal menu a tendina di uno dei filtri in elenco* per entrare nella pagina di dettaglio

## Procedimento
NSA invia un file excel come quello in allegato, dove per ogni filtro (indicato per nome) viene specificato se deve essere aggiornato o no.

[LIsteCall-ok (1).xls](/projects/nsa/notebook/raw/Attachments/LIsteCall-ok%20(1).xls) 

Esportare il file in formato .csv utilizzando excel, caricarlo sul server di destinazione (es. nel percorso "D:\")
E lanciare le seguenti query da SQL manager **facendo il backup della tabella `CustomFilters`** e **sostituendo opportunamente le date delle tabelle di staging.**

``` SQL
-- backup tabella CustomFilters attuale
SELECT * INTO Staging.CustomFilters_20180809 FROM CustomFilters --modificare data

-- creo tabella di appoggio per importare csv
CREATE TABLE Staging.liste_call_da_aggiornare_20180809 ( --modificare data
    NomeLista varchar(255),
    Banca varchar(100),
    NumeroAziende int,
    Prodotto varchar(100),
    DataCreazione varchar(10),
    DataAggiornamento varchar(10),
    DaAggiornare varchar(2),
);

-- importo csv
BULK INSERT Staging.liste_call_da_aggiornare_20180809 --modificare data
FROM 'D:\liste_call_da_aggiornare_20180809.csv' --modificare percorso
WITH
    (
        FIRSTROW = 2,
        FIELDTERMINATOR = ';',
        ROWTERMINATOR = '\n'
    )

-- aggiungo colonna nella tabella di staging in cui salvare l'id del filtro + colonna id in caso di necessità di modifica manuale
ALTER TABLE Staging.liste_call_da_aggiornare_20180809 
ADD 
	Id int IDENTITY(1,1),
	FilterId int

--importo gli id dei filtri da aggiornare
BEGIN TRANSACTION 
UPDATE 
	Staging.liste_call_da_aggiornare_20180809 
SET 
	FilterId = CF.Id 
FROM 
	CustomFilters CF 
	LEFT JOIN Staging.liste_call_da_aggiornare_20180809 LC 
	ON CF.[Name] = LC.NomeLista

select * from Staging.liste_call_da_aggiornare_20180809 
--COMMIT TRANSACTION
ROLLBACK TRANSACTION

-- verifico se ci sono entry con NomeLista ripetuto 
SELECT NomeLista, COUNT(*) from Staging.liste_call_da_aggiornare_20180809  GROUP BY NomeLista HAVING COUNT(*) > 1
-- IMPORTANTE: questa verifica è da fare prima di eliminare dalla tabella i filtri che non sono da aggiornare!

--inserisco manualmente il FilterId degli elementi ripetuti cercandoli nella CustomFilters
-- SELECT * FROM CustomFilters WHERE [Name] LIKE '...'
-- SELECT * FROM Staging.liste_call_da_aggiornare_20180809 WHERE NomeLista LIKE '...'

-- BEGIN TRANSACTION
-- UPDATE  Staging.liste_call_da_aggiornare_20180809 SET FilterId = ... WHERE Id = ...
---- COMMIT TRANSACTION
-- ROLLBACK TRANSACTION

-- verifico se ci sono  eventuali record non trovati
SELECT * FROM Staging.liste_call_da_aggiornare_20180809 WHERE FilterId IS NULL

--elimino i filtri che non sono da aggiornare
DELETE FROM Staging.liste_call_da_aggiornare_20180809 WHERE DaAggiornare <> 'si'

--uso la query precedente per andare a sostituire l'xml nella colonna 'Query' di CustomFilters
BEGIN TRANSACTION
-- dove il tag "AnnoBilancio" è già presente ne sostituisco il contenuto
UPDATE CustomFilters SET Query = (
    SELECT CAST(REPLACE(CAST(Query as Varchar(MAX)),'<AnnoBilancio>2015;2016</AnnoBilancio>', '<AnnoBilancio>2016;2017</AnnoBilancio>') AS Text)
) 
WHERE Id IN (
    SELECT FilterId FROM Staging.liste_call_da_aggiornare_20180809 WHERE FilterId IS NOT NULL
)
AND Query like '%AnnoBilancio%'

-- dove il tag "AnnoBilancio" non è presente lo inserisco dopo il tag Nome (si potrebbe inserire dopo qualsiasi altro tag)
UPDATE CustomFilters SET Query = (
    SELECT CAST(REPLACE(CAST(Query as Varchar(MAX)),'</Nome>', '</Nome>    <AnnoBilancio>2016;2017</AnnoBilancio>') AS Text)
) 
WHERE Id IN (
    SELECT FilterId FROM Staging.liste_call_da_aggiornare_20180809 WHERE FilterId IS NOT NULL
)
AND Query not like '%AnnoBilancio%'

-- COMMIT TRANSACTION
ROLLBACK TRANSACTION
```

Se qualcosa andasse storto tutti i dati precendentemente contenuti in `CustomFilters` sono recuperabili da `Staging.CustomFilters_20180809`.