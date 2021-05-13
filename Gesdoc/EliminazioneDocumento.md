Per eliminare un documento Gesdoc, bisogna innanzitutto verificare che il documento non sia stato sincronizzato con Gesfin (mai sincronizzato per tipologie **Allegato4** o **Visura**).
Per la verifica, si può eseguire la seguente query sul db SQL _RobinHood_:

`SELECT * FROM CompanyFileOtherAttachments WHERE DocumentId = [[doc_id]]`

Nel caso non vi sia nessun record corrispondente, si può cancellare il documento dalle collection `draft`, `documents` e `externalDocuments` sul db mongo _gesfin_, con le seguenti istruzioni:

```
db.getCollection('externalDocuments').remove({"_id": [[doc_id]]})
db.getCollection('documents').remove({"_id":  [[doc_id]]})
db.getCollection('drafts').remove({"_id":  [[doc_id]]})
```

### Allegato 4
Nel caso il documento sia di tipo **Allegato 4**, andrà cancellato **anche** dalle collection `draftExternalDocuments`(se l'origine è Cloud) e `documentiAllegato4`, con le istruzioni:

```
db.getCollection('draftExternalDocuments').remove({"_id": [[doc_id]]})
db.getCollection('documentiAllegato4').remove({"_id":  [[doc_id]]})
```