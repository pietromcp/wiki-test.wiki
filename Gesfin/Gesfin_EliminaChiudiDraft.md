Quando Fabrizio chiede di eliminare un determinato fascicolo draft, va verificato quale azione intraprendere:

 1) se esiste già un fascicolo ottenuto da tale fascicolo draft (si può controllare se esiste un record di CompanyFiles con medesimo Id), allora per "eliminare" vuol dire "far sparire" la riga dall'elenco fascicoli draft. E per fare questo va aggiornato lo stato del draft 

```
UPDATE FascicoliDraft SET Stato = 2 WHERE Id = @IdFascicoloDraft
```

 2) se non esiste un fascicolo ottenuto da tale fascicolo draft, allora per "eliminare" si intende proprio "eliminare/cancellare" il draft. Ovviamente l'eliminazione di un draft si porta a cascata l'eliminazione dei suoi allegati e delle sue note

```
begin transaction

DECLARE @IdFascicoloDraft VARCHAR(100)
SET @IdFascicoloDraft= 'XXXXX'

DECLARE @StreamIds TABLE ( StreamId UNIQUEIDENTIFIER NOT NULL);
insert into @StreamIds(StreamId) select StreamId from dbo.AllegatiFascicoliDraft where IdFascicoloDraft = @IdFascicoloDraft

select * from dbo.AllegatiFascicoliDraft where IdFascicoloDraft = @IdFascicoloDraft
select * from dbo.AllegatiFascicoliDraftStream where Id in (select StreamId from @StreamIds)
select * from dbo.Notes where CompanyFileId = @IdFascicoloDraft
select * from dbo.FascicoliDraft where Id = @IdFascicoloDraft

delete dbo.AllegatiFascicoliDraft where IdFascicoloDraft = @IdFascicoloDraft
delete dbo.AllegatiFascicoliDraftStream where Id in (select StreamId from @StreamIds)
delete dbo.Notes where CompanyFileId = @IdFascicoloDraft
delete dbo.FascicoliDraft where Id = @IdFascicoloDraft

select * from dbo.AllegatiFascicoliDraft where IdFascicoloDraft = @IdFascicoloDraft
select * from dbo.AllegatiFascicoliDraftStream where Id in (select StreamId from @StreamIds)
select * from dbo.Notes where CompanyFileId = @IdFascicoloDraft
select * from dbo.FascicoliDraft where Id = @IdFascicoloDraft

rollback transaction
```

## Attenzione
In seguito al rilascio del nuovo applicativo per l'ufficio analisi (GesFin.BackOffice.Frontend) sono da considerare anche le nuove tabelle:
 - `BackOffice.Activities`
 - `BackOffice.MovementsBackToSizeActivityLog`

In aggiunta
 * al punto 1 sopra: in teoria non dovrebbe essere possibile che un draft che è stato "promosso" a fascicolo sia ancora visibile nell'elenco delle activities (cioè che ci sia ancora un'activity collegata ad esso con `IsActive = 1`).

 * al punto 2 sopra: eliminare anche eventuali record collegati al draft dalle tabelle indicate. Alla transazione indicata sopra aggiungere:

```
delete 
 BackOffice.MovementsBackToSizeActivityLog 
where 
 ActivityId in 
  (select id from BackOffice.Activities where SourceId = XXX)

delete BackOffice.Activities where SourceId = XXX
```