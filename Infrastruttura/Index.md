**PRODUZIONE**
_____________________________________________________________________________________________________________________________________
**192.168.1.132**
- porta 27200  → Mongo Gesfin3 - Mongo Gesdoc
- porta 27100 → Mongo Gesfin2 

**192.168.1.158**
- porta 8080: IIS 
- porta 80: Web (gesfin3)
- porta 3000: Gesdoc web
- scan

**192.168.1.145**
 - database Robinhood (sql)

**192.168.1.146 - PRODFE01**
APPLICAZIONI WEB 
  - Gesfin 1 (applicazione web Robinhood) - deploy manuale
 - Portale banca BPM/BancoPop - *https://sviluppo.bpmnsa.it/* (in IIS sito GesfinBank) - deploy manuale
 - Portale banca BVS - *https://sviluppo.bvsnsa.it/* (in IIS sito GesFin.Bank.BVS) - deploy manuale

 - ACL (servizio di pubblicazione messaggi modifiche db Robinhood verso l'esterno) *D:\Services\CodicePlastico.RobinHood.ACL\CodicePlastico.RobinHood.ACL.exe* - deploy manuale

 - Evolution (servizio di utility di G1) *D:\Services\RobinHood.Evolution\CodicePlastico.RobinHood.EvolutionRunner.exe* - deploy manuale

 - Integration (servizio di ricezione messaggi di interesse per aggiornare dati di Robinhood dal mondo esterno) *D:\Services\RobinHood.Integration\CodicePlastico.RobinHood.Integration.exe* - deploy manuale

 -  GesFin.Banks.BPM.Integration (servizio di ricezione messaggi dal mondo esterno per aggiornamento portale BPM/BancoPop) *D:\Services\Gesfin.Banks.BPM.Integration\GesfinBank.Integration.Runner.exe* - deploy manuale

 - GesFin.Banks.BVS.Integration (servizio di ricezione messaggi dal mondo esterno per aggiornamento portale BVS) *D:\Services\Gesfin.Banks.Bvs.Integration\GesfinBank.Integration.Runner.exe* - deploy manuale

 - G2Activations (attivazione notturna di G2 per i nuovi appuntamenti) *D:\Services\G2Activations\CodicePlastico.RobinHood.G2Activations.exe* - deploy manuale

*192.168.1.106*


*192.168.1.137*
- apppliazione web (gesfin2)
- porta 8080: wcf services (gesfin2)
- LJ nuget




**TEST**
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
 - database RobinHood ([[Infrastruttura/Secrets]])

...