L'eliminazione di un'analisi da un portale GesfinTECH banca richiede:

- Individuazione della banca di riferimento dell'analisi da cancellare (ad oggi sono presenti i portali banca per BVS e per PopSondrio) per poter individuare il db su cui intervenire. Il db Mongo si chiama `boa-{codicebanca}` (es. boa-bvs e boa-popsondrio)

- Individuazione dell'analisi da cancellare tramite le informazioni a disposizione nell'assistenza (tipicamente ragione sociale o codice fiscale dell'azienda di riferimento): interrogare con gli opportuni filtri (es. la ragione sociale = `Company.BusinessName`, il codice fiscale = 'Company.TaxCode') la collection `analysis` (è la collection denormalizzata, quindi ha tutti i riferimenti espliciti per filtrare..contiene anche il riferimento al codice fiscale) per individuare l'id dell'analisi

- Con l'id dell'analisi filtrare la collection `bankRequests` per individuare la risorsa "primaria"

- Cancellare i documenti di Mongo individuati nelle collection `analysis` e `bankRequests` (i due documenti con stessi id)