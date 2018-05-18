 - Condizione "necessaria": ricordare, se non già fatto, a Fabrizio di eliminare il fascicolo da Gesfin1 e controllare che tale operazione si sia conclusa correttamente

ATTENZIONE: possono verificarsi due scenari in cui Fabrizio si trova ad eliminare un fascicolo:
- è stato creato per errore
- è frutto di un cambio consulente a fascicolo. Attualmente sul cambio consulente, viene clonato il fascicolo e le sue dipendenze, viene assegnato il nuovo consulente e il vecchio fascicolo viene eliminato. È molto importante capire in che scenario siamo.

**Nel primo scenario seguiremo i passi sotto indicati (quindi andremo ad eliminare tutto ciò che è presente in Gesdoc relativo al fascicolo). Nel secondo scenario dovremo chiedere a Fabrizio qual è l'id fascicolo nuovo e dovremo aggiornare tutte le entità (che nel primo scenario vengono eliminate) con il nuovo idFascicolo (nel db mongo Gesfin). Mentre invece il record nella cache va sempre eliminato, perchè il nuovo fascicolo arriverà in automatico con ACL.**

**ATTENZIONE**: i documenti (vedi sotto) potrebbero essere caricati su piu' fascicoli, quindi prima di eliminarli verificare che tra i linkedResources non ci siano altri fascicoli. Se dovesse esserci il riferimento ad altri fascicoli, eliminare solo l'elemento dei linkedResources collegato al fascicolo in oggetto. 

Quindi procedere in Gesdoc (db `gesfin`) ad eliminare:

 - `db.getCollection('placeholders').find({LinkedResources: {$elemMatch: {Type: "CompanyFile", Value: "XXX"}}})`
 - `db.getCollection('drafts').find({LinkedResources: {$elemMatch: {Type: "CompanyFile", Value: "XXX"}}})`
 - `db.getCollection('documents').find({LinkedResources: {$elemMatch: {Type: "CompanyFile", Value: "XXX"}}})`
 - `db.getCollection('statisticheFascicoliAttivi').find({_id: "XXX"})`
 - `db.getCollection('fascicoliAttivi').find({_id: "XXX"})`

Quindi procedere in Gesdoc cache (db `gesfin_cache`) ad eliminare:

 - `db.getCollection('Fascicoli').find({_id: "XXX"})`

Infine, andare a liberare eventuale posizione occupata in archivio da tale fascicolo (db `gesfin`)

 - `db.getCollection('posizioniDocumentazioneArchivio').find({"LinkedResource.Value": "XXX"})` --> *aggiornare* tale record, impostando LinkedResouce = null e Stato = "Disponibile"

E rimuovere eventuale eccezione archiviazione impostata per tale fascicolo  (db `gesfin`):
 - `db.getCollection('eccezioniDocumentazioneArchivio').find({"LinkedResource.Value": "XXX"})` --> rimuovere eventuale record

