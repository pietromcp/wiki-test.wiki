## Ambiente di TEST        


## Ambiente di PROD 

### Pre-requisiti       
Per poter procedere al rilascio in ambiente di PROD è necessario che 
- NSA abbia confermato che quanto rilasciato in ambiente di TEST è conforme a quanto richiesto. Solitamente l'esito dei test viene comunicato compilando il _documento di collaudo_.
- sia stato concordato con NSA quando effettuare il rilascio perchè comporta un blocco degli operatori. Solitamente lo si effettua durante la pausa pranzo, tra le 13 e le 14. Per concordare quando effettuare il rilascio mandare una mail a Marco Zanaglio proponendo il giorno più opportuno e chiedendo conferma.
- Ricevuta conferma e la disponibilità a procedere nella data proposta, abbiamo il via libera

## TODO list

## Gesfin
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