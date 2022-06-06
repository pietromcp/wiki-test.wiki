Per la modifica del consulente sull'applicativo Ufficio Analisi, si può procedere in questo modo:

```
--cercare l'id del consulente al quale assegnare il fascicolo draft
select Id from Users where Account = 'YYY'

Declare @ActivityId uniqueidentifier = 'XXX' --id attività
Declare @NewConsultantId int = ZZZ --id utente trovato nella query precedente

--eseguire la transazione:
begin transaction

Declare @FascicoloDraftId uniqueidentifier
select @FascicoloDraftId = SourceId from BackOffice.Activities where Id = @ActivityId

declare @OldConsultantId int
select @OldConsultantId = IdConsulente from FascicoliDraft where Id = @FascicoloDraftId

UPDATE FascicoliDraft SET IdConsulente = @NewConsultantId WHERE Id = @FascicoloDraftId

--eseguire la sp per l'aggiornamento delle BackOffice.ActivitiesComputed
exec [BackOffice].[AggiornaActivitiesComputed] @ActivityId

--rollback transaction
--commit transaction
```