L'eliminazione di un'analisi da un portale GesfinTECH banca richiede:

- Individuazione della banca di riferimento dell'analisi da cancellare (ad oggi sono presenti i portali banca per BVS e per PopSondrio) per poter individuare il db su cui intervenire. Il db Mongo si chiama `boa-{codicebanca}` (es. boa-bvs e boa-popsondrio)

- Individuazione dell'analisi da cancellare tramite le informazioni a disposizione nell'assistenza (tipicamente ragione sociale o codice fiscale dell'azienda di riferimento): interrogare con gli opportuni filtri (es. la ragione sociale = `Company.BusinessName`, il codice fiscale = 'Company.TaxCode') la collection `analysis` (è la collection denormalizzata, quindi ha tutti i riferimenti espliciti per filtrare..contiene anche il riferimento al codice fiscale) per individuare l'id dell'analisi

- Con l'id dell'analisi filtrare la collection `bankRequests` per individuare la risorsa "primaria"

- Cancellare i documenti di Mongo individuati nelle collection `analysis` e `bankRequests` (i due documenti con stessi id)

**ATTENZIONE**
Se l'analisi da eliminare contiene già dei file caricati, allora bisogna procedere con l'eliminazione anche dei documenti dal db Mongo `neptune`.  
Per verificare se l'analisi contiene documenti è necessario valutare la proprietà `HasDocuments` di ogni elemento della `DocumentTemplates`:
- se almeno una `HasDocuments` = `true`, allora l'analisi ha dei file collegati
- se nessuna `HasDocuments` = true, allora non ci sono file collegati

Per eliminare file collegati:
- MongoDB produzione `neptune`
- Estrarre id documenti legati alla richiesta da eliminare con questa query
```
db.getCollection('documents').find({"Value.LinkedResources": {$elemMatch: {Value : "_{IDANALISI}_"}}})
```
- Cancellare i documenti tramite invocazione dell'api delete di neptune ([Neptune Swagger](http://test.neptune.nsa.local/swagger/index.html)) o impostando la proprietà `IsActive` = false per ogni documento ottenuto con la query del punto precedente

### Nota
Potrebbe accadere che filtrando la `bankRequests` vengano visualizzati più documenti. Prima di cancellarli è necessario verificare a quale `bankSubsidiaryCode` è associato l'operatore che chiede la cancellazione, verificando nella tabella `userConfigurations`. Identificata la filiale, cancellare il documento associato al `bankSubsidiaryCode` corretto.