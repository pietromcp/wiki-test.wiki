## Contesto
La gestione di tipologie documenti e documenti dovrà essere in carico al contesto [Neptune](https://github.com/CodicePlastico/neptune).    
L'obiettivo è (a tendere) di avere un unico owner dei documenti, andando ad eliminare le diverse gestioni di Gesdoc, Gesfin, applicativo ufficio analisi, etc..
La transizione non sarà immediata e verrà completata per step successivi.

Lo step 0 si è concretizzato con i seguenti passaggi: 
*  configurazione di tutte le tipologie documento (sia quelle attualmente presenti in Gesfin sia quelle presenti in Gesdoc) in Neptune. 

*  aggiunta del rispettivo codice Neptune nel modello della tipologia documento Gesdoc;

*  creazione e configurazione della tabella `Neptune.DocumentsTypologiesMap` per mappare gli id delle tipologie documento gesfin con il rispettivo codice Neptune. (Fino a che in Gesfin saranno gestite le tipologie documento, bisognerà inserire in questa tabella un nuovo record per ogni nuova tipologia configurata)

La configurazione di una nuova tipologia documento (sia che venga chiesta per Gesfin sia che venga richiesta per Gesdoc) dovrà quindi tenere in considerazione anche la presenza del progetto Neptune.      
**La creazione della tipologia in Neptune è il primo step da eseguire per configurare una nuova tipologia documento!**

## Passo preliminare
- Se non esistente, creare la nuova tipologi documento in Neptune (vedi sotto)
- Se viene richiesto che la tipologia documento sia disponibile in Gesfin, censirla in Gesfin (vedi sotto)
- Se viene richiesto che la tipologia documento sia disponibile in Gesdoc, censirla in Gesdoc (vedi sotto)
- Se viene richiesto che la tipologia documento sia disponibile in entrambi i sistemi, eseguire entrambi i passi
- Se viene richiesto che la tipologia documento, già censita e disponibile in un sistema, sia disponibile anche nell'altro sistema, procedere con l'**aggiornamento dei contesti della tipologia neptune** e con il **censimento della tipologia nel sistema mancante**

## Procedura per creazione nuova tipologia documento in Neptune

Il progetto mette a disposizione l'api POST `/api/v1/templates` per la creazione di nuove tipologie documento.      
Il body è composto da descrizione e codice; con la modifica che introduce la issue 4876 (https://gitlab.com/codiceplastico/NsaGroup/backlog-nsa/-/issues/4876), è stato aggiunto un ulteriore parametro, `Contexts`, di tipo array, da valorizzare di default con la stringa "NSA". Attualmente solo per una tipologia documento (contratto ala, oggetto della issue 4876) è stato impostato il contesto "ALA".

**Nota**: con le modifiche introdotte per integrazione motore liste documenti DPA, per le sole tipologie documento Neptune che vengono configurate anche in Gesdoc, bisogna aggiungere tra i contesti (oltre ad NSA) anche "Gesdoc". Quindi

```
{
   "code": "All4",
   "description": "Allegato 4",
   "contexts" : [
    "NSA", "Gesdoc" <---- se la tipologia Neptune va aggiunta anche in Gesdoc
  ]
}
```


```
{
   "code": "All4",
   "description": "Allegato 4",
   "contexts" : [
    "NSA" <---- se la tipologia Neptune **non** va aggiunta anche in Gesdoc
  ]
}
```

La descrizione è fornita da Nsa; il codice deve essere composto in modo che sia univoco e richiami la descrizione della tipologia.

**Nota bene:** in ambiente di test eseguire la POST (o la PATCH qualora fosse necessario aggiornamento dei contesti), poi riportare nel tag deploy il json della tipologia creata; per il rilascio in produzione **COPIARE** il json manualmente nella collection di produzione; in questo modo manterremo uniformità tra gli id di test di produzione.

## Procedura per configurazione nuova tipologia documento in Gesdoc

Per poter creare una nuova tipologia documento bisogna essere in possesso delle seguenti informazioni:
- Descrizione della nuova tipologia (stringa)
- Presenza o meno di controlli visivi
- Presenza o meno di metadati da gestire
- Gestione esterna o meno
- Codice della nuova tipologia configurata in Neptune 
- Contesti di utilizzo della nuova tipologia documento: con la modifica che introduce la issue 4876 (https://gitlab.com/codiceplastico/NsaGroup/backlog-nsa/-/issues/4876), è stato aggiunto un ulteriore parametro, `Contesti`, di tipo array, da valorizzare di default con la stringa "NSA". Attualmente solo per una tipologia documento (`Contratto Ala`, oggetto della issue 4876) è stato impostato il contesto "ALA".

**Per ora** riporto la procedura **solo** in caso in cui la tipologia non richieda di gestire nè controlli visivi nè metadati e che la gestione non sia esterna.

1. db `gesfin`, collection `TipologieDocumento`: identificare l'ultimo id utilizzato andando a interrogare il db `gesfin` con la seguente query:
`db.getCollection('TipologieDocumento').find({}).sort({_id:1})`
Attenzione: il campo `_id` é di tipo string quindi i record verranno ordinati "per cifra". 

2. db `gesfin`, collection `TipologieDocumento`: inserire un record con questa struttura (andando ad impostare la corretta Descrizione e andando ad impostare come _id il numero successivo a quello individuato al punto precedente)

```
{
    "ControlliVisivi" : [],
    "Descrizione" : "Dettaglio rateizzazioni tributarie",
    "Codice" : "DettRateiTrib",
    "IsExtra" : false,
    "IsKofax" : false,
    "Metadati" : [],
    "Contesti" : [ 
        "NSA"
    ]
    "_id" : "112"
}
```

3.  db `gesfin`, collection `configTipologieDocumentoGestioneEsterna`: inserire un record con questa struttura (andando ad impostare il corretto _id)

```
{
    "_id" : "112",
    "IsEsterno" : false,
    "StatiDocumentoAbilitati" : [],
    "IsImpostaCompletoAttivo" : false
}
``` 

4. Migrator RobinHood: aggiungere una migration che effettui questo script (andando ad impostare il corretto Id, la corretta Description)

```
INSERT INTO [Gesdoc].[DocumentsTypologies] (Id, Description) VALUES (112,'Dettaglio rateizzazioni tributarie')

```

A livello di **documento di collaudo**, basta far verificare agli utenti che se accedono a Gesdoc -> Carica documenti -> identificano un fascicolo -> se nel "typeahead" in fondo alla pagina (chiamato `Documenti da caricare`) digitano la descrizione della nuova tipologia documento, essa compare nell'elenco

## Procedura per configurazione nuova tipologia documento in Gesfin

- Migrator RobinHood: inserire nuova tipologia documento (recuperare il primo id intero disponibile), specificando id intero identificato e la descrizione della tipologia impostata in Neptune

`INSERT INTO [dbo].[AttachmentFileTypes] VALUES (52, 'Visius Cerved');`

- RobinHood.Web: censire questa nuova tipologia anche nell'enumeration `AttachmentFileTypes`, specificando anche in questo caso l'id impostato al punto precedente e la descrizione impostata in Neptune

- Migrator RobinHood: impostare una nuova riga di mapping tra la tipologia RobinHood e la corrispondente tipologia Neptune, specificando l'id "sql" impostato al primo punto e il **CODICE** della tipologia impostata in Neptune

`INSERT INTO [Neptune].[DocumentsTypologiesMap] VALUES (52, 'VisiusCerved');`

- Infine, la possibilità per gli utenti di poter allegare al fascicolo un documento di una determinata tipologia documento è specificato nel `CompanyDossierController` (RobinHood.Web), nel metodo di `AddFile`, in cui (brutto!!) vengono elencati gli id delle tipologie che è possibile aggiungere; quindi:
  - se (come è di default) viene richiesto che la nuova tipologia sia disponibile per poter aggiungere nuovi file, va aggiunto l'id a questa lista
  - se la richiesta fosse invece di far si che una determinata tipologia non sia più disponibile per l'aggiunta, va SOLO eliminato id da questa lista

A livello di **documento di collaudo**, basta far verificare l'ultimo punto:
- se è stato chiesto che la nuova tipologia sia disponibile: far verificre che essa compaia nel menu a tendina di aggiunta nuovo allegato nella pagina di dettaglio fascicolo, più far provare a caricare un nuovo file di questa tipologia e verificre che il caricmento e la visualizzione nella tabella allegati vada a buon fine
- se è stato richiesto che la tipologia non sia più disponibile per l'aggiunta, far verificare che essa non compaia più nel menu a tendina di aggiunta nuovo allegato nella pagina di dettaglio fascicolo