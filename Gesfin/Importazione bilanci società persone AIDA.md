Per importare i bilanci per società di persone dal file di excel (.xls) di AIDA aprire la solution `Flows` di RobinHood.

Nella cartella `scripts` ci sono due file .sql:
 - `create-temp-table.sql`: crea la tabella `TempMFCompanies` dove verrà fatta una bulk insert da file .xls
 - `update-balances.sql`: crea la stored procedure `ImportTempMFcompanies` per importare i dati di bilancio dalla tabella `TempMFCompanies` (vengono importati solamente i bilanci più recenti dell'ultimo già a disposizione; viene aggiornata la data di costituzione se nella tabella `Companies` è `null`).

Eseguire il progetto `AggiornamentoSocietaPersoneAIDA` (modificare opportunamente l'AppConfig e scommentare il metodo che esegue la stored procedure).
