## Procedura per creazione nuova tipologia documento in Gesdoc

Per poter creare una nuova tipologia documento bisogna essere in possesso delle seguenti informazioni:
- Descrizione della nuova tipologia (stringa)
- Presenza o meno di controlli visivi
- Presenza o meno di metadati da gestire
- Gestione esterna o meno

**Per ora** riporto la procedura **solo** in caso in cui la tipologia non richieda di gestire nè controlli visivi nè metadati e che la gestione non sia esterna.

1. db `gesfin`, collection `TipologieDocumento`: identificare l'ultimo id utilizzato
2. db `gesfin`, collection `TipologieDocumento`: inserire un record con questa struttura (andando ad impostare la corretta Descrizione e andando ad impostare come _id il numero successivo a quello individuato al punto precedente)

```
{
    "ControlliVisivi" : [],
    "Descrizione" : "Dettaglio rateizzazioni tributarie",
    "IsExtra" : false,
    "IsKofax" : false,
    "Metadati" : [],
    "_id" : "112"
}
```

3.  db `gesfin`, collection `configTipologieDocumentoGestioneEsterna`: inserire un record con questa struttura (andando ad impostare il corretto _id

```
{
    "_id" : "112",
    "IsEsterno" : false,
    "StatiDocumentoAbilitati" : [],
    "IsImpostaCompletoAttivo" : false
}
``` 

4. Migrator RobinHood: aggiungere una migration che effettui questo script (andando ad impostare il corretto Id e la corretta Description)

```
INSERT INTO [Gesdoc].[DocumentsTypologies] (Id, Description) VALUES (112,'Dettaglio rateizzazioni tributarie')

```

A livello di **documento di collaudo**, basta far verificare agli utenti che se accedono a Gesdoc -> Carica documenti -> identificano un fascicolo -> se nel "typeahead" in fondo alla pagina (chiamato `Documenti da caricare`) digitano la descrizione della nuova tipologia documento, essa compare nell'elenco
