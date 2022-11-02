Esempi di richieste che coinvolgono la posizione archivio che viene impostata in GesDoc.
Le query riportate sono da eseguire sul database denominato `GesFin`
Il parametro **XXX** è l'id del fascicolo, **IN MAIUSCOLO**

**Dato un fascicolo togliere l'assegnazione all'interno dell’archivio 01.A.13 e inserire “ARCHIVIAZIONE NON PREVISTA”**
L'operatore ha "richiesto" da UI una posizione in archivio per il dato fascicolo. Non ha quindi spuntato l'opzione di "archiviazione non prevista". Poi si rende conto di aver sbagliato o comunque cambia idea, quindi si rivolge a noi per rimuovere la posizione assegnata a tale fascicolo e spuntare l'opzione di "archiviazione non prevista".

 - `db.getCollection('posizioniDocumentazioneArchivio').find({"LinkedResource.Value": "XXX"})` e andare in **modifica** del record ritornato, andando ad impostare: 
   - la proprietà `Stato` a `"Disponibile"`
   - la proprietà `LinkedResource` a `null`
 - inserire un nuovo record nella collection `EccezioniDocumentazioneArchivio` (copiarne uno esistente), specificando l'id del fascicolo, la data inserimento corrente e l'account dell'operatore. NB: se si inserisce da Robo3T il record, esso assegnerà di default un ObjectId come _id. Mentre questa collection vuole una stringa come _id. Quello che faccio io (Vale) è: faccio creare a Robo3T il record, lo reperisco nuovamente, mi copio la stringa contenuta dentro l'ObjectId, creo un nuovo record specificando come _id questa stringa, salvo e poi vado ad eliminare il primo record che ha come _id un ObjectId.

**Dato un fascicolo, assegnare una posizione in archivio**
Tipicamente se chiedono di assegnare una posizione in archivio per un dato fascicolo, vuol dire che tramite la UI hanno erroneamente impostato l'archiviazione non prevista per tale fascicolo. Si rendono conto di aver sbagliato o comunque hanno cambiato idea, quindi si rivolgono a noi per rimuovere questa impostazione di "archiviazione non prevista" e chiedono l'impostazione di una posizione in archivio.

 - Eseguire query `db.getCollection('eccezioniDocumentazioneArchivio').find({"LinkedResource.Value": "XXX"})` e andare ad **eliminare** il record ritornato
 - Eseguire query `db.getCollection('posizioniDocumentazioneArchivio').find({"Stato":"Disponibile"}).sort({_id: 1})` e andare in **modifica** del **primo** record, andando ad impostare: 
   - la proprietà `Stato` a `"Occupata"`
   - la proprietà `LinkedResource` a `{
        "Type" : "CompanyFile",
        "Value" : "XXX"
    }`
 - Rispondere a Fabrizio riportando il numero di posizione assegnata (proprietà "_id" del record di mongo editato)
