Quando Fabrizio chiede di eliminare un determinato fascicolo draft, va verificato quale azione intraprendere:

 - se esiste già un fascicolo ottenuto da tale fascicolo draft, allora per "eliminare" vuol dire "far sparire" la riga dall'elenco fascicoli draft. E per fare questo va aggiornato lo stato del draft 

```
UPDATE FascicoliDraft SET Stato = 2 WHERE Id = @IdFascicoloDraft
```

- se non esiste un fascicolo ottenuto da tale fascicolo draft, allora per "eliminare" si intende proprio "eliminare/cancellare" il draft. Ovviamente l'eliminazione di un draft si porta a cascata l'eliminazione dei suoi allegati e delle sue note

```
begin transaction

//NB: gli ids degli streams vanno recuperati e inseriti nella query "a mano" (oppure andrebbe valorizzata una variabile string con la concatenazione di essi) perchè per come è strutturato il db devo prima eliminare il padre e poi i figli

DECLARE @IdFascicoloDraft VARCHAR(100)
SET @IdFascicoloDraft= 'ACA3A191-331B-4D9B-94F4-A30800F3C8C6'

select * from dbo.AllegatiFascicoliDraft where IdFascicoloDraft = @IdFascicoloDraft
select * from dbo.AllegatiFascicoliDraftStream where Id in ('7E12F9AD-2A13-43DF-B184-A835009610FA','7AD3C23F-4D39-42D3-AA93-A8350096177A')
select * from dbo.Notes where CompanyFileId = @IdFascicoloDraft
select * from dbo.FascicoliDraft where Id = @IdFascicoloDraft

delete dbo.AllegatiFascicoliDraft where IdFascicoloDraft = @IdFascicoloDraft
delete dbo.AllegatiFascicoliDraftStream where Id in ('7E12F9AD-2A13-43DF-B184-A835009610FA','7AD3C23F-4D39-42D3-AA93-A8350096177A')
delete dbo.Notes where CompanyFileId = @IdFascicoloDraft
delete dbo.FascicoliDraft where Id = @IdFascicoloDraft

select * from dbo.AllegatiFascicoliDraft where IdFascicoloDraft = @IdFascicoloDraft
select * from dbo.AllegatiFascicoliDraftStream where Id in ('7E12F9AD-2A13-43DF-B184-A835009610FA','7AD3C23F-4D39-42D3-AA93-A8350096177A')
select * from dbo.Notes where CompanyFileId = @IdFascicoloDraft
select * from dbo.FascicoliDraft where Id = @IdFascicoloDraft

rollback transaction
```

