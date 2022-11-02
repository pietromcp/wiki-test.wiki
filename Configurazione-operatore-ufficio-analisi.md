Affinchè ad un utente di dominio (quindi presente nella tabella Users) possano essere assegnate le analisi nell'applicativo di Ufficio analisi (tramite popup seguente) 

![image](https://user-images.githubusercontent.com/1290477/163139726-eeae308c-161d-4899-a7b6-d9d3b10279e6.png)

è necessario **inserire il suo id** nella tabella (di RobinHood) `dbo.UtentiUfficioAnalisi`

Query:
```sql
INSERT INTO dbo.UtentiUfficioAnalisi (IdUtente) VALUES (@idUtente)
```