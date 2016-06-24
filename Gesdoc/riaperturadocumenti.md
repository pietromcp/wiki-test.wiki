**Riapertura di un documento COMPLETO:**
***GESDOC***
 1. modificare stato documento in gesdoc: nella collection documents, recuperare il documento tramite id ed aggiornare la proprietà stato a 'NonVerificato'
 2. cancellare riferimenti a quel documento nella collection controlli incrociati (i controlli incrociati da ripulire dipendono dalla tipologia documento - per regole vedere file allegato [regoleControlliIncrociatiGesdocProd_20160615.xlsx](/projects/nsa/notebook/raw/Attachments/regoleControlliIncrociatiGesdocProd_20160615.xlsx) : per filtrare i controlli incrociati del fascicolo di appartenenza del documento, filtrare la collection controlli incrociati con la proprietà Path: 'CODICE FISCALE/ID FASCICOLO'
 
***GESFIN***
 3. ripulire gli eventuali dati sincronizzati da quel documento (i metadati sincronizzati in automatico dipendono dalla tipologia documento - per regole vedere file   allegato [regoleSincronizzazioneMetadatiProd_20160615.xlsx](/projects/nsa/notebook/raw/Attachments/regoleSincronizzazioneMetadatiProd_20160615.xlsx) )
 4. eliminare documento e del suo strema dalla CompanyFileOtherAttachments e dalla CompanyFileOtherAttachmentStream:

recuperare record del documento:

```
select * from companyfileotherAttachments
where documentid = 'ID DOCUMENTO GESDOC'
-- La query deve restituire un solo record!
```

nella companyFileOtherAttachments c'e' la colonna streamId, che idenditifica l'id dello stream relativo al documento, quindi prima di eliminare il documento recuperare l'id dello stram che servira' per l'eliminazione dello stream stesso:

```
select * from companyfileotherattachmentstream
where id ='ID STREAM'
```

query per eliminazione documento:

```
begin transaction
delete from CompanyFileOtherAttachments
where documentid = 'ID DOCUMENTO GESDOC'
commit transaction
```

eliminare lo stream dalla CompanyFileOtherAttachmentStream.

```
begin transaction
delete from CompanyFileOtherAttachmentStream
where id = 'STREAMID'
commit transaction
```



Se il documento e' di una tipologia "interessata" dai pallini di altre sezioni (ex. report banca) deve essere aggiornato anche il campo UploadedDocuments nella tabella Documents

**Riapertura di un documento NON COMPLETO:**
***GESDOC***
 1. modificare stato documento in gesdoc: nella collection documents, recuperare il documento tramite id ed aggiornare la proprietà stato a 'NonVerificato'
```