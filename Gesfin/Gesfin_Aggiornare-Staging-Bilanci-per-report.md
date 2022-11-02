Per aggiungere una voce di bilancio a questa tabella e usarla poi nei report:

1) SQL > SQL Server Agent (ultimo link) > Jobs Cercare il jobs Inizializzazione DW (è il datawarehouse) Aprirlo > steps Il primo steps Fil:

2)	Aggiungere nuova voce:

```
GO
UPDATE Staging.BilanciPerReport
SET 
	Utile = ISNULL(ManualValue, ISNULL(ImportedValue, 0))
FROM	
	Staging.BilanciPerReport R
	INNER JOIN BalanceItems I ON R.Id = I.BalanceHeaderId
WHERE
	I.BalanceKeyId = 404
```

3) aggiornare la tabella inserendo il nuovo campo (la nuova voce di bilancio)

4) schedulare nuova attività per importare i nuovi dati
	
