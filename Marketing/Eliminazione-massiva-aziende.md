È stato richiesto in alcune assistenze (ex. https://gitlab.com/codiceplastico/NsaGroup/help-desk/-/issues/1599) è stato richiesto di eliminare massivamente aziende da una o più campagne `bancarie`.

Da UI è possibile eliminare le aziende da una campagna, ma è necessario selezionare manualmente le aziende. In caso di eliminazione massiva, sarebbe un'operazione onerosa da fare manualmente.

In questi casi ho agito in questo modo:

1) backup della collection `Campagne` (che contiene le campagne bancarie)
2) esecuzione della seguente query, andando ad impostare il corretto id campagna e inserendo nell'array i codici fiscali delle aziende da eliminare **tranne uno, da tenere a parte**

```
db.getCollection('Campagne').update(
    { _id: "5f859721d52ff702d0daa58a"} ,
    { $pull: { "Companies": { "TaxCode": { $in: ["02477130989","02703820163","00873850150","02080900547","09523900018","00184140127","03277921205","01344070444"]}}}},
    {}
)
```

3) da UI, andare ad eliminare **manualmente** l'ultima azienda (con il codice fiscale tenuto da parte). In questo modo, questa azione da UI scatenerà un sms RabbitMQ che poi tramite shovel arriverà nella coda `integration` del virtual host `gesfin1`; un consumer nel progetto RobinHood.Integration andrà ad aggiornare i dati SQL.