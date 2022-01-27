## Passaggi
1.  impostare a null la proprietà `SupervisorId` della tabella `CompanyFilesExtension` per il fascicolo segnalato  
2.  eliminare dalla collection `Pratica` del db Mongo relativo alla banca del fascicolo (quindi o dal db `bpm` o dal db `bvs`) 
il documento con `_id` corrispondente all'id del fascicolo 

## Query di esempio
```sql
BEGIN TRANSACTION

SELECT 
   CFE.SupervisorId, 
   BS.[Description]
FROM 
   CompanyFilesExtension CFE
   INNER JOIN BanksSupervisors BS ON CFE.SupervisorId = BS.Id
WHERE CFE.Id = '00000000-0000-0000-0000-000000000000'

UPDATE CompanyFilesExtension SET SupervisorId = null WHERE Id = '00000000-0000-0000-0000-000000000000'

ROLLBACK TRANSACTION
```

```javascript
db.getCollection('Pratica').remove({_id:"00000000-0000-0000-0000-000000000000".toUpperCase()})
```

NOTA: i db di produzione dei portali banca si trovano attualmente su `PRODMONGO03.nsa.local:27200`