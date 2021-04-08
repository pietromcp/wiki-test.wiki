Periodicamente Scarabelli esegue la manutenzione dei server. Al termine delle operazioni ci invia una mail. In seguito a questa mail sono necessari dei controlli da parte nostra per verificare che gli applicativi siano ripartiti. 

# Operazioni e verifiche da eseguire
## Infrastruttura     
- controllare che rispondano le istanze MongoDB sulle macchine
  - PRODMONGO01 - 192.168.1.133:27100
  - PRODMONGO02 - 192.168.1.132:27300
  - PRODMONGO03 - 192.168.1.91:27200

- controllare che rispondano le istanze SQL Server sulle macchine
    - PRODSQL01 - 192.168.1.145 (Robinhood)
    - SRVGF1 - 192.168.1.131 (DB Report)

- controllare che siano attive le istanze di RabbitMQ  
   - PRODRABBIT01 - 192.168.1.104:15672
   - SRVGF3 - 192.168.1.158:15672

## Servizi

### Server Windows
Su ogni server windows che ospita servizi è predisposto un file di testo sul desktop con un nome simile a **SERVIZI DA AVVIARE.txt**, che contiene le istruzioni da seguire.
Il contenuto di tali file dovrebbe essere (deve essere) sempre allineato con questa wiki. **Se per qualche motivo non lo fosse, valutare il da farsi**.

Per avviare un servizio ad avvio manuale aprire la cartella relativa e fare, a seconda delle istruzioni, **doppio click/invio** sull'eseguibile oppure **click destro e "Esegui come amministratore"**.

#### PRODFE03 - 192.168.1.103
Accedere in desktop remoto al server e: 
- lanciare **NELL'ORDINE** _come amministratore_ i seguenti "applicativi "servizi" con _avvio manuale_:
  - D:\services\GesFin.PrestiPro.Contact.Backend\GesFin.PrestiPro.Contact.Backend.exe
  - D:\services\GesFin.Integration.PrestiPro.Client\GesFin.Integration.PrestiPro.Client.exe
  - D:\services\GesFin.Integration.PrestiPro.Api\GesFin.PrestiPro.Integration.Api.exe  
- aprire una cmd come amministratore e verificare se i servizi eseguiti da pm2 sono in esecuzione con il seguente comando:
  * `pm2 list`  
  * se nessun servizio risulta online, eseguire il seguente comando per attivarli:
  * `pm2 resurrect`
  * se tutto viene eseguito correttamente, risultano attivi:
     - Backoffice.Frontend
     - Email
     - Rattlesnake.Frontend
- verificare che siano attivi i seguenti servizi con _avvio automatico_:
  - Corralsnake.Api
  - Greensnake
  - Rattlesnake.Backend

#### PRODFE02 - 192.168.1.106
Accedere in desktop remoto al server e: 
- lanciare _come amministratore_ i seguenti "servizi" con _avvio manuale_:  
  - D:\services\CodicePlastico.RobinHood.ApiService\CodicePlastico.RobinHood.ApiService.exe
  - D:\services\GesFin.Settings.Api\GesFin.Settings.Api.exe
  - D:\services\GesFin.Business.Api\GesFin.Business.Api.exe
- lanciare _senza i privilegi di amministratore_ il seguente "servizio" con _avvio manuale_:  
  - D:\services\RobinHood.Server\CodicePlastico.RobinHood.WorkflowRunner.exe

#### SRVISS2 - 192.168.1.146
Accedere in desktop remoto al server e: 
- lanciare i seguenti "servizi" con _avvio manuale_:  
  - D:\Services\CodicePlastico.RobinHood.ACL\CodicePlastico.RobinHood.ACL.exe
  - D:\Services\Gesfin.Banks.BPM.Integration\GesfinBank.Integration.Runner.exe
  - D:\Services\RobinHood.Evolution\CodicePlastico.RobinHood.EvolutionRunner
  - D:\Services\RobinHood.Integration\CodicePlastico.RobinHood.Integration.exe

#### SRVGF3 192.168.1.158
Accedere in desktop remoto al server e:
- avviare manualmente i servizi:
  - E:\services\Gesdoc.Scanner\GesFin.Documentation.Scanner.exe
  - E:\services\Gesdoc.Scanner.ScanGesdoc2\GesFin.Documentation.Scanner.exe
  - E:\services\Gesdoc.Scanner.ScanGesdoc3\GesFin.Documentation.Scanner.exe
  - E:\services\GesFin.DocumentBuilder.Api\GesFin.DocumentBuilder.Api.exe (eseguire come amministratore)
  - E:\services\GesFin.SalesManagement.Backend.Integration\GesFin.SalesManagement.Backend.Integration.exe
  - E:\services\Vega\Vega.Core.exe **N.B. - questo servizio dovrebbe stare nel cluster docker ma è stato temporaneamente spostato su una macchina windows per motivi di compatibilità - deve essere avviato solo qui e non nel cluster**
- verificare che siano attivi i seguenti servizi con _avvio automatico_:
  - Bos.IO.Host.Service.Caronte
  - Bos.IO.Host.Service.Denormalizers
  - Bos.IO.Host.Service.LongProcessRunner
  - Bos.IO.Host.Service.ProcessRunner
  - GesFin.Consultants.Server
  - GesFin.Documentation.CervedGateway
  - GesFin.Documentation.Integration
  - GesFin.Integration.Softeco.Bridge
  - GesFin.Integration.Softeco.Cache
  - GesFin.Marketing.Integration
  - GesFin.SalesManagement.Backend.Api
- verificare che  servizi di GesDoc a riavvio automatico siano partiti

#### PROD-WIN-NODE02 - 192.168.1.175
Accedere in desktop remoto al server e: 
- verificare che sia attivo il seguente servizio con _avvio automatico_:
  - GesFin.Documentation.Integration.EMail
- lanciare _come amministratore_ i seguenti "servizi" con _avvio manuale_:  
  - E:/Services/GesFin.Documentation.DocumentProcessing.Host.exe

### Cluster docker swarm
Per la configurazione del cluster e comandi utili vedi wiki https://gitlab.com/codiceplastico/NsaGroup/tech/-/wikis/Docker/Docker-swarm-cluster

- accedere in SSH al server **PRODMASTER01 - 192.168.1.117** 
```sh
ssh codiceplastico@PRODMASTER01.nsa.local
```
(password molto simile allo username con un paio di maiuscole di più) 

Controllare lo stato dei servizi (`docker service ls`), in particolare che tutti i servizi siano replicati correttamente.  
Alcuni servizi (es quelli di configurazione) vengono eseguiti all'avvio del proprio stack e terminano subito, quindi è normale che abbiano un numero di repliche pari a `0/0`.  
Verificare che i servizi "principali", invece siano attivi.
Per esempio per lo stack `taipan-bvs` è normale trovare una configurazione di questo tipo
```
4t9mosfc9ab   taipan-bvs_backend        replicated   2/2        registry.gitlab.com/codiceplastico/nsagroup/taipan.backend/core:2021.0120.1003
3dacltls3asy   taipan-bvs_config         replicated   0/0        registry.gitlab.com/codiceplastico/nsagroup/taipan.backend/mongo:2020.0707.1521
jy2ew62ir9ly   taipan-bvs_frontend       replicated   2/2        registry.gitlab.com/codiceplastico/nsagroup/taipan.frontend:2021.0120.0957
```

Gli stack attualmente attivi in ambiente di produzione sono: 
| NAME | SERVICES | ORCHESTRATOR |
|------|----------|--------------|
| boa              | 2 | Swarm |
| boa-bvs          | 2 | Swarm |
| boa-popsondrio   | 3 | Swarm |
| caiman           | 4 | Swarm |
| catalina         | 1 | Swarm |
| chiron           | 1 | Swarm |
| eris             | 1 | Swarm |
| halley           | 2 | Swarm |
| lyra             | 1 | Swarm |
| mercury          | 1 | Swarm |
| moon             | 1 | Swarm |
| neptune          | 1 | Swarm |
| pioneer          | 2 | Swarm |
| proxy            | 1 | Swarm |
| taipan-bvs       | 3 | Swarm |
| ~~vega~~\* | 1 | Swarm |
| voyager          | 2 | Swarm |

\* SOSPESO, servizio spostato su server windows SRVGF3 192.168.1.158 


## Al termine del riavvio
 * avvisare Massimo