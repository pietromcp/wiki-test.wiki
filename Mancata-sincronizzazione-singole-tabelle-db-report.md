Ultimamente capita che delle singole tabelle non si sincronizzino durante l'allineamento periodico del db dei report.

In tal caso:
 - effettuare l'accesso in remote desktop al server [SRVGF1.nsa.local](SRVGF1.nsa.local) (131)
 - aprire la cartella `D:\Services\GesFin.DWH\`
 - aprire il file job.log e cercare errori del tipo `An existing connection was forcibly closed by the remote host.`
 - copiare il nome completo delle tabelle individuate nel file `restore-missing-tables\missing-tables.txt` e seguire le istruzioni del file README contenuto nella cartella