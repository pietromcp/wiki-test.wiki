**PROD**
*192.168.1.132*
- porta 27200  → Mongo Gesfin3 - Mongo Gesdoc
- porta 27100 → Mongo Gesfin2 

*192.168.1.158*
- porta 8080: IIS 
- porta 80: Web (gesfin3)
- porta 3000: Gesdoc web
- scan

*192.168.1.145*
- database Robinhood (sql)
- applicazione server (workflow runner)

*192.168.1.146*
*192.168.1.106*
- applicazione web (gesfin1)
- nservice bus host (evo)

*192.168.1.137*
- apppliazione web (gesfin2)
- porta 8080: wcf services (gesfin2)
- LJ nuget

*https://sviluppo.bpmnsa.it/*
- GesfinBank


**TEST**
*192.168.1.178* 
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