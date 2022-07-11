**Breve contesto**
- Lato Gesfin1 è presenta una procedura per eliminare un fascicolo e tutto ciò che è ad esso collegato. Questa procedura andrebbe comunque aggiornata perchè nel tempo abbiamo aggiunto tante relazioni con il fascicolo ma non abbiamo tenuto aggiornata la procedura. Ad ogni modo, quando tale procedura gira, alla fine viene eliminata una riga di CompanyFiles. Essendo stato rilasciato il nuovo ACL dei fascicolo, a fronte dell'eliminazione della riga di CF il change tracking rileva la modifica e butta fuori un messaggio di CompanyFileModified in cui specifica il tipo operazione "eliminato". Questo messaggio viene correttamente preso in gesdoc ma attualmente l'eliminazione non viene effettuata perchè nel messaggio l'id è lower case mentre in gesdoc uppercase, quindi fa un query di delete nella cache ma non trova nulla da eliminare.  Ecco perchè le delete sia nel db della cache che nel db normale vanno gestite da noi manualmente, quando Fabrizio ci dà conferma che il fascicolo è stato da lui correttamente eliminato in Gesfin1.
- Nota: quando si avrà tempo bisognerà intervenire nel Gesdoc.Integration: 1) eliminazione dalla cache si risolve impostando "id.ToUpperCase()", 2) tutte le altre eliminazioni che ora facciamo manualmente (vedi query sotto) andranno effettuate lato codice. In questo modo le eliminazioni da Gesfin1 a Gesdoc si propagheranno automaticamente e questa assistenza non sarà più necessaria!

***

**PROCEDIMENTO**
1. recuperare il `CompanyFileId` del fascicolo da eliminare
2. lanciare la Store Procedure `[dbo].[DeleteCompanyFile]` sul SQL di produzione passando come parametro l'id trovato nel punto precedente
3. verificare che il fascicolo sia stato correttamente eliminato
4. seguire i passaggi sotto

Nei passi sotto indicati andremo ad eliminare tutto ciò che è presente in Gesdoc relativo al fascicolo indicato.

Effettuare nel db **`gesfin`** le seguenti query ed eseguire ciò che viene indicato a lato (**N.B. Nelle query che seguono l'id del fascicolo deve essere in upper case**):

 - `db.getCollection('placeholders').find({LinkedResources: {$elemMatch: {Type: "CompanyFile", Value: "XXX"}}})`   --> se nei linkedResources è presente solo il nostro companyFile, allora rimuovere il record intero, altrimenti andare in modifica del record e rimuovere solamente il riferimento al nostro fascicolo.

 - `db.getCollection('drafts').find({LinkedResources: {$elemMatch: {Type: "CompanyFile", Value: "XXX"}}})` --> se nei linkedResources è presente solo il nostro companyFile, allora rimuovere il record intero, altrimenti andare in modifica del record e rimuovere solamente il riferimento al nostro fascicolo.

 - `db.getCollection('documents').find({LinkedResources: {$elemMatch: {Type: "CompanyFile", Value: "XXX"}}})`
 --> se nei linkedResources è presente solo il nostro companyFile, allora rimuovere il record intero, altrimenti andare in modifica del record e rimuovere solamente il riferimento al nostro fascicolo.

 - `db.getCollection('statisticheFascicoliAttivi').find({_id: "XXX"})` --> eliminare eventuale record ritornato

 - `db.getCollection('fascicoliAttivi').find({_id: "XXX"})` --> eliminare eventuale record ritornato

 - `db.getCollection('posizioniDocumentazioneArchivio').find({"LinkedResource.Value": "XXX"})` --> se viene ritornato un record, andare in edit ed impostare `LinkedResouce = null` e `Stato = "Disponibile"`. In questo modo stiamo andando a liberare l'eventuale posizione occupata in archivio da tale fascicolo.

 - `db.getCollection('eccezioniDocumentazioneArchivio').find({"LinkedResource.Value": "XXX"})` --> eliminare eventuale record ritornato. In questo modo stiamo rimuovendo un'eventuale "eccezione archiviazione" impostata per tale fascicolo.

 - `db.getCollection('draftExternalDocuments').find({"LinkedResources.Value":"XXX"})` --> se nei linkedResources è presente solo il nostro companyFile, allora rimuovere il record intero, altrimenti andare in modifica del record e rimuovere solamente il riferimento al nostro fascicolo.

 - `db.getCollection('externalDocuments').find({"LinkedResources.Value":"XXX"})` --> se nei linkedResources è presente solo il nostro companyFile, allora rimuovere il record intero, altrimenti andare in modifica del record e rimuovere solamente il riferimento al nostro fascicolo.
  

Effettuare nel db **`gesfin_cache`** la seguente query ed **eliminare** il record che si ottiene dalla query seguente:

 - `db.getCollection('Fascicoli').find({_id: "XXX"})`