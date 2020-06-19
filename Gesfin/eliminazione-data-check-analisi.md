Script da eseguire per cancellare la data check analisi:

```
select * from CompanyFilesCheckAnalisi where id = 'XXX'	
```

Attenzione: verificare che ci sia solo una data presente, se si, eseguire: 

```
begin transaction
delete  from CompanyFilesCheckAnalisi where id = 'XXX'	

--rollback transaction
commit transaction
```

Attenzione: verificare che ci sia solo una data presente 