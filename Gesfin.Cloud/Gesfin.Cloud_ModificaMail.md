Se ci sono errori nel salvataggio della mail di Gesfin.Cloud, molto probabilmente c'è un errore nel salvataggio del codice fiscale dell'azienda.


Script da eseguire sul db mongo **boa**:

`db.getCollection('userConfigurations').find({"Value.Companies" : /codicefiscale/})`

Il risultato sarà un documento in cui il codice fiscale dell'azienda ha uno spazio in più all'inizio o alla fine. Eliminare lo spazio e salvare.