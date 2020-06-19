## Script da eseguire per cancellare la data check analisi:

```
begin transaction
delete  from CompanyFilesCheckAnalisi where id = 'XXX'	

--rollback transaction
commit transaction
```