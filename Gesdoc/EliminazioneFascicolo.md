**Condizioni "necessarie"**: 
 - ricordare, se non già fatto, a Fabrizio di eliminare il fascicolo da Gesfin1 e controllare che tale operazione si sia conclusa correttamente. 
 - essere in possesso dell'idFascicolo eliminato

Nei passi sotto indicati andremo ad eliminare tutto ciò che è presente in Gesdoc relativo al fascicolo indicato.

Effettuare nel db **`gesfin`** le seguenti query ed eseguire ciò che viene indicato a lato:

 - `db.getCollection('placeholders').find({LinkedResources: {$elemMatch: {Type: "CompanyFile", Value: "XXX"}}})`   --> se nei linkedResources è presente solo il nostro companyFile, allora rimuovere il record intero, altrimenti andare in modifica del record e rimuovere solamente il riferimento al nostro fascicolo.

 - `db.getCollection('drafts').find({LinkedResources: {$elemMatch: {Type: "CompanyFile", Value: "XXX"}}})` --> se nei linkedResources è presente solo il nostro companyFile, allora rimuovere il record intero, altrimenti andare in modifica del record e rimuovere solamente il riferimento al nostro fascicolo.

 - `db.getCollection('documents').find({LinkedResources: {$elemMatch: {Type: "CompanyFile", Value: "XXX"}}})`
 --> se nei linkedResources è presente solo il nostro companyFile, allora rimuovere il record intero, altrimenti andare in modifica del record e rimuovere solamente il riferimento al nostro fascicolo.

 - `db.getCollection('statisticheFascicoliAttivi').find({_id: "XXX"})` --> eliminare eventuale record ritornato

 - `db.getCollection('fascicoliAttivi').find({_id: "XXX"})` --> eliminare eventuale record ritornato

 - `db.getCollection('posizioniDocumentazioneArchivio').find({"LinkedResource.Value": "XXX"})` --> se viene ritornato un record, andare in edit ed impostare `LinkedResouce = null` e `Stato = "Disponibile"`. In questo modo stiamo andando a liberare l'eventuale posizione occupata in archivio da tale fascicolo.

 - `db.getCollection('eccezioniDocumentazioneArchivio').find({"LinkedResource.Value": "XXX"})` --> eliminare eventuale record ritornato. In questo modo stiamo rimuovendo un'eventuale "eccezione archiviazione" impostata per tale fascicolo.


Effettuare nel db **`gesfin_cache`** la seguente query ed **eliminare** il record che si ottiene dalla query seguente:

 - `db.getCollection('Fascicoli').find({_id: "XXX"})`