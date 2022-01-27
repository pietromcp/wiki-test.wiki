Dal db mongo di gesdoc (denominato `gesfin`):

- aprire il fascicolo attivo per il quale bisogna resettare la presa in carico (query tramite _id, ricordandosi di impostare l'id uppercase)
 - impostare a `null` la proprietà `Gestore`
 - Se è stato impostato anche il `Gestore metadati` e coincide con l'operatore della presa in carico ==> impostare a `null` il `Gestore metadati`
 - Se è stato impostato anche il `Gestore metadati` ma NON coincide con l'operatore della presa in carico ==> non resettare il `Gestore metadati`