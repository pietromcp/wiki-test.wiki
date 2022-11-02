## Ambiente di TEST        
TODO


## Ambiente di PROD 

### Pre-requisiti       
Per poter procedere al rilascio in ambiente di PROD è necessario che 
- NSA abbia confermato che quanto rilasciato in ambiente di TEST è conforme a quanto richiesto. Solitamente l'esito dei test viene comunicato compilando il _documento di collaudo_.
- sia stato concordato con NSA quando effettuare il rilascio perchè comporta un blocco degli operatori. Solitamente lo si effettua durante la pausa pranzo, tra le 13 e le 14. Per concordare quando effettuare il rilascio mandare una mail a Marco Zanaglio proponendo il giorno più opportuno e chiedendo conferma.
- Ricevuta conferma e la disponibilità a procedere nella data proposta, abbiamo il via libera

### TODO list

#### Gesfin
1.  Copiare il file zip presente dal desktop del server di TEST (192.168.1.178) al desktop dei server di PROD (192.168.1.106 e 192.168.1.146)
2.  Accedere 192.168.1.106 
3.  Stoppare il sito **RobinHood** in IIS     
4.  Posizionarsi nella cartella **C:\inetpub\wwwroot**
5.  Cancellare la cartella **RobinHood.Web - Copy**
6.  Eseguire un Copia-Incolla della cartella **RobinHood.Web** per avere un backup
7.  Estrarre l'archivio zip contenente i file del rilascio sul desktop
8.  Verificare che la cartella unzippata non contenga il file Web.config: in caso affermativo, cancellarlo
9.  Copiare il contenuto della cartella unzippata in **C:\inetpub\wwwroot\RobinHood.Web** sovrascrivendo i file presenti
10. Sul desktop del server è presente il link **file temporanei IIS**: aprire il link e cancellare tutte le cartelle dei file temporanei presenti. Una cartella si cancellerà, probabilmente l'altra no: è normale.
11. Riavviare il sito **RobinHood** in IIS     
12. Verificare che il sito risponda 
13. Accedere 192.168.1.146
14. Seguire i passi dal 3 al 12       

#### Migrator
1. Aprire in locale il progetto **Robinhood.Database**
2. Pullare l'ultima versione del branch **test** 
3. All'interno del file **App.config** del progetto **CodicePlastico.Robinhood.DatabaseMigrator** decommentare la stringa di connessione al DB di PROD (`<!--<add name="RobinHood" connectionString="server=PRODSQLROBINHOOD.NSA.LOCAL;database=RobinHood;user id=migrator;password=<PASSWORD>" />-->`) 
4. Accertarsi di non avere lanciato in precedenza il Migrator per fare il revert ad una versione precedente. Per fare questo controllo, aprire le **Proprietà** del progetto **CodicePlastico.Robinhood.DatabaseMigrator** e verificare che nella sezione **Debug** il campo per i parametri da riga di comando sia vuoto          
[[/uploads/cff59644f2818cce4f30eae05032509b/image.png|image]]
5. Premere F5 per eseguire la migrazione
6. Verificare che nei messaggi in console venga comunicato che è stata rilasciata la migrazione identificata dal numero di migrazione atteso

#### DB Dei report
TODO

#### Attività di chiusura
1. Spostare in **Completed**/**Closed** tutte le card degli specifici repository referenziate nelle card di backlog ed al termine anche le stesse card della board _backlog-nsa_ coinvolte nel rilascio
2. Posizionarsi sul branch **test** del repository **robinhood** ed pullare
3. Posizionarsi sul branch **master** del repository **robinhood** ed pullare
4. Mergiare il branch **test** in **master** col comando `git merge test`
5. Pushare master col comando `git push origin master`
5. Aggiungere tag al branch **master** secondo la seguente nomenclatura
    - **web_prod_yyyyMMDD** se è stato rilasciato **Robinhood.Web**
    - **migrator_M<NUMERO_MIGRAZIONE>_prod_yyyyMMDD** se è stato rilasciato **Robinhood.Migrator**, dove <NUMERO_MIGRAZIONE> corrisponde all'ultima migrazione rilasciata.