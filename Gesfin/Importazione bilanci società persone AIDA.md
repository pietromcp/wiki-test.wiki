Per importare i bilanci per società di persone dal file di excel (.xls) di AIDA aprire la solution `Flows` di RobinHood.

Nella cartella `scripts` ci sono due file .sql:
 - `create-temp-table.sql`: crea la tabella `TempMFCompanies` dove verrà fatta una bulk insert da file .xls
 - `update-balances.sql`: crea la stored procedure `ImportTempMFcompanies` per importare i dati di bilancio dalla tabella `TempMFCompanies` (vengono importati solamente i bilanci più recenti dell'ultimo già a disposizione; viene aggiornata la data di costituzione se nella tabella `Companies` è `null`).

**Attenzione**: 
 - I due scripts sono stati già lanciati in ambiente di test e produzione (data 18/5/18). Non vanno quindi ri-eseguiti (a meno di cambiamenti) nelle successive importazioni. 

Eseguire il progetto `AggiornamentoSocietaPersoneAIDA` (modificare opportunamente l'AppConfig e **scommentare** il metodo che esegue la stored procedure).

**Attenzione**: 
 - Se ci si accorge di aver effettuato un'importazione "per errore", nessun problema: dalla tabella `TempMFCompanies` in join con `BalanceHeaders` è possibile recuperare i bilanci inseriti e di conseguenza le voci bilancio relative; NB; se la tabella viene sovrascritta ovviamente questo non è più possibile.  L'unica cosa che non è possibile "rollbackare" è l'aggiornamento della data costituzione.