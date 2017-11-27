Quando Fabrizio chiede di eliminare un determinato fascicolo draft, va verificato quale azione intraprendere:

 - se esiste già un fascicolo ottenuto da tale fascicolo draft, allora per "eliminare" vuol dire "far sparire" la riga dall'elenco fascicoli draft. E per fare questo va aggiornato lo stato del draft 

```
UPDATE FascicoliDraft SET Stato = 2 WHERE Id = @IdFascicoloDraft
```

- se non esiste un fascicolo ottenuto da tale fascicolo draft, allora per "eliminare" si intende proprio "eliminare/cancellare" il draft. Ovviamente l'eliminazione di un draft si porta a cascata l'eliminazione dei suoi allegati e delle sue note

```
begin transaction

DECLARE @IdFascicoloDraft VARCHAR(100)
SET @IdFascicoloDraft= 'ACA3A191-331B-4D9B-94F4-A30800F3C8C6'

delete dbo.AllegatiFascicoliDraftStream where Id in (select StreamId from dbo.AllegatiFascicoliDraft where IdFascicoloDraft = @IdFascicoloDraft)
delete dbo.AllegatiFascicoliDraft where IdFascicoloDraft = @IdFascicoloDraft
delete dbo.Notes where CompanyFileId = @IdFascicoloDraft
delete dbo.FascicoliDraft where Id = @IdFascicoloDraft

rollback transaction
```

