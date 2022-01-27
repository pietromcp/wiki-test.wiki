### Eliminazione fascicoli 
***N.B.*** Se l'azienda ha dei fascicoli associati, eliminarli prima singolarmente tramite la SP `[dbo].[DeleteCompanyFile]`, in modo da eliminare correttamente gli stream degli allegati. ***Eliminare poi i fascicoli da GesDoc tramite le istruzioni riportate nella wiki dedicata***. Ricordarsi di eliminare i fascicoli anche dalla tabella `[dbo].[FascicoliDraft].`

### Eliminazione azienda 
Per cancellare un'azienda dal database SQL Server di Gesfin eseguire la store procedure `[dbo].[DeleteCompany]`.  

```sql
DECLARE @RC int
DECLARE @companyId uniqueidentifier
DECLARE @result varchar(255)

SET @companyId = '<ID_AZIENDA>'

EXECUTE @RC = [dbo].[DeleteCompany] 
   @companyId
  ,@result OUTPUT

PRINT @result 
```

***N.B.*** La SP fallisce se per l'azienda è già stata calcolata l'ammissibilità. In questo caso eliminare il record associato all'azienda dalla tabella `CompaniesAmmissibilitaMcc` ed eseguire nuovamente la SP.

```sql
DELETE FROM CompaniesAmmissibilitaMcc WHERE CompanyId = '<ID_AZIENDA>'
```

#### Allineamento altri applicativi 
Eliminare in seguito l'azienda dal mongodb usato da corralsnake/rattlesnake: 
*  Database: `corralsnake`  
    *  Collection: `mccRuleResults`: trovare ed eliminare il document associato all'azienda
    *  Collection `parameters`: trovare ed eliminare il document associato all'azienda 

```javascript
db.getCollection('mccRuleResults').find({_id : "<ID_AZIENDA>"})
db.getCollection('parameters').find({_id:"<ID_AZIENDA>"})
```

Eliminare azienda dal mongodb di Softeco (softeco)
*  Dalla collection `cache.companies` si elimina in automatico
*  Dalla collection `api.companies` va eliminata manualmente tramite Id azienda