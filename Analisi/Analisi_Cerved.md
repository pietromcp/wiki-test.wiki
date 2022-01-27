Cerved e' un ente certificato a cui NSA richiede le visure.
L'interazione attuale e' "manuale": l'operatore di NSA (operatore raccolta documentazione) si collega al loro portale e scarica (a pagamento) visure in modo puntuale.

NSA, lo scorso anno (2018), aveva chiesto la possibilita' di scaricare la documentazione, pilotando il download direttamente da GesDoc.  

Il servizio di Cerved fornisce:
*  il pdf del documento richiesto
*  i metadati relativi al documento

L'interazione con il servizio seguira' il seguente workflow:
*  invocazione del servizio per il download del documento `BasicNote`
*  invocazione del servizio per il download dei metadati del documento `BasicNote`
*  invocazione del servizio per il download del documento `CompanyReport`
*  invocazione del servizio per il download dei metadati del documento `CompanyReport`

Per le societa' di persona i 4 download sono obbligatori. Dato che il costo imputato ad NSA sara' comunque conteggiato come un unico download, si pensa di uniformare lo stesso workflow anche per le altre tipologie di societa'.
I due pdf, nel caso della societa' di persona (o in tutti i casi se si sceglie di uniformare il workflow per tutti le tipologie di societa'), devono essere unificati in un unico documento, con un'unica tipologia.

Scenari da supportare:
*  il workflow si completa correttamente al primo tentativo
*  il download dei pdf (BasicNote/CompanyReport) si concludono correttamente e falliscono i download dei documenti con i metadati il processo si considera completato correttamente. Sara' onere dell'operatore di GesDoc di inserire i metadati manualmente.
*  il download dei pdf (o di uno dei due pdf) fallisce ma l'API di Cerved risponde indicando la possibilita' di riprovare successivamente, bisogna gestire meccanismi di `retry`
*  il download dei pdf (o di uno dei due pdf) fallisce e l'API di Cerved risponde con un errore, deve essere notificato all'operatore che ha richiesto il download l'errore. L'operatore procedera' gestendo il download manualmente.

Il servizio e' autenticato tramite token. Il token va refreshato ogni giorno (scadenza fissa alle 23:59)

Il documento scaricato finira' nella sezione `Verifica scansioni` in modo che l'operatore possa verificare che il documento sia "corretto".

Sara' inoltre necessario fornire un sistema di monitoraggio per dedurre metriche relative all'affidabilita' del servizio Cerved.


