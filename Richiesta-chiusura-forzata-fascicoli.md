A fronte di una richiesta del tipo:
`chiedo di chiudere i seguenti fascicoli come "XXX" - motivazione di chiusura forzata "YYY"`

Andare a verificare lo stato dei fascicoli nel db di RobinHood:

`SELECT * FROM CompanyFiles WHERE Id IN()`
dovrebbero trovarsi tutti in `AppointmentState` uguale a 9 o 10.

Per chiudere i fascicoli è necessario aggiornare nella tabella `CompanyFiles` i campi `AppointmentState` e `AppointmentDetail`
e inserire un record in `CompanyFileAppointmentStateHistory`

Andare a recuperare il valore numerico per la motivazione di chiusura (per il campo AppointmentState) partendo da [StatoTrattativa.cs](https://github.com/CodicePlastico/RobinHood/blob/dev/src/CodicePlastico.RobinHood.Communication/Entities/StatoTrattativa.cs)

trovare i valori corrispondenti alle classi inizializzate dalla classe `StatoTrattativa`
Per TrattativaPersa => 6 => vedere tabella `DettaglioTrattativaPersa` per il valore da usare in  `AppointmentDetail`

Casi già noti :
Trattavia Persa (6) => non ha esigenza di liquidità (7)

Nella query per aggiornare i dati sostituire a XXX e YYY i valori corretti per `AppointmentState`, `AppointmentDetail`:

```
BEGIN TRANSACTION 

DECLARE @NewAppointmentStateId AS INT = XXX
DECLARE @NewAppointmentDetailId AS INT = YYY

INSERT INTO CompanyFileAppointmentStateHistory (CompanyFileId, PreviousAppointmentStateId, AppointmentStateId, UserId, [Date])
SELECT cf.Id, cf.AppointmentState, @NewAppointmentStateId, 1, GETDATE() 
FROM CompanyFiles cf 
WHERE cf.Id IN (
	...
)

UPDATE CompanyFiles 
SET AppointmentState = @NewAppointmentStateId, AppointmentDetail = @NewAppointmentDetailId
WHERE Id IN (
	...
)

--COMMIT TRANSACTION 

--ROLLBACK TRANSACTION 

```
Nota : il totale delle righe che dovrebbero risultare modificate dall'esecuzione dalle 2 query deve essere pari a 3 * numero di ID da modificare.
infatti l'update del record in `CompanyFiles` genera oltre all'aggiornamento della riga stessa l'inserimento di una riga ulteriore a generata da un trigger.

