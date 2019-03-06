Per cancellare un'azienda ed i relativi fascicoli dal database SQL Server di Gesfin eseguire la store procedure `[dbo].[DeleteCompany]`.  

```
DECLARE @RC int
DECLARE @companyId uniqueidentifier
DECLARE @result varchar(255)

SET @companyId = ''

EXECUTE @RC = [dbo].[DeleteCompany] 
   @companyId
  ,@result OUTPUT

PRINT @result 
```
