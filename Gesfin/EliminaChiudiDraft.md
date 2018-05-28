Quando Fabrizio chiede di eliminare un determinato fascicolo draft, va verificato quale azione intraprendere:

 - se esiste già un fascicolo ottenuto da tale fascicolo draft (so può controllare se esiste un record di CompanyFiles con medesimo Id), allora per "eliminare" vuol dire "far sparire" la riga dall'elenco fascicoli draft. E per fare questo va aggiornato lo stato del draft 

```
UPDATE FascicoliDraft SET Stato = 2 WHERE Id = @IdFascicoloDraft
```

- se non esiste un fascicolo ottenuto da tale fascicolo draft, allora per "eliminare" si intende proprio "eliminare/cancellare" il draft. Ovviamente l'eliminazione di un draft si porta a cascata l'eliminazione dei suoi allegati e delle sue note

```
begin transaction

//NB: gli ids degli streams vanno recuperati e inseriti nella query "a mano" (oppure andrebbe valorizzata una variabile string con la concatenazione di essi) perchè per come è strutturato il db devo prima eliminare il padre e poi i figli

DECLARE @IdFascicoloDraft VARCHAR(100)
SET @IdFascicoloDraft= 'XXXXX'

select * from dbo.AllegatiFascicoliDraft where IdFascicoloDraft = @IdFascicoloDraft
select * from dbo.AllegatiFascicoliDraftStream where Id in ('XXXXX','XXXXX')
select * from dbo.Notes where CompanyFileId = @IdFascicoloDraft
select * from dbo.FascicoliDraft where Id = @IdFascicoloDraft

delete dbo.AllegatiFascicoliDraft where IdFascicoloDraft = @IdFascicoloDraft
delete dbo.AllegatiFascicoliDraftStream where Id in ('XXXXX','XXXXX')
delete dbo.Notes where CompanyFileId = @IdFascicoloDraft
delete dbo.FascicoliDraft where Id = @IdFascicoloDraft

select * from dbo.AllegatiFascicoliDraft where IdFascicoloDraft = @IdFascicoloDraft
select * from dbo.AllegatiFascicoliDraftStream where Id in ('XXXXX','XXXXX')
select * from dbo.Notes where CompanyFileId = @IdFascicoloDraft
select * from dbo.FascicoliDraft where Id = @IdFascicoloDraft

rollback transaction
```

