Ultimamente capita che delle singole tabelle non si sincronizzino durante l'allineamento periodico del db dei report (viene inviata una mail automatica con oggetto _Errore sincronizzazione db report_).

In questo caso:

 - effettuare l'accesso in remote desktop al server [SRVGF1.nsa.local](SRVGF1.nsa.local) (131)
 - verificare eventuali errori nel file `D:\Services\GesFin.DWH\job.log` (solitamente, in questo caso, sono errori del tipo `An existing connection was forcibly closed by the remote host.`)
 - per verificare le tabelle rimaste vuote (verificare eventualmente sul db di prod che non siano effettivamente vuote) 
```sql
exec SelectEmptyRobinHoodTables
```

Per popolare le tabelle rimaste vuote:
 - aprire la cartella `D:\Services\GesFin.DWH\restore-missing-tables`
 - seguire le istruzioni riportate nel file `README.md`