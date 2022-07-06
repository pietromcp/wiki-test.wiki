## Applicazioni software necessarie
* Visual Studio 2017 o superiori. Visual Studio può essere scaricato da [MSDN](https://login.microsoftonline.com/): per accedere utilizzare le credenziali presenti in [LastPass](https://www.lastpass.com/) utilizzando come chiave di ricerca *visual studio*.
Nota: al momento non si può compilare con VS2022 dato che ci sono alcuni progetti che utilizzano il framework 4.5, che non è supportato.
> Durante l'installazione del VS Includere almeno  i seguenti componenti :
> * “ASP.NET and web development”
> * ".NET desktop development"
>
> e il supporto ai seguenti framework :
> * 3.5
> * 4.0
> * 4.5
> * 4.5.2
> * 4.6
> * 4.6.1
* Docker Desktop for Windows
* Terminale con Git
* SQL Server Management Studio, scaricare l'ultima versione compatibile con il server 2017 [SSMS](https://docs.microsoft.com/en-us/sql/ssms/download-sql-server-management-studio-ssms?view=sql-server-2017)

PS: il presente elenco di applicazioni è relativo al setup in ambiente Microsoft Windows.
## Configurazione locale ##
### Creazione container necessari
Adibire una cartella per i dati di docker e.g. C:\Users\nomeutente\dockerdata

Configurare un container per rabbitMQ :
```
docker run -d --hostname rabbitMQhostname -p 5671:5671 -p 5672:5672 -p 15672:15672 --name rabbitMQ rabbitmq:3-management
```
Abilitare i plugin usando eseguendo la bash nel container:
```
docker exec -it rabbitMQ bash 
rabbitmq-plugins enable rabbitmq_shovel 
rabbitmq-plugins enable rabbitmq_shovel_management
```
Eseguire un container per mongo:
```
docker run --name mongodb_latest -v C:\Users\nomeutente\dockerdata\mongodata_robinhood:/data/db -d -p 27017:27017 mongo
```
Verificare che il container sia up&running accedendo alla pagina di gestione http://localhost:15672/#/

Creare un container per SQL Server:
```
docker run -e "ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=#C0dicePlastic0#" -p 1433:1433 -v C:\Users\nomeutente\dockerdata\sqlhost:/var/opt/mssql/data --name sql -d mcr.microsoft.com/mssql/server:2017-latest
```

Nota: I container configurati in questo modo non vengono avviati al boot, è quindi necesasrio ricordarsi di avviarli prima di lanciare l'app.

Se si vuole fare in modo che partano in automatico (ma solo quando se erano già stati avviati) includere nei parametri di configurazione 
```
“--restart unless-stopped”
```
### Repository
Clonare il repo [RobinHood](https://github.com/CodicePlastico/RobinHood.git) in una cartella qualsiasi.

Collegarsi alla VPN di NSA, per permettere il download dei pacchetti nuget presenti sul server accessibile solo tramite la VPN.

Aprire il progetto RobinHood.Web, effettuare un rebuild completo del progetto, e fare lo stesso con le altre 3 solution presenti nella cartella.

Dalla soluzione RobinHood.Web aprire il file "web.config" presente tra i file del progetto CodicePlastico.RobinHood.Web

e configurarlo opportunamente per puntare ai server corretti di rabbitMQ e SQLServer.

Rabbit dovrebbe già essere a posto :
```
<add key="rabbitmq.uri" value="rabbitmq://localhost/evolution" />
<add key="rabbitmq.username" value="guest" />
<add key="rabbitmq.password" value="guest" />
<add key="rabbitmq.queue" value="frontend" />
```
Per SqlServer aggiungere 2 righe con il proprio nome PC, una per potersi collegare al DB di test, che richiederà il collegamento via VPN, e uno per collegarsi al DB locale da usare per lo sviluppo:
```
<add name="NOMEPC" connectionString="server=192.168.1.176;database=RobinHood;user id=sa;password=RECUPERARE DALLE ALTRE CONFIG" />
<add name="NOMEPC" connectionString="server=localhost;database=RobinHood;user id=sa;password=#C0dicePlastic0#" />
```

### Rabbit Creazione virtual host
Per poter eseguire l'applicativo è necessario creare il virtual host *evolution*. I passi necessari sono i seguenti:
* Creare il virtualhost *evolution* connettendosi al container col comando `docker exec -it 24e9cbd34b4e bash` e lanciando il comando `rabbitmqctl add_vhost evolution` oppure accedere alla [console di gestione](http://localhost:15672/#/) con le credenziali di default (*guest*/*guest*), espandere la sezione *Add new virtual host* sotto la voce Admin -> Virtual Hosts
* Accedere alla [console di gestione](http://localhost:15672/#/) con le credenziali di default (*guest*/*guest*). Verificare che il virtualhost sia stato creato

    [[/uploads/91938a9216a4cf6c13e25d5469abe7c8/onboarding_rabbit_vh_evolution.jpg|onboarding_rabbit_vh_evolution]]
* Per associare l'utente *guest* al virtualhost *evolution*, selezionare la voce *Admin* dal menù in alto, *Virtual Hosts* dal menù di destra e cliccare su *evolution* nella tabella

    [[/uploads/f07592cd0a51b4a193476493496e69ba/onboarding_rabbit_vh_evolution_user.jpg|onboarding_rabbit_vh_evolution_user]]
Una volta entrati nella pagina del virtualhost, premere il pulsante *Set permission* l'associazione dell'utente

    [[/uploads/4205b79f8dc200ecc1a8dbc220ce66a6/onboarding_rabbit_vh_evolution_adduser.jpg|onboarding_rabbit_vh_evolution_adduser]]

### Restore DBSQL Server
Per ripristinare i dati di RobinHood sul container:

1. copiare il file di backup nella cartella mappata per il container SQL tramite il comando docker:

`docker cp [PATH_BACKUP_LOCALE] [ID_CONTAINER_SQL]:[PATH_DESTINAZIONE_DOCKER]` 

Dove:
- `PATH_BACKUP_LOCALE`: rappresenta il percorso del file .bak del database
- `ID_CONTAINER_SQL`: recuperabile in docker sotto al container SQL
- `PATH_DESTINAZIONE_DOCKER`: per semplicitá usare la root (`/`)

2. Aprire SSMS, tasto destro sulla cartella Database > Restore Database...
3. Selezionare come sorgente file e selezionare il .bak copiato precedentemente\


OPPURE effettuare il restore del DB aprendo SSMS ed eseguendo il seguente script (facendo `new query`) :
```
USE [master]
RESTORE DATABASE [RobinHood] FROM  DISK = N'/var/opt/mssql/data/RobinHood.bak' WITH  FILE = 1,  MOVE N'RobinHood_small_sys' TO N'/var/opt/mssql/data/RobinHood.mdf',  MOVE N'RobinHood_small_data' TO N'/var/opt/mssql/data/RobinHood.ndf',  MOVE N'RobinHood_small_log' TO N'/var/opt/mssql/data/RobinHood.ldf',  NOUNLOAD,  REPLACE,  STATS = 5
GO
```

In entrambi i casi eseguire
```
docker exec -it sql bash
cd /var/opt/mssql/data
touch RobinHood.mdf
touch RobinHood.ldf
touch RobinHood.ndf
```

A questo punto il database sarà disponibile, non dovrebbe essere necessario creare manualmente i file sotto il folder del container docker,  è un errore del container docker che utilizziamo, in questo caso il restore non riesce a creare i file e va in errore, quindi è necessario agire manualmente

Per accedervi tramite SQL Server Management Studio basterá inserire i seguenti dati:
- Server name: localhost
- Authentication: SQL Server Authentication
- Login: sa
- Password: #C0dicePlastic0#

### Dati da verificare nel DB
Per rendere il servizio avviabile dal proprio PC è necessario verificare che sia presente un record nella tabella RobinHood.dbo.ExtraUsers contenente il proprio nomePC\NomeUtente utilizzare una query di questo tipo :
```
declare @RECORD AS VARCHAR(100)='NOMEPC\nomeutente'
IF NOT EXISTS (SELECT AccountCodicePlastico FROM ExtraUsers WHERE AccountCodicePlastico=@RECORD)
BEGIN
   INSERT INTO ExtraUsers (AccountCodicePlastico) VALUES (@RECORD)
END
```
### Aggiornamento Database
Nel caso servisse aggiornare il database alla struttura attuale bisogna recarsi nel progetto `Robinhood.DatabaseMigrator` nella solution `Robinhood.Database`. Prima di avviare il progetto verificare che `App.config` punti al database locale. 
`App.config` non dovrebbe mai essere versionato: nel caso puntasse ad un altro database avvisare. 
Una volta controllato il puntamento si può avviare il progetto che eseguirà tutte le migrations necessarie per raggiungere l'attuale versione del database.