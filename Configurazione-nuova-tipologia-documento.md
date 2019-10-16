## Procedura per creazione nuova tipologia documento in Gesdoc

Per poter creare una nuova tipologia documento bisogna essere in possesso delle seguenti informazioni:
- Descrizione della nuova tipologia (stringa)
- Presenza o meno di controlli visivi
- Presenza o meno di metadati da gestire

Per ora riporto la procedura **solo** in caso in cui la tipologia non richieda di gestire nè controlli visivi nè metadati

- db `gesfin`, collection `TipologieDocumento`: identificare l'ultimo id utilizzato
- db `gesfin`, collection `TipologieDocumento`: inserire un record con questa struttura

```
{
    "ControlliVisivi" : [],
    "Descrizione" : "**DESCRIZIONE TIPOLOGIA DOCUMENTO**",
    "IsExtra" : false,
    "IsKofax" : false,
    "Metadati" : [],
    "_id" : "112"
}
```

