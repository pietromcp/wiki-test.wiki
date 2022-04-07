Potrebbe verificarsi che all'apertura del dettaglio di un appuntamento venga mostrato un errore e si venga redirezionati alla pagina principale dell'applicativo.

![Schermata 2022-04-07 alle 10 12 06](https://user-images.githubusercontent.com/632144/162152380-edf04229-d88f-4989-a307-1a0df48edf8e.png)

Questo succede quando l'appuntamento:
* è presente nel db di **Caiman** ma a causa di un errore questo non è presente nel dabase di **Orion**
* la proprietà `AppointmentModeId`, presente nella tabella `AppointmentExtensions`, è importato su **3** (`AppointmentMode.Meeting`)

**TIPS**
```
public enum AppointmentMode
{
   InPerson = 1,
   Call = 2,
   Meeting = 3,
   Other = 4
}
```

### Recupero informazioni appuntamento

```javascript
// Caiman
db.getCollection('activities').find({_id: 'activityId'});

// Orion
db.getCollection('appointments').find({_id: 'appointmentId'});
```

```sql
select top 100 AE.AppointmentModeId, A.* from Appointments A 
LEFT JOIN AppointmentExtensions AE WITH (NOLOCK) ON AE.IdAppuntamento = A.Id
where A.Id = 'xxx'
```

### Appuntamento nel workflow

Per verificare che il messaggio sia stato elaborato correttamente è possibile consultare la tabella workflow e verificare se l'id dell'appuntamento sia andato in errore (`Status: 4`).

```sql
select * from WorkflowMessages 
where Parameters like '%appointmentId%'
and MessageType = 'CreateCalendarAppointmentMessage'
order by CreationDate desc

-- Id	        MessageType	                        Status	CreationDate	          Parameters
-- 4760905	CreateCalendarAppointmentMessage	3	2022-04-05 17:32:48.000	  {"AppointmentId":"8e9ccf01-9aac-4113-bf5e-ae6e012129e7"}
```

In questo caso è possibile consultare i log del workflow sul server **.106** nella cartella `D:\services\RobinHood.Server\logs` e verificare quale possa essere il problema.

Per ripubblicare il messaggio modificare lo _Status_ a **1**.

```sql
begin transaction
update WorkflowMessages set Status = 1 where Id = 0000
--commit transaction
```

Se tutto va a buon fine il messaggio dovrebbe passare a `Status = 3`.