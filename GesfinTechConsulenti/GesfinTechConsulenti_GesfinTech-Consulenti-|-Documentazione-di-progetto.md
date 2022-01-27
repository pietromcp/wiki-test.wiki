[_TOC_](_TOC_)

## Terms of Reference
Nell'ottica di implementare una piattaforma in Cloud, NSA ha l'esigenza di implementare una web application che consenta ai propri consulenti di avere tutte le informazioni per la gestione del cliente in modo semplice e veloce. Essendo l'applicazione web verrà data la possibilità ai consulenti di gestire il cliente mediante dispositivi laptop e tablet.    
Inoltre, l'applicativo consentirè un allineamento quasi in tempo reale tra consulenti e backoffice: ciò dovrebbe ridurre i tempi legati a chiamate, email e messaggi in chat necessari per mantenere l'allineamento tra i reparti.     
I consulenti sono coloro che hanno il primo contatto un contatto diretto con il cliente e, seguendo lo stato di avanzamento della pratica in carico al backoffice, lo tengono informato.    

## Business case
Attualmente i consulenti utilizzano un'applicazione desktop (Codice Plastico codename [LittleJohn](https://gitlab.com/codiceplastico/NsaGroup/littlejohn)) che consente la gestione del cliente.     
L'obiettivo di questo progetto è quello di fornire al consulente un'applicazione web che inizialmente fornisca al consulente le funzionalità del vecchio applicativo con l'aggiunta del modulo _preventivatore_. Il _preventivatore_ consente al consulente di produrre diverse proposte di contratto. Oggi il consulente utilizza i _file di rating_ (la versione in uso al 08-10-2020 è la seguente: [NUOVO_Rating_AMMISSIBILE____CD.xlsx](uploads/bf14e29f840f6ff9a4e9e186f2c79be8/NUOVO_Rating_AMMISSIBILE____CD.xlsx)) che opportunamente configurato fornisce al consulente tutti i dati necessari a formulare una proposta. Purtroppo le logiche del file di rating sono ben note a consulenti inseriti da anni nelle logiche di NSA Group, mentre sono un ostacolo per i nuovi consulenti. Da qui la necessità di inserire il preventivatore, rivisto a livello di utilizzo ma non di logiche, già all'interno della prima release.

## Management Approach Definition (MAD)

### Roadmap
Di seguito la roadmap definita e presentata al cliente:      
https://drive.google.com/drive/folders/1dVsHrAWswMSOvsXeXpXliIMNU1TTZTHm?usp=sharing

### Analisi e Presentazioni
Di seguito il link alla cartella che contiene le presentazioni e le analisi condivise con il cliente:      
https://drive.google.com/drive/folders/1zr-hTNJd5qxVEr_tjNnN8A1-mRlQ59sX?usp=sharing

### Canali di comunicazione
Per la comunicazione con il cliente si utilizzerà il canale Email.   
Per comunicazioni interne per lo sviluppo, i chiarimenti, il coordinamento e qualunque attività relativa al progetto è stato creato il seguente canale Slack: **#nsa-release-applicativoconsulenti**

### Meeting notes
Le meeting notes specifiche del progetto o quelle in cui il progetto viene menzionato sono disponibili qui:      
https://drive.google.com/drive/search?q=applicativo%20consulenti%20parent:1P4Z2WL9TfcrphRvIskiPOM7PNiQTXwzS 

..._Work in progress_...    
- [ ] Stakeholder
- [ ] Constraints

## Solution Architecture Definition (SAD)
..._Work in progress_...    
- [ ] Frontend - Gateway - API backend?
- [ ] Service Bus?

### Indirizzi applicazione
- TEST: [https://test.caiman.nsa.local/](https://test.caiman.nsa.local/)
- PROD: ...

### Dipendenze da altri applicativi
- Gesfin2, per la sezione Scheda Cliente    
- Mercury, per la firma con Namirial      
- Vega, per la generazione dei documenti
- Universe, per la raccolta dei DockerFile

## Development Approach Definition (DAD)

### Boards
- "Epics" in backlog: https://gitlab.com/codiceplastico/NsaGroup/backlog-nsa/-/boards?scope=all&utf8=%E2%9C%93&label_name[]=NuovoApplicativoConsulenti
- Frontend: https://gitlab.com/codiceplastico/NsaGroup/caiman.frontend      
- Backend: https://gitlab.com/codiceplastico/NsaGroup/caiman.backend

### Mockups
I mockups condivisi col cliente sono disponibili qui:     
https://drive.google.com/drive/folders/1dVsHrAWswMSOvsXeXpXliIMNU1TTZTHm?usp=sharing     

Il progetto Figma è disponibile qui:        
https://www.figma.com/file/lLn9tx3MrnCWCpjTDNA1Ya/Applicativo-Consulenti-7    

La presentazione Figma è disponibile qui:        
https://www.figma.com/proto/lLn9tx3MrnCWCpjTDNA1Ya/Applicativo-Consulenti-7    

### Swagger
- TEST: [https://test.caiman.nsa.local/swagger](https://test.caiman.nsa.local/swagger)

### Solution Development Team
- Frontend: Claudio, Davide e Maddalena        
- Backend1: Valeria ed Anna Maria       
- Backend2: Alessandro Maffi ed Antonio       
- Backend3: Gianni, Enrico e Gaetano       

### Tecnologie

#### Backend

- Versione .net utilizzata: [5.0.100-rc.1.20452.10](https://dotnet.microsoft.com/download/dotnet/5.0)   
- [Visual Studio 2019 Preview 16.8](https://visualstudio.microsoft.com/it/thank-you-downloading-visual-studio/?sku=professional&ch=pre&rel=16)   
- [GitLab Pipeline](https://gitlab.com/codiceplastico/NsaGroup/caiman.backend/-/pipelines) 
- Docker & Docker Swarm      
- ClosedXML.Excel

#### Frontend
- [Readme Caiman Frontend](https://gitlab.com/codiceplastico/NsaGroup/caiman.frontend/-/blob/master/README.md)
- [Pratiche generali di Angular](https://gitlab.com/codiceplastico/angular-practices)

..._Work in progress_...      
- [ ] Chi farà i test?
- [ ] Dove scriviamo che test fare?
- [ ] Tool utilizzati (backend e frontend)
- [ ] Definizione best practice per l'implementazione frontend, api backend e gateway

## Prioritized Requirements List (PRL)
[Stories](GesfinTechConsulenti/GesfinTech-Consulenti-%7C-Documentazione-di-progetto/PRL)
 
## Delivery plan
### Release 1
- Data di rilascio: 18 Novembre 2020
- Environment: TEST
- Features:
    - Sezione Calendario
    - Sezione Filiali

### Release 2
- Data di rilascio: ...
- Environment: TEST
- Features:
    - ...