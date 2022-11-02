*  In ambiente di **produzione** sono state configurate due istanze di SQL Server, rispettivamente sui server:
   -  `PRODSQL01` (IP: 192.168.1.145)
   -  `PRODSQL02` (IP: 192.168.201.138)
*  Per entrambe le istanze è stata configurata la feature `Always On` che permette di replicare in automatico le modifiche eseguite su un db primario nel/i db secondario/i.
*  È stato scelto di rendere l'istanza sul server `PRODSQL01` primaria perchè l'hardware del server `PRODSQL01` è migliore rispetto al server `PRODSQL02`
*  Vi sono due modalità differenti di replicare le modifiche:
   -  `sincrona`: la modifica viene scritta nel transaction log del db primario, viene applicata nel db primario, viene "spostata" nel transaction log del db secondario, viene applicata sul db secondario, viene dato l'"ack" (= modifica completata) a chi ha eseguito la modifica sul db primario. Possiamo assimilare questa modalità all'esecuzione di una transazione: la scrittura sul db primario viene ritenuta completata quando viene eseguita anche sul db secondario. **Pro**: i due db sono sempre allineati, anche se il primario dovesse cadere. **Contro**: il tempo complessivo di scrittura nel db primario dipende sia dalla velocità del db primario che dalla velocità (nel nostro caso inferiore) del db secondario, che fa da collo di bottiglia. Questo contro ci ha portato a scartare questa opzione per l'utilizzo in NSA.
   -  `asincrona`: la modifica viene scritta nel transaction log del db primario, viene applicata nel db primario, viene dato l'ack a chi ha eseguito modifica sul db primario, viene "spostata" nel transaction log del db secondario, viene applicata nel db secondario. I pro e i contro sono gli inversi della modalità sincrona. Questa modalità è quella utlizzata in NSA. In questa modalità il sistema di fail over **non** è automatico; in caso di caduta del server primario, non viene fatta alcuna operazione in automatico. È necessario l'intervento "umano/manuale" per assegnare il ruolo di primario ad un db attualmente secondario e per la risoluzione di eventuali conflitti quando viene ripristinato il db caduto.
*  Con la tipologia di licenza SQL acquistata da NSA, è possibile abilitare la feature di `Always On` **ma** in ogni istante temporale è possible leggere/scrivere **solo** dal db primario.
*  Concetto di `Availability Group` (Management Studio: `IstanzaXXX` > `Always On High Availability` > `Availbility Groups`): contenitore di db. Il concetto di primario/secondario è a livello di Availability Group. Con la licenza di NSA è possibile inserire solo un db in ogni gruppo -> relazione 1:1 tra db e gruppo: ecco perchè possiamo parlare di "db primario" (anche se più correttamente bisognerebbe riferirsi a "gruppo primario"). Le sincronizzazioni sono invece a livello di database e non di gruppo.
*  I db di sistema **non** sono sincronizzabili, quindi vanno eseguite su **entrambe** le istanze di SQL server. Esempi di operazioni che eseguiamo sui db di sistema, che ci interessano:
   - Creazione/modifica di login
   - Creazione/modifica di job
*  **Quindi ricordarsi, qualora si crei/modifichi una nuova login/job sul server primario, di crearla/modificarla anche sul db secondario**

## JOBS

*  Per la licenza SQL Server di NSA abbiamo visto che non è possibile eseguire letture/scritture sul db secondario. Quindi l'esecuzione dei job correttamente configurati sul db secondario andrebbero sempre in errore. Gianluca ci ha suggerito due strade da poter percorrere:
   -  (strada NON percorsa) Per ogni job, per ogni step, wrappare il contenuto dello step nella seguente istruzione

```
IF (sys.fn_hadr_is_primary_replica('RobinHood')=1)
BEGIN
	_istruzioni originarie dello step_
END
```
   -  (strada percorsa in NSA) Per ogni job creare un nuovo step, da eseguire per primo (denominato per uniformità `Verify Primary Replica` in tutti i job), con il seguente contenuto

```
IF (sys.fn_hadr_is_primary_replica('RobinHood') <> 1)
BEGIN
	RAISERROR ('Not running on primary replica', 11, 1)
END
```
      Andare quindi ad impostare le seguenti configurazioni

[[/uploads/79abfa186964a70cbafe73b5add442b6/Capture1.PNG|Capture1]]
[[/uploads/cc5c578f390a4c08dc21e3b80042c6c8/Capture2.PNG|Capture2]]

L'errore scatenato in caso di esecuzione job su db secondario ha un livello di gravità basso. Con queste configurazioni noi potremo discernere, osservando la history di esecuzione di un job, quando è andato "giustamente" in errore perchè è stato eseguito su un db secondario (icona **gialla** di warning e all'interno icona rossa sullo step di verifica replica) da quando è andato in errore pur essendo stato eseguito sul db primario (icona **rossa** di errore e all'interno icona rossa sullo step andato in errore)