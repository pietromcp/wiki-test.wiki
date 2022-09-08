1. Dalla pagina di dettaglio fascicolo, sezione Caratteristiche Operazione, in Gesfin1, resetto da UI le seguenti proprietà:

 - Legge di riferimento
 - Prodotto
 - Modalità presentazione MCC
 - Tipologia operazione
 - Data contratto
 - Data approvazione prossimo bilancio
 - Pratica presentata su bilanci


2. **Se lo StateId è diverso da null**, devo ripristinare lo StateId a null e impostare a null anche DataModificaStato

```
begin transaction
DECLARE @CompanyFileId uniqueidentifier;
SET @CompanyFileId = 'XXX'; 

select StateId, * from CompanyFiles where Id = @CompanyFileId
select DataModificaStato, * from CompanyFilesExtension where Id = @CompanyFileId 

update CompanyFiles set StateId = null where Id = @CompanyFileId
update CompanyFilesExtension set DataModificaStato = null where Id = @CompanyFileId

select StateId, * from CompanyFiles where Id = @CompanyFileId
select DataModificaStato, * from CompanyFilesExtension where Id = @CompanyFileId

rollback transaction
```
3. Recuperare l'id del fascicolo in List.ReportBanche
```
select * from List.ReportBanche where CompanyFileId = 'XXX'
```
4. Rimuovere il fascicolo dalle liste di ReportBanche e PraticheDaPresentare (sostituendo a `0000` l'id trovato nel punto 3)
```
begin transaction

select * from List.ReportBanche where CompanyFileId = 'XXX'
select * from dbo.PraticheDaPresentare where CompanyFileId = 'XXX'
select * from List.ReportBancheComputed where Id = 0000
select * from List.ReportBancheFasi where ReportId = 0000

delete from List.ReportBancheComputed where Id = 0000
delete from List.ReportBancheFasi where ReportId = 0000
delete from List.ReportBanche where CompanyFileId = 'XXX'
delete from dbo.PraticheDaPresentare where CompanyFileId = 'XXX'

select * from List.ReportBancheComputed where Id = 0000
select * from List.ReportBancheComputed where Id = 0000
select * from List.ReportBanche where CompanyFileId = 'XXX'
select * from dbo.PraticheDaPresentare where CompanyFileId = 'XXX'

rollback transaction
```

5. Resettare la data arrivo busta

```
begin transaction

select * from Documents where CompanyFileId = 'XXX'

update Documents set EnvelopeDate = null where CompanyFileId = 'XXX'

select * from Documents where CompanyFileId = 'XXX'

rollback transaction
```

6. Resettare responsibleOfFileId

```
begin transaction

select ResponsibleOfFileId, * from CompanyFiles where Id = 'XXX'

update CompanyFiles set ResponsibleOfFileId = null where Id = 'XXX'

select ResponsibleOfFileId, * from CompanyFiles where Id = 'XXX'

rollback transaction
```

7. In base alla richiesta di Fabrizio, impostare lo stato richiesto (ex. RichiestaAnalisi/TrattativaAperta)
**NB: Se RichiestaAnalisi -> AppointmentState = 8**
**NB: Se TrattativaAperta -> AppointmentState = 1**

```
begin transaction

select AppointmentState, Type from CompanyFiles where Id = 'XXX'

Update CompanyFiles set AppointmentState = 8, Type = 'Trattativa' where Id = 'XXX'

select AppointmentState, Type from CompanyFiles where Id = 'XXX'

rollback transaction
```


Lato Gesdoc

 - se Fabrizio richiede di passare a RichiestaAnalisi oppure TrattativaAperta, rimuovere record risultante da query seguenti.
ATTENZIONE: i documenti potrebbero essere caricati su piu' fascicoli, quindi prima di eliminarli verificare che tra i linkedResources non ci siano altri fascicoli. Se dovesse esserci il riferimento ad altri fascicoli, eliminare solo l'elemento dei linkedResources collegato al fascicolo in oggetto.

```
db.getCollection('placeholders').find({LinkedResources: {$elemMatch: {Type: "CompanyFile", Value: "XXX"}}})
db.getCollection('drafts').find({LinkedResources: {$elemMatch: {Type: "CompanyFile", Value: "XXX"}}})
db.getCollection('documents').find({LinkedResources: {$elemMatch: {Type: "CompanyFile", Value: "XXX"}}})
db.getCollection('statisticheFascicoliAttivi').find({_id: "XXX"})
db.getCollection('fascicoliAttivi').find({_id: "XXX"})
```

Infine, andare a liberare eventuale posizione occupata in archivio da tale fascicolo

```
db.getCollection('posizioniDocumentazioneArchivio').find({"LinkedResource.Value": "XXX"}) --> aggiornare tale record, impostando LinkedResouce = null e Stato = "Disponibile"
```

E rimuovere eventuale eccezione archiviazione impostata per tale fascicolo:

```
db.getCollection('eccezioniDocumentazioneArchivio').find({"LinkedResource.Value": "XXX"}) --> rimuovere eventuale record
```