### N.B.
Wiki creata in seguito a un'assistenza riportata nella issue #4093
Se la frequenza di questo tipo di richiesta dovesse aumentare, valutare la possibilità di fornire all'utente i mezzi per inserire date vuote.

## Istruzioni
Nel caso venga richiesta l'eliminazione manuale di data concessione/data presentazione è bene ricordare che queste date sono "duplicate", nelle tabelle relative ai fascicoli, quindi vanno eliminate più colonne.

Nello specifico la "data concessione"/"concession date" è presente in 3 colonne diverse.
La "data presentazione"/"exhibition date" in 2 colonne diverse.

```sql
select id from companyfiles where code = 'XXX'
select DataConcessione, ConcessionDate, ExhibitionDate, * from companyfiles  where id = 'XXX'
select DataConcessione, DataPresentazione, * from CompanyFilesExtension where id = 'XXX'


begin transaction
update companyfiles set ConcessionDate = null,  DataConcessione = null where id = 'XXX'
update companyfilesExtension set DataConcessione = null where id = 'XXX'
update companyfiles set ExhibitionDate = null where id = 'XXX'
update companyfilesExtension set DataPresentazione = null where id = 'XXX'
	
rollback transaction
--commit transaction
```

Valutare anche cosa fare con le mail di cambio data generate in fase di inserimento.
Le mail di cambio data vengono generate sia dal `SetPresentationDateObserver` che dal `SetConcessionDateObserver` del progetto Workflow della solution RobinHood.Server

In fase di inserimento di data concessione o data presentazione (metodo `SelectedDate` di `CompanyDossierController`) viene anche cambiato, sotto certe condizioni, lo stato del fascicolo. In seguito alla richiesta valutare anche la possibilità che l'utente voglia riportare lo stato a un valore precedente.


