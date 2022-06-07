## Problema
Quando vengono segnalati come `Priority` problemi con il caricamento del menù a tendina o con l'attivazione della pratica, probabilmente è andato in errore il servizio `CodicePlastico.RobinHood.ApiService` 
### Esempio 
Per vedere un esempio di messaggi che possiamo ricevere in caso di errore guardare la issue
[Blocco Gesdoc #3230](https://github.com/CodicePlastico/help-desk/issues/3230)


## Soluzione
Collegarsi al server .106 e controllare se `CodicePlastico.RobinHood.ApiService` è effettivamente crashato. 
Nel caso, chiuderlo e riavviarlo dalla cartella services.
Va avviato come **amministratore **