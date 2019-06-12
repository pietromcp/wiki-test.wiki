1.  Per cancellare un'azienda ed i relativi fascicoli dal database SQL Server di Gesfin eseguire la store procedure `[dbo].[DeleteCompany]`.  

```
DECLARE @RC int
DECLARE @companyId uniqueidentifier
DECLARE @result varchar(255)

SET @companyId = '<ID_AZIENDA>'

EXECUTE @RC = [dbo].[DeleteCompany] 
   @companyId
  ,@result OUTPUT

PRINT @result 
```

2.  Eliminare l'azienda dal mongodb usato da corralsnake/rattlesnake: 
    *  Database: `corralsnake`
    *  Collection: `mccRuleResults`
    *  Trovare ed eliminare il document associato all'azienda:
       `db.getCollection('mccRuleResults').find({_id : "<ID_AZIENDA>"})`

    
