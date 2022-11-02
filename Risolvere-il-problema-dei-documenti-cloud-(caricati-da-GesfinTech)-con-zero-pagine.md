# Causa & sintomi
Il problema si può verificare a causa del mancato recapito o di errori nel consumer dei messaggi di tipo `DraftExternalDocumentUploaded` che vengono pubblicati da Boa.Backend e che arrivano nella coda `gesfinweb` su virtual host `gesfin.full` (macchine 192.168.1.112 in test e 192.168.1.158 in produzione).
Tali messaggi servono a notificare a GesDoc che deve estrapolare le pagine dal PDF caricato da GesfinTech, operazione che viene poi svolta materialmente dal servizio `Gesfin.Documentation.DocumentProcessing.Host`.

Il problema si manifesta in GesDoc, nella [sezione "Verifica Documenti Cloud"](http://192.168.1.158:3000/draftExternalDocuments/#/) dove alcuni documenti riportano zero pagine, come si vede nell'immagine seguente.

![image](https://user-images.githubusercontent.com/97305465/199035712-bca84e59-8853-42c8-bc03-2352cec9cebc.png)


# Soluzione
La soluzione consiste nel pubblicare, uno ad uno, i messaggi relativi ai documenti con zero pagine.

1. Aprire il dettaglio di uno dei documenti con zero pagine;

2. Prelevare dall'URL l'id del documento. Ad esempio `635b8372d52ff706f81e38d4` se l'URL è `http://192.168.1.158:3000/draftExternalDocuments/#/dettaglioDocumentoDraftEsterno/635b8372d52ff706f81e38d4`

3. Collegarsi al db Mongo che ospita il database `gesfin` (macchine 192.168.1.147:27200 in test e 192.168.1.91:27200 in produzione);

4. Fare una query nella sua collection `draftExternalDocuments` usando l'id ottenuto al punto 2: `
   ```
   db.getCollection('draftExternalDocuments').find({_id:'635b8372d52ff706f81e38d4'})
   ```
5. Nel documento risultante, copiare l'id che si trova sulla proprietà `Pdf`, in questo caso `635b8372d52ff706f81e38d2`;
![image](https://user-images.githubusercontent.com/97305465/199037369-49f409c7-71cf-4c06-8a0e-ee00e138ba45.png)

6. Creare il messaggio Rabbit di tipo `DraftExternalDocumentUploaded` usando gli id ottenuti:
   - L'id del documento, ovvero quello ottenuto al punto 2, deve essere usato nella proprietà `id` del messaggio;
   - L'id del PDF, ovvero quello ottenuto al punto 5, deve essere usato nella proprietà `streamId` del messaggio.

   Ecco un esempio di messaggio, è necessario modificare solo le suddette proprietà `id` e `streamId`:

   ```
   {
     "messageId": "01150000-0a00-0242-f702-08dab50e55af",
     "conversationId": "01150000-0a00-0242-f887-08dab50e55af",
     "sourceAddress": "rabbitmq://192.168.1.104/boa.backend/6cda737293a8_dotnet_bus_yrkoyyykyybrfjr1bdpk55n4bc?durable=false&autodelete=true",
     "destinationAddress": "rabbitmq://192.168.1.104/boa.backend/Boa.Core.Modules.Dossiers:MassTransitDraftExternalDocumentUploadedOutgoingGateway-DraftExternalDocumentUploadedImpl?durable=false&autodelete=true",
     "messageType": [
        "urn:message:Boa.Core.Modules.Dossiers:MassTransitDraftExternalDocumentUploadedOutgoingGateway+DraftExternalDocumentUploadedImpl",
        "urn:message:Boa.Core.Modules.Dossiers.Messages.Outbound:DraftExternalDocumentUploaded"
     ],
     "message": {
        "id": "635b8372d52ff706f81e38d4",
        "streamId": "635b8372d52ff706f81e38d2"
     },
     "sentTime": "2022-10-23T15:50:53.1054666Z",
     "headers": {
     "ResourceVersion": "1",
     "CreatedAt": "1666540253105",
     "UpdatedAt": "1666540253105"
   },
     "host": {
       "machineName": "6cda737293a8",
       "processName": "dotnet",
       "processId": 1,
       "assembly": "Boa.Core",
       "assemblyVersion": "1.0.0.0",
       "frameworkVersion": "3.1.28",
       "massTransitVersion": "5.5.2.0",
       "operatingSystemVersion": "Unix 4.15.0.191"
     }
   }
   ```

7. Pubblicare il messaggio nella coda `gesfinweb` su virtual host `gesfin.full` (macchine 192.168.1.112:15672 in test e 192.168.1.158:15672 in produzione);

8. Dopo qualche secondo, tornare a verificare in GesDoc che il numero corretto di pagine sia effettivamente comparso. Nel dettaglio, sarà possibile sfogliare tali pagine;

9. Ripetere per ciascuno dei documenti in elenco con zero pagine.

# Nota per i file non-PDF
La procedurà avrà successo solo per documenti PDF. Nel caso in cui invece sia stata caricata un'immagine da GesfinTech (ad esempio un file PNG), il documento continuerà a mostrare 0 pagine anche dopo la pubblicazione del messaggio Rabbit. In quel caso è possibile verificare che si tratti effettivamente di un'immagine usando l'id del PDF (ottenuto al punto 5) nei seguenti URL.
 - In test: http://192.168.1.162:3000/api/streams/635b8372d52ff706f81e38d2
 - In produzione: http://192.168.1.158:3000/api/streams/635b8372d52ff706f81e38d2

Questo servirà a forzare il download del documento. Ispezionare il contenuto binario del file (soprattutto i primi byte) per capire di che tipo di file si tratti. Infatti, il file scaricato non avrà estensione e perciò non è possibile capire da lì di che tipo di file si tratti.