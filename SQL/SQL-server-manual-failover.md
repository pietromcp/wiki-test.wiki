L'attuale configurazione prevede una replica di tipo **asincrona** dei database protetti tramite *Availability Groups*. Questo tipo di replica permette un ***failover*** solo di tipo **manuale** in quanto le modifiche apportate da una transazione alla copia primaria di un database potrebbero non essere ancora state replicate e consolidate in una o più copie secondarie e quindi si potrebbe avere una perdita delle stesse.

Si tratta di uno scenario tipicamente di *Disaster Recovery* dove qualcuno (tipicamente il DBA) deve fare una valutazione relativa alla perdita delle modifiche e decidere se procedere o se tentare prima altre attività di ripristino dell'operatività della copia primaria del database.

Tuttavia, impostando temporaneamente la replica di tipo **sincrona** è possibile effettuare un ***failover*** controllato senza perdere eventuali modifiche.

**Note**
*  Nei frammenti di codice che seguono, la direttiva `:CONNECT` non è un comando T-SQL ma un comando di tipo SQLCMD mode che in SQL Server Management Studio va attivata selezionando il menu **Query** e poi l'elemento **SQLCMD Mode**
   
   ![image](uploads/be1999fec2b1c0c9258affbb507e14da/image.png)
*  Nell'elenco delle attività che seguono, quando si indica l'esecuzione della *query di controllo*, eseguire la seguente query
   ```sql
   SELECT	
   	DB_NAME(DS.database_id) AS [database_name]
   ,	AG.[name] AS ag_name, AR.replica_server_name
   ,	AR.availability_mode_desc, DS.is_primary_replica
   ,	DS.synchronization_state_desc, DS.synchronization_health_desc
   ,	DS.is_suspended, DS.suspend_reason_desc
   FROM    sys.dm_hadr_database_replica_states AS DS
   JOIN    sys.availability_groups AS AG
     ON    DS.group_id = AG.group_id
   JOIN    sys.availability_replicas AS AR
     ON    DS.replica_id = AR.replica_id
   ORDER BY
           [database_name], replica_server_name
   ```

**Failover manuale pianificato (per manutenzione)**

1.  Verificare che i database siano sincronizzati correttamente eseguendo query di controllo, le repliche primarie (`is_primary_replica=1`) devono essere in stato `SYNCHRONIZED` mentre quelle secondarie (`is_primary_replica=0`) devono essere in stato `SYNCHRONIZING`.
    ![image](uploads/433c1f360e6ecb1aaeed3417fea5d09c/image.png)    
2.  Impostare la replica del database in modalità sincrona eseguendo la seguente query:
    ```sql
    :CONNECT PRODSQL01
    ALTER AVAILABILITY GROUP [AGPRODSQLGTA] MODIFY REPLICA ON N'PRODSQL01' WITH (AVAILABILITY_MODE = SYNCHRONOUS_COMMIT)
    ALTER AVAILABILITY GROUP [AGPRODSQLGTA] MODIFY REPLICA ON N'PRODSQL02' WITH (AVAILABILITY_MODE = SYNCHRONOUS_COMMIT)
    ALTER AVAILABILITY GROUP [AGPRODSQLROBINHOOD] MODIFY REPLICA ON N'PRODSQL01' WITH (AVAILABILITY_MODE = SYNCHRONOUS_COMMIT)
    ALTER AVAILABILITY GROUP [AGPRODSQLROBINHOOD] MODIFY REPLICA ON N'PRODSQL02' WITH (AVAILABILITY_MODE = SYNCHRONOUS_COMMIT)
    ALTER AVAILABILITY GROUP [AGPRODSQLSA] MODIFY REPLICA ON N'PRODSQL01' WITH (AVAILABILITY_MODE = SYNCHRONOUS_COMMIT)
    ALTER AVAILABILITY GROUP [AGPRODSQLSA] MODIFY REPLICA ON N'PRODSQL02' WITH (AVAILABILITY_MODE = SYNCHRONOUS_COMMIT)
    ```
3.  Verificare che le repliche siano sincronizzate eseguendo la query di controllo, tutte le repliche devono essere in stato `SYNCHRONIZED`.
    ![image](uploads/2297270811ef09eba26737156988bd58/image.png)
4.  Effettuare il *failover* dalla replica secondaria con la seguente query:
    ```sql
    :CONNECT PRODSQL02
    ALTER AVAILABILITY GROUP [AGPRODSQLGTA] FAILOVER;
    ALTER AVAILABILITY GROUP [AGPRODSQLROBINHOOD] FAILOVER;
    ALTER AVAILABILITY GROUP [AGPRODSQLSA] FAILOVER;
    ```
    Rieseguendo la query di controllo, le repliche secondarie saranno per un breve tempo in stato `NOT SYNCHRONIZING` per passare poi a `SYNCHRONIZING` e infine a `SYNCHRONIZED`.
5.  Effettuare le attività di manutenzione.
6.  Opzionale: se le attività di manutenzione dovessero protrarsi per più tempo del previsto, o più semplicemente se l'impatto della modalità di replica sincrona dovesse essere troppo alto, potrebbe essere necessario impostare temporaneamente le repliche in modalità asincrona eseguendo la seguente query:
    ```sql
    :CONNECT PRODSQL02
     ALTER AVAILABILITY GROUP [AGPRODSQLGTA] MODIFY REPLICA ON N'PRODSQL01' WITH (AVAILABILITY_MODE = ASYNCHRONOUS_COMMIT)
    ALTER AVAILABILITY GROUP [AGPRODSQLGTA] MODIFY REPLICA ON N'PRODSQL02' WITH (AVAILABILITY_MODE = ASYNCHRONOUS_COMMIT)
    ALTER AVAILABILITY GROUP [AGPRODSQLROBINHOOD] MODIFY REPLICA ON N'PRODSQL01' WITH (AVAILABILITY_MODE = ASYNCHRONOUS_COMMIT)
    ALTER AVAILABILITY GROUP [AGPRODSQLROBINHOOD] MODIFY REPLICA ON N'PRODSQL02' WITH (AVAILABILITY_MODE = ASYNCHRONOUS_COMMIT)
    ALTER AVAILABILITY GROUP [AGPRODSQLSA] MODIFY REPLICA ON N'PRODSQL01' WITH (AVAILABILITY_MODE = ASYNCHRONOUS_COMMIT)
    ALTER AVAILABILITY GROUP [AGPRODSQLSA] MODIFY REPLICA ON N'PRODSQL02' WITH (AVAILABILITY_MODE = ASYNCHRONOUS_COMMIT)
    ```
    Al termine delle attività di manutenzione, reimpostare le repliche in modalità sincrona con la seguente query:
    ```sql
    :CONNECT PRODSQL02
    ALTER AVAILABILITY GROUP [AGPRODSQLGTA] MODIFY REPLICA ON N'PRODSQL01' WITH (AVAILABILITY_MODE = SYNCHRONOUS_COMMIT)
    ALTER AVAILABILITY GROUP [AGPRODSQLGTA] MODIFY REPLICA ON N'PRODSQL02' WITH (AVAILABILITY_MODE = SYNCHRONOUS_COMMIT)
    ALTER AVAILABILITY GROUP [AGPRODSQLROBINHOOD] MODIFY REPLICA ON N'PRODSQL01' WITH (AVAILABILITY_MODE = SYNCHRONOUS_COMMIT)
    ALTER AVAILABILITY GROUP [AGPRODSQLROBINHOOD] MODIFY REPLICA ON N'PRODSQL02' WITH (AVAILABILITY_MODE = SYNCHRONOUS_COMMIT)
    ALTER AVAILABILITY GROUP [AGPRODSQLSA] MODIFY REPLICA ON N'PRODSQL01' WITH (AVAILABILITY_MODE = SYNCHRONOUS_COMMIT)
    ALTER AVAILABILITY GROUP [AGPRODSQLSA] MODIFY REPLICA ON N'PRODSQL02' WITH (AVAILABILITY_MODE = SYNCHRONOUS_COMMIT)
    ```
7.  Verificare che le repliche siano sincronizzate eseguendo la query di controllo, tutte le repliche devono essere in stato `SYNCHRONIZED`.
8.  Effettuare il *failover* inverso eseguendo la seguente query dalla vecchia replica primaria (ora secondaria)
    ```sql
    :CONNECT PRODSQL01
    ALTER AVAILABILITY GROUP [AGPRODSQLGTA] FAILOVER;
    ALTER AVAILABILITY GROUP [AGPRODSQLROBINHOOD] FAILOVER;
    ALTER AVAILABILITY GROUP [AGPRODSQLSA] FAILOVER;
    ```
9.  Verificare che le repliche siano sincronizzate eseguendo la query di controllo, tutte le repliche devono essere in stato `SYNCHRONIZED`, nel caso ce ne siano una o più in stato `NOT SYNCHRONIZING` verificare che non sia `is_suspended=1` altrimenti la replica potrebbe essere stata sospesa a causa di qualche errore, segue un esempio di sospensione manuale:
    ![image](uploads/8ad00530250b489c9768a061cd796f83/image.png)
    Può capitare che l'errore che ha portato alla sospensione sia stato di natura transitoria, nel qual caso è possibile provare a ripristinare la sincronizzazione eseguendo dalla replica secondaria la seguente query:
    ```sql
    :CONNECT PRODSQL02
    ALTER DATABASE [GTA-P] SET HADR RESUME
    ALTER DATABASE [NSASA] SET HADR RESUME
    ALTER DATABASE [RobinHood] SET HADR RESUME
    ```
    Se invece si tratta di un errore permanente, questo ricercato nel file `ERRORLOG` dell'istanza che ospita la replica secondaria.
10. Ripristinare la modalità di replica asincrona eseguendo la seguente query:
    ```sql
    :CONNECT PRODSQL01
     ALTER AVAILABILITY GROUP [AGPRODSQLGTA] MODIFY REPLICA ON N'PRODSQL01' WITH (AVAILABILITY_MODE = ASYNCHRONOUS_COMMIT)
    ALTER AVAILABILITY GROUP [AGPRODSQLGTA] MODIFY REPLICA ON N'PRODSQL02' WITH (AVAILABILITY_MODE = ASYNCHRONOUS_COMMIT)
    ALTER AVAILABILITY GROUP [AGPRODSQLROBINHOOD] MODIFY REPLICA ON N'PRODSQL01' WITH (AVAILABILITY_MODE = ASYNCHRONOUS_COMMIT)
    ALTER AVAILABILITY GROUP [AGPRODSQLROBINHOOD] MODIFY REPLICA ON N'PRODSQL02' WITH (AVAILABILITY_MODE = ASYNCHRONOUS_COMMIT)
    ALTER AVAILABILITY GROUP [AGPRODSQLSA] MODIFY REPLICA ON N'PRODSQL01' WITH (AVAILABILITY_MODE = ASYNCHRONOUS_COMMIT)
    ALTER AVAILABILITY GROUP [AGPRODSQLSA] MODIFY REPLICA ON N'PRODSQL02' WITH (AVAILABILITY_MODE = ASYNCHRONOUS_COMMIT)
    ```

**Failover manuale non pianificato (con perdita dati)**

L'operazione di *failover* forzato si effettua dalla replica secondaria eseguendo la seguente query:
    ```sql
    :CONNECT PRODSQL02
    ALTER AVAILABILITY GROUP [AGPRODSQLGTA] FORCE_FAILOVER_ALLOW_DATA_LOSS
    ALTER AVAILABILITY GROUP [AGPRODSQLROBINHOOD] FORCE_FAILOVER_ALLOW_DATA_LOSS
    ALTER AVAILABILITY GROUP [AGPRODSQLSA] FORCE_FAILOVER_ALLOW_DATA_LOSS
    ```
Successivamente, occorre fare una valutazione della situazione per determinare il da farsi, per esempio:
*  se è possibile ripristinare l'operatività dell'istanza di SQL potrebbe essere sufficiente ripristinare la replica con il comando `ALTER DATABASE [...] SET HADR RESUME` con perdita di alcune modifiche;
*  potrebbe dover essere necessario rimuovere la definizione delle replica dalla configurazione, reinstallare una nuova istanza, configurarla per poter essere usata come replica e inizializzarla.

**Risorse per approfondimenti**
* [Planned Manual Failover (Without Data Loss)](https://docs.microsoft.com/en-us/sql/database-engine/availability-groups/windows/failover-and-failover-modes-always-on-availability-groups#ManualFailover)
* [Forced Failover (with Possible Data Loss)](https://docs.microsoft.com/en-us/sql/database-engine/availability-groups/windows/failover-and-failover-modes-always-on-availability-groups#ForcedFailover)
