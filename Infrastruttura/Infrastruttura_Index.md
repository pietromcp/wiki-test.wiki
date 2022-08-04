Elenco degli applicativi fornito ad NSA aggiornato al 21 gennaio 2019 (vedi backlog-nsa#4187)   
[ApplicativiCodicePlastico_v1__2019-01-21_.pdf](uploads/f968419de501fa0b22eab92334991aeb/ApplicativiCodicePlastico_v1__2019-01-21_.pdf)  


**PRODUZIONE**
_____________________________________________________________________________________________________________________________________

## **192.168.1.158 - SRVGF3**

- Gesfin 3 (in IIS Bos.IO.Hos.IIS e Bos.IO.Web) - deploy manuale

- Gesfin 3 services (servizi di win, non eseguire manualmente): Caronte, Denormalizers, LongProcessRunner, ProcessRunner, Scheduler (non usato)
 
- Marketing (in IIS GesFin.Marketing) - deploy automatico (Project Mktg in Octopus)

- Marketing Integration - deploy automatico con progetto web Marketing (Project Mktg in Octopus) - servizio di win, non eseguire manualmente

- Softeco (in IIS GesFin.Integration.Softeco.Api + servizi GesFin.Integration.Softeco.Bridge e GesFin.Integration.Softeco.Cache) - deploy automatico (Project Softeco in Octopus) - servizi di win, non eseguire manualmente

- Sales Frontend (in IIS GesFin.SalesManagement.Frontend) - deploy manuale 

- Sales Backend Api - deploy automatico - servizio di win, non eseguire manualmente

- Sales Backend Integration - deploy manuale *E:\services\GesFin.SalesManagement.Backend.Integration\GesFin.SalesManagement.Backend.Integration.exe* - eseguire con permessi di amministratore

- Gesdoc (in IIS GesFin.Docs) - deploy automatico (Project Docs in Octopus)

- Gesdoc Integration - deploy automatico con progetto web Gesdoc (Project Docs in Octopus) - servizio win, non avviare manualmente

- Gesdoc Integration Email - deploy automatico con progetto web Gesdoc (Project Docs in Octopus) - servizio win, non avviare manualmente

- Gesdoc Kofax (in IIS Gesdoc) - deploy manuale

- Gesdoc MetadataProducer - deploy manuale *E:\services\Gesdoc.MetadataProducer\GesDoc.Service.exe*

- Gesdoc DocumentProcessing - deploy manuale *E:\services\GeFin.Documentation.DocumentProcessing\GesFin.Documentation.DocumentProcessing.Host.exe* - eseguire con permessi di amministratore

- Gesdoc Scanner (3 istanze attualmente attive - NB: un eseguibile differente per ogni istanza) - deploy manuale *E:\services\Gesdoc.Scanner\GesFin.Documentation.Scanner.exe* *E:\services\Gesdoc.Scanner.ScanGesdoc2\GesFin.Documentation.Scanner.exe* *E:\services\Gesdoc.Scanner.ScanGesdoc3\GesFin.Documentation.Scanner.exe*

- Gesfin.Consultants.Server - deploy automatico (Project GesFin.Consultants in Octopus)

 - Rabbit di Produzione - management http://192.168.1.158:15672/#/ - configurate code per *evolution, gesdoc, gesdoc-kofax, gesfin 1 e gesfin 3*


## **192.168.1.145 - PRODSQL01**

 - database Robinhood (sql)



## **192.168.1.146 - PRODFE01**
 
 - Gesfin 1 (applicazione web Robinhood) - deploy manuale

 - Portale banca BPM/BancoPop - *https://sviluppo.bpmnsa.it/* (in IIS sito GesfinBank) - deploy manuale

 - Portale banca BVS - *http://192.168.1.146:3000* (in IIS sito GesFin.Bank.BVS) - deploy manuale

 - ACL (servizio di pubblicazione messaggi modifiche db Robinhood verso l'esterno) *D:\Services\CodicePlastico.RobinHood.ACL\CodicePlastico.RobinHood.ACL.exe* - deploy manuale

 - Evolution (servizio di utility di G1) *D:\Services\RobinHood.Evolution\CodicePlastico.RobinHood.EvolutionRunner.exe* - deploy manuale

 - Integration (servizio di ricezione messaggi di interesse per aggiornare dati di Robinhood dal mondo esterno) *D:\Services\RobinHood.Integration\CodicePlastico.RobinHood.Integration.exe* - deploy manuale

 -  GesFin.Banks.BPM.Integration (servizio di ricezione messaggi dal mondo esterno per aggiornamento portale BPM/BancoPop) *D:\Services\Gesfin.Banks.BPM.Integration\GesfinBank.Integration.Runner.exe* - deploy manuale

 - G2Activations (attivazione notturna di G2 per i nuovi appuntamenti) *D:\Services\G2Activations\CodicePlastico.RobinHood.G2Activations.exe* - deploy manuale

 - GesFin Email - deploy automatico, per avviare manualmente da prompt eseguito con permessi di amministratore *pm2 start D:\Services\GesFin.Emails\src\app.js*

## **192.168.1.106 - PRODFE02**
 - Gesfin 1 (applicazione web Robinhood) - deploy manuale

 - ApiService (servizio per esporre api dei dati di Robinhood) *D:\services\CodicePlastico.RobinHood.ApiService\CodicePlastico.RobinHood.ApiService.exe* - eseguire con permessi di admin - deploy manuale

 - GesFin.Settings.Api (servizio che espone api per recupero di dati di settings) *D:\services\GesFin.Settings.Api\GesFin.Settings.Api.exe* - eseguire con permessi di admin - deploy manuale

 - GesFin.Settings.Api (servizio che espone api legate ai fascicoli collegati) *D:\services\GesFin.Business.Api\GesFin.Business.Api.exe* - eseguire con permessi di admin - deploy manuale

 - Workflow (RobinHood.Server) (servizio di utility per G1) *D:\services\RobinHood.Server\CodicePlastico.RobinHood.WorkflowRunner.exe*

## **192.168.1.137 - SRVIISA**
 - Gesfin 2 (in IIS CodicePlastico.Gesfin2.Web) - deploy automatico (Project GesFin2 in Octopus)
 
 - Gesfin2 Service (in IIS CodicePlastico.Gesfin2.Services) - deploy automatico con Gesfin2 (Project GesFin2 in Octopus)
 
 - Runny Server (pacchetti deploy produzione applicativo consulenti - littleJohn) (in IIS Runny.Server) - deploy automatico

## **192.168.1.104**
Server di rabbit - management http://192.168.1.104:15672/#/queues - configurate code per *portale BPM, portale BVS, Softeco, Marketing, Sales*

## **172.16.16.32 - SRVReporting**
Server db dei report.
È configurato uno scheduler di Windows (ETL - datawarehouse) per l'allineamento del db report con gli aggiornamenti del db applicativo di Robinhood.
Lo scheduler è così configurato:

- alle 13.20 il lunedì, martedì, mercoledì, giovedì, venerdì e sabato (**nb in caso di deploy di Robinhood con modifiche alla struttura del db, potrebbe essere necessario disabilitare l'esecuzione automatica del job, in modo da evitare problemi nell'allineamento. Al termine del deploy , allineare la struttura del db report - si devono allineare le sole modifiche alle tabelle impattate dai report - e eseguire il run manualmente dalla console dei task scheduler di windows. Attenzione nel db dei report non portare reference e constraint, perchè non necessari ed anzi dannosi**); 

- alle 18.20 il lunedì, martedì, mercoledì, giovedì e venerdì;

- alle 20.30 il lunedì, martedì, mercoledì, giovedì e venerdì

Ogni modifica alla schedulazione degli allineamenti del db report deve essere assolutamente concordata con Marco, per evitare problemi nell'invio report automatici alle banche.

Le tabelle SQL Server e le collection Mongo sottoposte a sincronizzazione sono censite nel progetto (https://github.com/CodicePlastico/GesFin.Reporting.Scripts)[https://github.com/CodicePlastico/GesFin.Reporting.Scripts].

## MONGO
[Configurazioni delle repliche di Mongo](Infrastruttura_MongoDb)
_______________________________________________________________________________________________________________________________________

**TEST**
*192.168.1.182*  (TESTFE01)
 - Mail
 - Backoffice
*192.168.1.176* 
 - database RobinHood
 - applicazione web (gesfin1 aka RobinHood)
 - applicazione server (workflow runner)
 - applicazione server (evolution runner)
 - GesfinBank web (l'applicazione e' accessibile sulla porta 8080)
 - integration GesfinBank (servizio per l'invio mail del portale e per la sincronizzazione gesfin -> portale)

*192.168.1.147*
 - applicazione web (gesfin2)
 - porta 8080: wcf services (gesfin2)
 - porta 27100: mongodb G2
 - porta 27200: mongodb G3 (event store, command store, denormalizers, file system) - mongodb Gesdoc

*192.168.1.162*
 - applicazione web (gesfin3)
 - porta 3000: Gesdoc web
 - porta 8080: wcf services (gestione comandi per gesfin3)
 - servizio "process runner"
 - servizio "long running"
 - servizio "denormalizer"

*TESTSQL01 (192.168.1.176)*
 - database RobinHood ([Secrets](Infrastruttura_Secrets))

...