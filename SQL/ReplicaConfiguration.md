*  In ambiente di **produzione** sono state configurate due istanze di SQL Server, rispettivamente sui server:
   -  `PRODSQL01` (IP: 192.168.1.145)
   -  `PRODSQL02`
*  Per entrambe le istanze è stata configurata la feature `Always On` che permette di replicare in automatico le modifiche eseguite su un db primario nel/i db secondario/i.
*  È stato scelto di rendere l'istanza sul server `PRODSQL01` primaria perchè l'hardware del server `PRODSQL01` è migliore rispetto al server `PRODSQL02`
*  Vi sono due modalità differenti di replicare le modifiche:
   -  `sincrona`: la modifica viene scritta nel transaction log del db primario, viene applicata nel db primario, viene "spostata" nel transaction log del db secondario, viene applicata sul db secondario, viene dato l'"ack" (= modifica completata) a chi ha eseguito la modifica sul db primario. Possiamo assimilare questa modalità all'esecuzione di una transazione: la scrittura sul db primario viene ritenuta completata quando viene eseguita anche sul db secondario. **Pro**: i due db sono sempre allineati, anche se il primario dovesse cadere. **Contro**: il tempo complessivo di scrittura nel db primario dipende sia dalla velocità del db primario che dalla velocità (nel nostro caso inferiore) del db secondario, che fa da collo di bottiglia. Questo contro ci ha portato a scartare questa opzione per l'utilizzo in NSA.
   -  `asincrona`: 