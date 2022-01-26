## Applicazioni software necessarie
* Visual Studio 2017 o superiori. Visual Studio può essere scaricato da [MSDN](https://login.microsoftonline.com/): per accedere utilizzare le credenziali presenti in [LastPass](https://www.lastpass.com/) utilizzando come chiave di ricerca *visual studio*.
* Docker Desktop for Windows
* Terminale con Git
* SQL Server Management Studio
PS: il presente elenco di applicazioni è relativo al setup in ambiente Microsoft Windows.

## Configurazione locale ##
### Repository
Clonare il [repo RobinHood](https://gitlab.com/codiceplastico/NsaGroup/robinhood). Non è necessaria una specifica gerarchia di cartelle per il funzionamento del progetto.
### Rabbit
* Scaricare immagine `docker pull rabbitmq:3.6.6`
* Creare container `docker run -d -p 15672:15672 -p 5672:5672 --restart always --hostname rabbit_nsa --name rabbit-nsa rabbitmq:3.6.6-management`
* Verificare che il container sia up&running accedendo alla pagina di gestione `http://localhost:15672/#/`
#### Creazione virtual host
Per poter eseguire l'applicativo è necessario creare il virtual host *evolution*. I passi necessari sono i seguenti:
* Creare il virtualhost *evolution* connettendosi al container col comando `docker exec -it 24e9cbd34b4e bash` e lanciando il comando `rabbitmqctl add_vhost evolution` oppure accedere alla [console di gestione](http://localhost:15672/#/) con le credenziali di default (*guest*/*guest*), espandere la sezione *Add new virtual host* sotto la voce Admin -> Virtual Hosts
* Accedere alla [console di gestione](http://localhost:15672/#/) con le credenziali di default (*guest*/*guest*). Verificare che il virtualhost sia stato creato

    [[/uploads/91938a9216a4cf6c13e25d5469abe7c8/onboarding_rabbit_vh_evolution.jpg|onboarding_rabbit_vh_evolution]]
* Per associare l'utente *guest* al virtualhost *evolution*, selezionare la voce *Admin* dal menù in alto, *Virtual Hosts* dal menù di destra e cliccare su *evolution* nella tabella

    [[/uploads/f07592cd0a51b4a193476493496e69ba/onboarding_rabbit_vh_evolution_user.jpg|onboarding_rabbit_vh_evolution_user]]
Una volta entrati nella pagina del virtualhost, premere il pulsante *Set permission* l'associazione dell'utente

    [[/uploads/4205b79f8dc200ecc1a8dbc220ce66a6/onboarding_rabbit_vh_evolution_adduser.jpg|onboarding_rabbit_vh_evolution_adduser]]

### SQL Server
* Scaricare immagine `docker pull mcr.microsoft.com/mssql/server:2017-CU7-ubuntu`
* Creare cartella per persistere i files del DB, ad esempio in `C:\DockerLinux\Volumes\SQLServer`
* In relazione alla posizione della cartella creata al punto precedente, consentire a Docker Desktop l'accesso al drive. Se, ad esempio, ho creato la cartella `C:\DockerLinux\Volumes\SQLServer` dovrò consentire l'accesso al drive C e quindi, dalla Dashboard di Docker Desktop, dovrò selezionare il drive per la condivisione
    
    [[/uploads/e7ac2312e3165af673179064805a1c4b/onboarding_sql_docker_drive.jpg|onboarding_sql_docker_drive]]
* Creare il container col comando `Creare container 
docker run --name sqlserver-robinhood -d --restart always -p 1433:1433 -e "SA_PASSWORD=#C0dicePlastic0#" -e "ACCEPT_EULA=Y" -e 'MSSQL_PID=Developer' -v C:\DockerLinux\Volumes\SQLServer\data:/var/opt/mssql mcr.microsoft.com/mssql/server:2017-CU7-ubuntu
`