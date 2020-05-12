## Applicazioni software necessarie
* Visual Studio 2017 o superiori. Visual Studio può essere scaricato da [MSDN](https://login.microsoftonline.com/): per accedere utilizzare le credenziali presenti in [LastPass](https://www.lastpass.com/) utilizzando come chiave di ricerca *visual studio*.
* Docker Desktop for Windows
* Terminale con Git
* MongoDB 2.4
* Client per MongoDb (se si utilizza Robo3T, per motivi di compatibilità con la versione 2.4, si consiglia di utilizzare la versione Robo3T 1.2.1 disponibile [qui](https://www.filehorse.com/download-robo-3t-robomongo/41167/): la versione, ahimè, è datata, ma tenuto conto che in PROD è in esecuzione la 2.4.6 è necessario utilizzare un client compatibile, altrimenti potrebbero verificarsi malfunzionamenti sul caricamento delle collections)

PS: il presente elenco di applicazioni è relativo al setup in ambiente Microsoft Windows.

## Configurazione locale ##

### Repository
Clonare il [repo GesFin.Documentation](https://gitlab.com/codiceplastico/NsaGroup/gesfin.documentation). Non è necessaria una specifica gerarchia di cartelle per il funzionamento del progetto.

### Nuget Origin in Visual Studio
Da Visual Studio, prima di compilare la solution, è necessario configurare l'origine dei pacchetti Nuget di NSA dal menù *Strumenti > Opzioni*, selezionando la voce *gestione pacchetti Nuget* ed impostando i valori mostrati nell'immagine seguente 
![nugetNSA](uploads/25a3af2021045b286f631fe68848f6d8/nugetNSA.JPG) 

NB: per scaricare i pacchetti Nuget di NSA si dovrà essere connessi alla VPN di NSA per effettuare con successo la prima compilazione.

### RabbitMQ
* Scaricare immagine `docker pull rabbitmq:3.6.6`
* Creare container `docker run -d -p 15672:15672 -p 5672:5672 --hostname rabbit_nsa --name rabbit_nsa rabbitmq:3.6.6-management`
* Verificare che il container sia up&running accedendo alla pagina di gestione `http://localhost:15672/#/`

#### Creazione virtual host
Per la corretta esecuzione dell'applicativo è necessario creare il virtual host *gesfin.full*. I passi dettagliati per creare un virtual host sono documentati [qui](https://gitlab.com/codiceplastico/NsaGroup/tech/-/wikis/On-boarding-team-NSA/On-boarding-RobinHood#creazione-virtual-host): seguire la procedura sostituendo il termine *evolution* con *gesfin.full*.

### MongoDB
* Scaricare immagine e creare container con il comando `docker run --name mongo-gesdoc -p 27300:27017 -d mongo:2.4.10`. La versione, ahimè, è datata, ma tenuto conto che in PROD è in esecuzione la 2.4.6 è necessario utilizzare anche in locale una versione compatibile, altrimenti potrebbero verificarsi malfunzionamenti sull'importazione delle collections.
* Collegarsi col client MongoDB all'istanza e creare i database 
    * *gesfin*
    * *gesfin_cache*
    * *gesfin_audit*
* Su database *gesfin* creare le collections
    * *utenti*
    * *impostazioni*
* Selezionare la collection *utenti* e ed effettuare l'insert del documento
    ```
    {
        "_id" : 9998,
        "Account" : "<current_user>",
        "Dominio" : "<machine_name>",
        "Ruoli" : [
            "Scansionatore",
            "Gestore",
            "GestoreMetadati",
            "GestoreMetadatiEsterno",
            "GestoreControlloDocumentiEsterno",
            "Admin",
            "GestoreDocumentiEsterni"
        ]
    }
    ```
    sostituendo i campi:
    * <machine_name> con il nome della macchina
    * <current_user> con il nome utente con cui ci si è loggati sulla macchina
* Selezionare la collection *impostazioni* e ed effettuare l'insert del documento
    ```
    {
        "_id" : "Notifiche",
        "Nome" : "Notifiche",
        "StatiFascicoloDaEscludere" : [
            {
                "_id" : 8,
                "Description" : "non ammessa"
            },
            {
                "_id" : 9,
                "Description" : "rinuncia"
            },
            {
                "_id" : 12,
                "Description" : "non presentata"
            },
            {
                "_id" : 15,
                "Description" : "respinta da banca"
            },
            {
                "_id" : 16,
                "Description" : "garanzia scaduta"
            }
        ]
    }
    ```
* importare le collection *fascicoliAttivi* dall'istanza di *TEST* di MongoDB. Per eseguire questa operazione eseguire i comandi
    ```
    docker container exec -it mongo-gesdoc mongoexport --host 192.168.1.147:27200 --db gesfin --collection fascicoliAttivi --out fascicoliAttivi.json  
    docker container exec -it mongo-gesdoc mongoimport --host 172.17.0.2:27017 --db gesfin --collection fascicoliAttivi --file fascicoliAttivi.json
    ```  
    dove 172.17.0.2:27017 è l'indirizzo della macchina all'interno del container e può essere recuperato col comando 
    ```
    docker container inspect <containerid>
    ```
* importare le collection *documents* dall'istanza di *TEST* di MongoDB. Per eseguire questa operazione eseguire i comandi
    ```
    docker container exec -it mongo-gesdoc mongoexport --host 192.168.1.147:27200 --db gesfin --collection documents --out documents.json  
    docker container exec -it mongo-gesdoc mongoimport --host 172.17.0.2:27017 --db gesfin --collection documents --file documents.json
    ```  
    dove 172.17.0.2:27017 è l'indirizzo della macchina all'interno del container e può essere recuperato col comando 
    ```
    docker container inspect <containerid>
    ```
* importare la collezione *statisticheFascicoliAttivi* dall'istanza di *TEST* di MongoDB. Per eseguire questa operazione eseguire i comandi
    ```
    docker container exec -it mongo-gesdoc mongoexport --host 192.168.1.147:27200 --db gesfin --collection statisticheFascicoliAttivi --out statisticheFascicoliAttivi.json  
    docker container exec -it mongo-gesdoc mongoimport --host 172.17.0.2:27017 --db gesfin --collection statisticheFascicoliAttivi --file statisticheFascicoliAttivi.json
    ```  
    dove 172.17.0.2:27017 è l'indirizzo della macchina all'interno del container e può essere recuperato col comando 
    ```
    docker container inspect <containerid>
    ```
docker container exec -it mongo-gesdoc mongoexport --host 192.168.1.147:27200 --db gesfin --collection statisticheFascicoliAttivi --out statisticheFascicoliAttivi.json
* importare la collezione *draftExternalDocuments* dall'istanza di *TEST* di MongoDB. Per eseguire questa operazione eseguire i comandi
    ```
    docker container exec -it mongo-gesdoc mongoexport --host 192.168.1.147:27200 --db gesfin --collection draftExternalDocuments --out draftExternalDocuments.json  
    docker container exec -it mongo-gesdoc mongoimport --host 172.17.0.2:27017 --db gesfin --collection draftExternalDocuments --file draftExternalDocuments.json
    ```  
    dove 172.17.0.2:27017 è l'indirizzo della macchina all'interno del container e può essere recuperato col comando 
    ```
    docker container inspect <containerid>
    ```
docker container exec -it mongo-gesdoc mongoexport --host 192.168.1.147:27200 --db gesfin --collection statisticheFascicoliAttivi --out statisticheFascicoliAttivi.json