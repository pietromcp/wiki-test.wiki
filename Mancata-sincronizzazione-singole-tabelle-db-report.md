Ultimamente capita che delle singole tabelle non si sincronizzino durante l'allineamento periodico del db dei report (viene inviata una mail automatica con oggetto _Errore sincronizzazione db report_).

### Per le tabelle non sincronizzate che provengono dal db RobinHood di produzione

 - effettuare l'accesso in remote desktop al server [SRVGF1.nsa.local](SRVGF1.nsa.local) (131)
 - verificare eventuali errori nel file `D:\Services\GesFin.DWH\job.log` (solitamente, in questo caso, sono errori del tipo `An existing connection was forcibly closed by the remote host.`)
 - per verificare le tabelle rimaste vuote (verificare eventualmente sul db di prod che non siano effettivamente vuote) 
```sql
exec SelectEmptyRobinHoodTables
```

Per popolare le tabelle rimaste vuote:
 - aprire la cartella `D:\Services\GesFin.DWH\restore-missing-tables`
 - seguire le istruzioni riportate nel file `README.md`

### Per le tabelle non sincronizzate che provengono da fonti dati mongodb

Breve recap: sul server 132 (e anche sul server 91 e PRODMONGO04) è schedulato un job, denominato `GesFin - DataWarehouse ETL`, che tre volte al giorno, prima dell'aggiornamento del db dei report, predispone delle collection di appoggio per alcuni database mongo di interesse; esporta quindi i dati di tali collection di appoggio in file csv, che vengono poi copiati in corrispettive tabelle SQL durante la fase di sincronizzazione db report vera e propria.

**Se una tabella sql è vuota ma è presente il corrispondente file csv valorizzato:**
eseguire i passaggi dal punto 7. dell'elenco seguente

**Se una tabella sql è vuota ed il corrispondente file csv è vuoto:**
1. sul 132 (e in data 4/2/2022 anche sul 91) è stato predisposto un job "custom", denominato `Gesfin - DataWarehouse - TESTING` che esegue il file `F:\mongodb\jobs\testing\export-data-for-reporting-test.bat`
2. all'interno del file copiare solo le righe relative alle collection che serve ri-esportare
3. nella cartella copiare solo i files js che vengono invocati all'interno del bat
4. nb: nella prima riga impostare output con ">", dalla seconda con ">>", in modo che il file di log venga ri-creato
5. eseguire manualmente il job: comparirà la command prompt con dettaglio di ciò che viene eseguito
6. al termine verificare che i file csv sul server 131 vengano creati
7. sul server 131, aprire una console (non serve come amministratore) nella cartella `D:\Services\GesFin.DWH` 
8. eseguire l'istruzione di `bcp` per ogni tabella che si desidera importare da csv -> sql (tabella TEMP_*); per il codice dell'istruzione `bcp` aprire (anche dal repo ReportingScripts) il file `import-mongodb-data.bat` ed eseguire solo le righe che servono
9. eseguire le query SQL (per le sole tabelle di interesse) prese dal file `copy-from-temp.sql` per copiare da tabelle TEMP_* a *)
10. verificare che al termine che le tabelle siano correttamente valorizzate con la SP `exec SelectEmptyRobinHoodTables`

Nota: questo meccanismo di jon è presente sia sul server 132 (per alcuni database) sia sul server 91 (per altri database) sia sul server PRODMONGO04 (per database caiman) ; il job custom è presente solo sul server 132 (vedi sopra); Se servisse, replicare la logica anche sul 91.