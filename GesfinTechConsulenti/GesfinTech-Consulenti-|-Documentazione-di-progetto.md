## Terms of Reference
Nell'ottica di implementare una piattaforma in Cloud, NSA ha l'esigenza di implementare una web application che consenta ai propri consulenti di avere tutte le informazioni per la gestione del cliente in modo semplice e veloce. Essendo l'applicazione web verrà data la possibilità ai consulenti di gestire il cliente mediante dispositivi laptop e tablet.    
Inoltre, l'applicativo consentirè un allineamento quasi in tempo reale tra consulenti e backoffice: ciò dovrebbe ridurre i tempi legati a chiamate, email e messaggi in chat necessari per mantenere l'allineamento tra i reparti.     
I consulenti sono coloro che hanno il primo contatto un contatto diretto con il cliente e, seguendo lo stato di avanzamento della pratica in carico al backoffice, lo tengono informato.    

## Business case
Attualmente i consulenti utilizzano un'applicazione desktop (Codice Plastico codename [LittleJohn](https://gitlab.com/codiceplastico/NsaGroup/littlejohn)) che consente la gestione del cliente.     
L'obiettivo di questo progetto è quello di fornire al consulente un'applicazione web che inizialmente fornisca al consulente le funzionalità del vecchio applicativo con l'aggiunta del modulo _preventivatore_. Il _preventivatore_ consente al consulente di produrre diverse proposte di contratto. Oggi il consulente utilizza i _file di rating_ (la versione in uso al 08-10-2020 è la seguente: [NUOVO_Rating_AMMISSIBILE____CD.xlsx](uploads/bf14e29f840f6ff9a4e9e186f2c79be8/NUOVO_Rating_AMMISSIBILE____CD.xlsx)) che opportunamente configurato fornisce al consulente tutti i dati necessari a formulare una proposta. Purtroppo le logiche del file di rating sono ben note a consulenti inseriti da anni nelle logiche di NSA Group, mentre sono un ostacolo per i nuovi consulenti. Da qui la necessità di inserire il preventivatore, rivisto a livello di utilizzo ma non di logiche, già all'interno della prima release.

## Management Approach Definition (MAD)
..._Work in progress_...    
- [ ] Canali di comunicazione
- [ ] Stakeholder
- [ ] Constraints
- [ ] Analisi
- [ ] Meeting notes

## Solution Architecture Definition (SAD)
..._Work in progress_...    
- [ ] Frontend - Gateway - API backend?
- [ ] Service Bus?
- [ ] Allineamento/dipendenze da altri applicativi?

## Development Approach Definition (DAD)
..._Work in progress_...      
- [ ] Chi farà i test?
- [ ] Dove scriviamo che test fare?
- [ ] Tool utilizzati (backend e frontend)
- [ ] Definizione best practice per l'implementazione frontend, api backend e gateway
- [ ] Boards

## Prioritized Requirements List (PRL)
..._Work in progress_...      
[Stories](GesfinTechConsulenti/GesfinTech-Consulenti-%7C-Documentazione-di-progetto/PRL)

| Release | MoSCoW | Status | Story | Description|      
| ------ | ------ | ------ | ------ | ------ |      
| 1 | MUST HAVE | TODO | [US1](GesfinTechConsulenti/GesfinTech-Consulenti-%7C-Documentazione-di-progetto/PRL/GesfinTech-Consulenti-%7C-US1) | Come Consulente, devo poter essere allineato sul calendario dei miei appuntamenti |     
| 1 | MUST HAVE | TODO | US2 | Come consulente, devo potermi loggare nell'applicazione e vedere informazioni del mio profilo |     
| 1 | MUST HAVE | TODO | US3 | Come consulente, devo poter visualizzare e gestire le note, personali e di sistema, legate a fascicoli (attività) ed aziende |     
| 1 | MUST HAVE | TODO | US4 | Come consulente, devo poter visualizzare e gestire gli stati del fascicolo (attività) e poter collaborare con il backoffice |
| 1 | MUST HAVE | TODO | US5 | Come consulente, devo poter visualizzare e gestire i dati dell'azienda del cliente |     
| 1 | MUST HAVE | TODO | US6 |Come Consulente, devo poter visualizzare le informazioni legate alle filiali delle banche associate a fascicoli (attività) in gestione |     
| 1 | MUST HAVE | TODO | US7 | Come Consulente, devo poter, in autonomia, generare preventivi differenti basati su logiche aziendali (_preventivatore_) |
| 1 | MUST HAVE | TODO | Us8 | Come Consulente, devo poter generare i documenti banca firmati tramite Namirial | 
 
## Delivery plan
[Release 1 - 15 Dicembre 2020](GesfinTechConsulenti/Documentazione-di-progetto-GesfinTech-Consulenti/Release1)