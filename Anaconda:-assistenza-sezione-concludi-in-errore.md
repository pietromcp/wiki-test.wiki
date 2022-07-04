## Contesto
Il problema si verifica quando:
  - NSA ha fatto lo split di un PDF allegato a un fascicolo;
  - per tale PDF era fallita la conversione ad immagine di almeno una pagina, a causa di un [bug in Gesfin.Documentation.Integration.Email](https://github.com/CodicePlastico/GesFin.Documentation/issues/332), ora risolto dalla [relativa PR #342](https://github.com/CodicePlastico/GesFin.Documentation/pull/342).

Il problema perciò non dovrebbe interessare nuovi fascicoli, ma solo quelle precedenti alla risoluzione del bug, avvenuta il 18/05/2022. Si presenta quando un consulente accede a un fascicolo in Anaconda e clicca la voce di menu "Concludi". Esempio di URL: https://report.nsaservizi.com/pratica/2b0d8120-cf63-11ec-b59f-dbbc985d0fc9/concludi
![image](https://user-images.githubusercontent.com/97305465/175313405-d244d136-c084-47fc-bf8e-c7ae5e7c8eea.png)


## Soluzione
1. Collegarsi all'istanza Mongo di produzione 192.168.1.91:27200;

2. Selezionare il db `gesfin` e trovare il documento che ha immagini in errore eseguendo questa query che include l'id del fascicolo:
```
db.getCollection('documents').find({'LinkedResources.Value': '3de2c130-b991-11ec-aefc-11f0c03bec5a'.toUpperCase(), 'Images': /error/i});
```

3. Copiarsi l'`_id` del documento ottenuto al punto 2. perché servirà più tardi;

4. In ogni documento risultante, espandere l'array `Images`, all'interno del quale ci sarà un `"{\"Message\":\"An error has occurred.\"}"`.
Copiarsi l'id valido dell'immagine precedente o successiva a quella in errore e usarlo in questo percorso per scaricarla e capire cosa ci sia all'interno (servirà fra poco).
```
http://192.168.1.158:3000/api/streams/62583157d52ff71420967e5a
```

5. Spostarsi nel database `EMailHub` presente nella stessa istanza di Mongo e usare in questa query l'id dell'immagine valida ottenuto al punto 4.
```
db.getCollection('attachments').find({Images: '62583157d52ff71420967e5a'});
```

6. Dal documento risultante, copiare il valore della proprietà `OriginalStreamId` e usarlo in questo percorso per scaricare il documento PDF originale:
```
http://192.168.1.158:3000/api/streams/624ffa6ad52ff8014487b7c7
```
Rinominare il file dandogli l'estensione `.pdf` per poterlo visualizzare.

7. Sfogliare il documento PDF pagina per pagina per determinare quale sia quella ottenuta al punto 4. Spostarsi poi alla pagina in errore, che sarà la successiva o la precedente, e determinare quale sia il suo numero di pagina nel documento PDF.

8. Salvare quella singola pagina in formato JPG, ad esempio usando la stampante virtuale di PDFCreator (impostare il profilo in modo che produca un'immagine a 300dpi con qualità 80).
Scegliere un nome come `00017.jpg`, se `17` è il numero della pagina nel PDF.

In ambiente Unix è possibile utilizzare il comando `pdftoppm` per estrarre una singola pagina di un PDF in un file jpeg con le caratteristiche richieste; esempio di comando:
```
# Estrae pagina 11
pdftoppm -f 11 -l 11 -r 300 -jpegopt quality=80  pdf-file-name.pdf 00011.jpg -jpeg
```
9. Fare l'upload dell'immagine su GesDoc, eseguendo questo comando `curl`. Deve essere eseguito da Linux, nella stessa directory in cui si trova l'immagine JPG ottenuta al punto 8. Sostituire il nome dell'immagine `00017.jpg` con quello effettivo.
```
curl.exe http://192.168.1.158:3000/api/streams -X POST -F form-data=@00017.jpg --ntlm --negotiate -u admincp:Minerva.2014!
```
Il comando restituirà l'id dell'immagine in output. Copiarlo e usarlo nel seguente percorso per verificare che l'immagine sia raggiungibile:
```
http://192.168.1.158:3000/api/streams/62b4663cd52ff717e4e53aac
```

10. Tornare nel documento ottenuto al punto 1. Sostituire "{\"Message\":\"An error has occurred.\"}" con l'id dell'immagine ottenuto al punto 9. Salvare il documento. Opzionalmente (ma consigliato): tornare nel documento ottenuto al punto 5. e sostituire anche lì "{\"Message\":\"An error has occurred.\"}" con l'id dell'immagine ottenuto al punto 9.

11. Aprire la coda degli errori di Gesfin sull'interfaccia di RabbitMQ all'indirizzo: http://192.168.1.158:15672/#/queues/gesfin.full/gesfinweb_error

Dalla sezione GetMessages, leggere tutti i messaggi in errore (in alto è scritto quanti sono, ad esempio 1066)
(Requeue deve essere YES)
Aspettare qualche secondo che vengano mostrati e cercare l'id del fascicolo. Salterà fuori almeno un messaggio JSON.
Modificarlo in questo modo:
- Come id, usare l'id del documento ottenuto al punto 3;
- Eliminare gli elementi contenuti nell'array `LinkedResources`;
- Eliminare gli elementi contenuti in `Images`;
- Verificare che il template sia identico a quello trovato nel documento Mongo al punto 2.

Si otterrà un messaggio come il seguente:
```
{

  "destinationAddress": "rabbitmq://localhost/gesfin.full/GesFin.Documentation.Messages:DocumentoCreato",

  "headers": {},

  "message": {

    "id": "62583267d52ff71420968636",

    "linkedResources": [

    ],

    "template": {

      "id": "11",

      "description": "Modello unico"

    },

    "images": [
    ]

  },

  "messageType": [

    "urn:message:GesFin.Documentation.Messages:DocumentoCreato"

  ],

  "sourceAddress": "rabbitmq://localhost/gesfin.full/gesfinweb?prefetch=200"

}
```

12. Pubblicare tale messaggio nella coda `gesfinweb` raggiungibile all'indirirzzo: http://192.168.1.158:15672/#/queues/gesfin.full/gesfinweb
È importante impostare la header `Content-Type` sul valore `application/vnd.masstransit+json`

13. Verificare che la pagina Concludi si carichi in Anaconda usando l'id fascicolo: https://report.nsaservizi.com/pratica/2b0d8120-cf63-11ec-b59f-dbbc985d0fc9/concludi
