 - Condizione "necessaria": ricordare, se non già fatto, a Fabrizio di eliminare il fascicolo da Gesfin1 e controllare che tale operazione si sia conclusa correttamente
 
Quindi procedere in Gesdoc (db `gesfin`) ad eliminare:

 - `db.getCollection('placeholders').find({LinkedResources: {$elemMatch: {Type: "CompanyFile", Value: "XXX"}}})`
 - `db.getCollection('drafts').find({LinkedResources: {$elemMatch: {Type: "CompanyFile", Value: "XXX"}}})`
 - `db.getCollection('documents').find({LinkedResources: {$elemMatch: {Type: "CompanyFile", Value: "XXX"}}})`
 - `db.getCollection('statisticheFascicoliAttivi').find({_id: "XXX"})`
 - `db.getCollection('fascicoliAttivi').find({_id: "XXX"})`

Quindi procedere in Gesdoc cache (db `gesfin_cache`) ad eliminare:

 - `db.getCollection('Fascicoli').find({_id: "XXX"})`

Infine, andare a liberare eventuale posizione occupata in archivio da tale fascicolo

 - `db.getCollection('posizioniDocumentazioneArchivio').find({"LinkedResource.Value": "239E7426-A63E-43D5-99AA-A87B00B25B25"})` --> *aggiornare* tale record, impostando LinkedResouce = null e Stato = "Disponibile"

E rimuovere eventuale eccezione archiviazione impostata per tale fascicolo:
 - `db.getCollection('eccezioniDocumentazioneArchivio').find({"LinkedResource.Value": "XXX"})` --> rimuovere eventuale record

ATTENZIONE: i documenti potrebbero essere caricati su piu' fascicoli, quindi prima di eliminarli verificare che tra i linkedResources non ci siano altri fascicoli. Se dovesse esserci il riferimento ad altri fascicoli, eliminare solo l'elemento dei linkedResources collegato al fascicolo in oggetto.