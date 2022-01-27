Per estrarre l'elenco dei clienti e fornitori dalla sezione Aggiornamento Pregresso Metadati bisogna eseguire la seguente query sul db mongo **gesfin**:

```
// La query viene effettuata ricercando tutti i documenti senza metadati e di tipologia 13 (Elenco clienti/fornitori)
var docsCursor = db.getCollection('documents').find({"Metadati" : { $size: 0 }, "Template._id": "13"}, { "LinkedResources": 1, "DataArrivo": 1, "Stato": 1, "Images": 1});

var docs = docsCursor.toArray();

docs.forEach(
    (doc, i) => {
        if (i == 0) {
            print("CF;Stato;Data Arrivo;Numero pagine");
        }
        var cf = doc.LinkedResources.filter(lr => lr.Type == "Company")[0].Value;
        var d = new Date(doc.DataArrivo); 
        var stringDate = d.getFullYear() + "-" + ("0"+(d.getMonth()+1)).slice(-2) + "-" + ("0" + d.getDate()).slice(-2) + " " + ("0" + d.getHours()).slice(-2) + ":" + ("0" + d.getMinutes()).slice(-2) + ":" + ("0" + d.getSeconds()).slice(-2);
        var numeroPagine = doc.Images ? doc.Images.length : null;
        print(cf + ";" + doc.Stato + ";" + stringDate + ";" + numeroPagine);
    });

```

Il risultato della console di output dovrà essere copiato in un nuovo file di testo da rinominare in:
Export_Aggiornamento_Pregresso_Metadati_{{yyyyMMdd}}.csv che sarà poi caricato nella issue di BL.