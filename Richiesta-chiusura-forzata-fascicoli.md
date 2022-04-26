A fronte di una richiesta del tipo:
`chiedo di chiudere i seguenti fascicoli come "XXX" - motivazione di chiusura forzata "YYY"`

Andare a verificare lo stato dei fascicoli nel db di RobinHood:

`Select * from CompanyFiles where id in()`
dovrebbero trovarsi tutti in AppointmentState uguale a 9.

Per chiudere i fascicoli è necessario aggiornare nella tabella ```CompanyFiles``` i campi ```AppointmentState``` e ```AppointmentDetail```
e inserire un record in ```CompanyFileAppointmentStateHistory```

Andare a recuperare il valore numerico per la motivazione di chiusura (per il campo AppointmentState) partendo da [StatoTrattativa.cs](https://github.com/CodicePlastico/RobinHood/blob/dev/src/CodicePlastico.RobinHood.Communication/Entities/StatoTrattativa.cs)

e andando a trovare i valori corrispodenti alle classi inizializzate nella classe ```StatoTrattativa```
Per TrattativaPersa => 6 => vedere tabella ```DettaglioTrattativaPersa``` per il valore da usare in  ```AppointmentDetail```

Casi già noti :
Trattavia Persa (6) => non ha esigenza di liquidità (7)

Query per aggiornare i datim sostituire a XXX il primoa:

```
begin TRANSACTION 

DECLARE @NewAppointmentStateId AS INT = XXX
DECLARE @NewAppointmentDetailId AS INT = YYY

insert into CompanyFileAppointmentStateHistory (CompanyFileId, PreviousAppointmentStateId, AppointmentStateId, UserId, [Date])
select cf.Id, cf.AppointmentState, @NewAppointmentStateId, 1, GETDATE() 
from CompanyFiles cf 
where cf.Id in (
	...
)

update CompanyFiles 
set AppointmentState = @NewAppointmentStateId, AppointmentDetail = @NewAppointmentDetailId
where Id in (
	...
)

--commit TRANSACTION 

--rollback TRANSACTION 

```
Nota : il totale delle righe che dovrebbero risultare modificate dall'esecuzione dalle 2 query deve essere pari a 3 * numero di ID da modificare.
infatto l'update del record in company files genera l'update della riga stessa e l'inserimento di una riga ulteriore a fronte di un trigger legato all'update.

