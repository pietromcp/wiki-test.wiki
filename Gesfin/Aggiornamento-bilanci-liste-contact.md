# Aggiornamento anni bilanci liste contact
## Contesto
La richiesta da parte di NSA di aggiornare la voce _Anni Bilanci_ all'interno dei filtri delle liste contact fa riferimento alla sezione _Calls > Gestione filtri_ e in particolare agli _Anni bilanci_ impostati nella pagina di dettaglio di un filtro (selezionare _Azioni > Modifica_ dal menu a tendina di uno dei filtri in elenco)

## Procedimento
NSA invia un file excel come quello in allegato, dove per ogni filtro (indicato per nome) viene specificato se deve essere aggiornato o no.

[LIsteCall-ok (1).xls](/projects/nsa/notebook/raw/Attachments/LIsteCall-ok%20(1).xls) 

Esportare il file in formato .csv utilizzando excel, caricarlo sul server di destinazione (es. nel percorso "D:\")
E lanciare le seguenti query da SQL manager **facendo il backup della tabella `CustomFilters`** e **sostituendo opportunamente le date delle tabelle di staging.**

``` SQL
-- backup tabella CustomFilters attuale
SELECT * INTO Staging.CustomFilters_20180810 FROM CustomFilters --modificare data

-- creo tabella di appoggio per importare csv
CREATE TABLE Staging.ListeCallDaAggiornare_20180810 ( --modificare data
    NomeLista varchar(255),
    Banca varchar(100),
    NumeroAziende int,
    Prodotto varchar(100),
    DataCreazione varchar(10),
    DataAggiornamento varchar(10),
    DaAggiornare varchar(2),
);

-- importo csv
BULK INSERT Staging.liste_call_da_aggiornare_20180810 --modificare data
FROM 'D:\liste_call_da_aggiornare_20180810.csv' --modificare percorso
WITH
    (
        FIRSTROW = 2,
        FIELDTERMINATOR = ';',
        ROWTERMINATOR = '\n'
    )

-- aggiungo colonna nella tabella di staging in cui salvare l'id del filtro + colonna id in caso di necessità di modifica manuale
ALTER TABLE ListeCallDaAggiornare_20180810
ADD 
	FilterId int

--importo gli id dei filtri da aggiornare
BEGIN TRANSACTION 
UPDATE 
    Staging.ListeCallDaAggiornare_20180810 
SET 
    FilterId = CF.Id 
FROM 
    CustomFilters CF 
    LEFT JOIN Staging.ListeCallDaAggiornare_20180810  LC 
    ON CF.[Name] = LC.NomeLista and lc.datacreazione = CONVERT(varchar(10),CONVERT(date, cf.creationdate, 106), 103)

select * from Staging.ListeCallDaAggiornare_20180810 
--COMMIT TRANSACTION
ROLLBACK TRANSACTION

-- verifico se ci sono  eventuali record non trovati
SELECT * FROM Staging.ListeCallDaAggiornare_20180810 WHERE FilterId IS NULL

--verifico i filtri con riferimento agli annibilancio nella query e salvo l'informazione nella tabella di staging
ALTER TABLE Staging.ListeCallDaAggiornare_20180810
ADD 
   hasAnnoBilancioInQuery bit

BEGIN TRANSACTION
UPDATE Staging.ListeCallDaAggiornare_20180810 
SET hasAnnoBilancioInQuery = case
			when cf.query like '%AnnoBilancio%' then 1
			else 0
			end 
FROM Staging.ListeCallDaAggiornare_20180810 lc
INNER JOIN CustomFilters cf ON cf.id = lc.filterid

--COMMIT TRANSACTION

--verifico quanti filtri dovranno essere aggiornati (senza check con NSA: aggiornare i filtri con indicazione daaggiornare = sì e con filtro su annibilancio già presente)
SELECT * 
FROM Staging.ListeCallDaAggiornare_20180810
WHERE daaggiornare = 'SI' AND hasAnnoBilancioInQuery = 1

--NB: PER I FILTRI CON DAAGGIORNARE = 1 E HASANNOBILANCIOINQUERY = 0 INVIARE ESTRAZIONE AD NSA E CHIEDERE CONFERMA A PROCEDERE

--uso la query precedente per andare a sostituire l'xml nella colonna 'Query' di CustomFilters (sostituendo opportunamente gli anni bilancio)

BEGIN TRANSACTION
UPDATE CF SET Query = 
    CAST(REPLACE(CAST(CF.Query as Varchar(MAX)),'<AnnoBilancio>2015;2016</AnnoBilancio>', '<AnnoBilancio>2016;2017</AnnoBilancio>') AS Text)
FROM customfilters CF
INNER JOIN Staging.ListeCallDaAggiornare_20180810 LC on CF.id = LC.filterid
WHERE lc.daaggiornare = 'si' and hasAnnoBilancioInQuery = 1
--commit transaction


-- dove il tag "AnnoBilancio" non è presente lo inserisco dopo il tag Nome (si potrebbe inserire dopo qualsiasi altro tag) e adeguare opportunamente gli anni bilancio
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