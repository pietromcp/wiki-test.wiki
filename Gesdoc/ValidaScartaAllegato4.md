# Valida / Scarta Allegato4

Talvolta possono arrivare segnalazioni di documenti di tipo Allegato 4 scartati o validati per errore.
Per risolvere il problema bisogna prima modificare il documento nella collection documentiAllegato4 e poi pubblicare un messaggio su Rabbit.

Verifica la presenza del documento nelle varie collection, tramite lo script:

```
db.getCollection('externalDocuments').find({"_id": "XXX"})
db.getCollection('documents').find({"_id":  "XXX"})
db.getCollection('drafts').find({"_id":  "XXX"})
db.getCollection('draftExternalDocuments').find({"_id": "XXX"})
db.getCollection('documentiAllegato4').find({"_id":  "XXX"})
```

## Valida Allegato 4 
Eseguire il seguente script sul DB Mongo gesfin:
```
db.getCollection('documentiAllegato4').find({"_id": "XXX"}).forEach(d => {
    d.Validato = true;
    d.IsActive = false;
    d.StandBy = false;
    
    db.getCollection('documentiAllegato4').save(d);
});
```

## Scarta Allegato 4
Eseguire il seguente script sul DB Mongo gesfin:
```
db.getCollection('documentiAllegato4').find({"_id": "XXX"}).forEach(d => {
    d.Validato = false;
    d.IsActive = false;
    d.StandBy = false;
    
    db.getCollection('documentiAllegato4').save(d);
});
```

## Pubblicazione messaggio
Pubblicare il seguente messaggio sul gesfin.full/gesfinweb:

```
{

  "headers": {},

  "message": {

    "id": "XXX",

  },

  "messageType": [

    "urn:message:GesFin.Documentation.Messages:DocumentoAllegato4Modificato"

  ]

}
```

Alla pubblicazione del messaggio, un consumer aggiornerà lo stato dei documenti nelle collection di cui sopra.