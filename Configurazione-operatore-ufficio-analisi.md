Affinchè ad un utente di dominio (quindi presente nella tabella Users) possano essere assegnate le analisi nell'applicativo di Ufficio analisi è necessario inserire il suo id nella tabella (di RobinHood) `dbo.UtentiUfficioAnalisi`

Query:
```sql
INSERT INTO dbo.UtentiUfficioAnalisi (IdUtente) VALUES (@idUtente)
```