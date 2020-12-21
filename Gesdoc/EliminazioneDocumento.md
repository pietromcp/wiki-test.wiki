Per eliminare un documento Gesdoc, bisogna verificare che il documento non sia stato sincronizzato con Gesfin. 
In caso positivo, si può cancellare il documento dalle collection `documents` e `externalDocuments`, con le seguenti query:

```
db.getCollection('externalDocuments').remove({"_id": [[doc_id]]})
db.getCollection('documents').remove({"_id":  [[doc_id]]})
```