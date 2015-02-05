Riattivare un fascicolo significa riportarlo in fase 1. Si tratta quindi di accedere al MongoDB di produzione di Gesfin2, trovare il fascicolo (o i fascicoli) da attivare, e impostare la FaseCorrente a 1 (e cancellare l'ultima fase da HistoryFasi).

MongoDB di produzione Gesfin2: 192.168.1.132:27100

Per trovare il/i fascicolo/i:

```
db.Fascicoli.find({"_id" : { $in: ["42548f44-a80b-4909-aaa8-a42c00aab34d",
"2c0a3ade-9d6d-4c6b-b4c5-a42c01084a3f",
"3ba4dafc-6929-44c0-aa38-a42600ba1fa4",
"e5c766f5-4f92-4e80-8c1c-a42600ad865d",
"63e54523-04a8-4ee8-bacd-a42500e7e36c"]}, "FaseCorrente": 2})
```

Per fare l'update (ricordarsi di mettere {multi:true} per fare l'update su piu' record, altrimenti Mongo lo fa solo sul primo):

```
db.Fascicoli.update({"_id" : { $in: ["42548f44-a80b-4909-aaa8-a42c00aab34d",
"2c0a3ade-9d6d-4c6b-b4c5-a42c01084a3f",
"3ba4dafc-6929-44c0-aa38-a42600ba1fa4",
"e5c766f5-4f92-4e80-8c1c-a42600ad865d",
"63e54523-04a8-4ee8-bacd-a42500e7e36c"]}, "FaseCorrente" : 2}, { $pop: { HistoryFasi: 1 } , $set : {FaseCorrente: 1}}, { multi: true })
```

