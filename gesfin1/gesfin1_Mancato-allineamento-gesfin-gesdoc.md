# Mancato allineamento Gesfin-Gesdoc        
Può capitare che arrivi una segnalazione di assistenza **urgente** direttamente sul canale slack **#nsa-official** relativa alla mancata sincronizzazione tra Gesfin e Gesdoc.        

Il problema è urgente perchè comporta il fermo di alcuni operatori.              

La segnalazione potrebbe riguardare i seguenti malfunzionamenti:       
- Gesfin non prende in carico e non salva le dimensioni      
- In gesfin ho aperto un fascicolo ma non si vede in gesdoc     
- Non si è sincronizzato lo stato di Gesdoc con il nuovo stato impostato in Gesfin         

In questi casi è fondamentale verificare che il servizio **CodicePlastico.RobinHood.ACL**, in esecuzione sul server **192.168.1.146**, sia in esecuzione.           

Aprendo la console del servizio       
       
[[/uploads/590b40d8bf3632f4b3a56d0ef8a9d496/image.png|image]]              

verificare che sia presente il messaggio `The CodicePlastico.RobinHood.ACL service is stopped` oppure che non sia presente lo stack trace di qualche eccezione.         

[[/uploads/1adce7d50994105b542036818d8dec87/image.png|image]]      

In tal caso è sufficiente chiudere la finestra e riavviare il servizio (senza i privilegi di amministratore) lanciando l'eseguibile `D:\Services\CodicePlastico.RobinHood.ACL\CodicePlastico.RobinHood.ACL.exe`