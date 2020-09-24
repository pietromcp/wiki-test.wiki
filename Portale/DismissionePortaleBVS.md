In data 24/09/2020 è stato dismesso l'acceso esterno alla rete Nsa del portale BVS.
Il portale (sia di produzione sia di test) è ancora raggiunbile dalla rete interna ([qui i puntamenti](https://gitlab.com/codiceplastico/NsaGroup/backlog-nsa/-/wikis/Elenco-applicativi))

 [x] disattivazione utenze banca di accesso al portale (db `bvs` cancellazione documenti da collection Mongo `utenti`)

- [ ] rimozione di tutte le configurazioni di sincronizzazione     
   **RABBIT 192.168.1.158 - VH gesfin1**   
    - [x] eliminare binding di tutti i messaggi (`GesFin.ChangeTracking.Global.Messages:ICompanyFileExtensionRowModified_v1`, `GesFin.ChangeTracking.Global.Messages:ICompanyFileRowModified_v1`, `GesFin.ChangeTracking.Global.Messages:IListReportBancheRowModified_v1`) della coda `bankBVS.integration.shovel`
     - [ ] cancellare shovel `gesfin1ToBankBVS_integration`  
     - [ ] cancellare coda `bankBVS.integration.shovel`     
      **RABBIT 192.168.1.104**    
     - [ ] eliminare virtual host `bank.BVS` 
     - [ ] cancellare utente `bvs`

- [x] stoppare servizio `GesFin.Banks.BVS.Integration` (VM .146 - il servizio non sarà più necessario) 

- [x] disattivazione dell'indirizzo https://sviluppo.bvsnsa.it (per questo chiederemo a Massimo Scarabelli di rimuovere la registrazione del DNS). Il portale resterà raggiungibile per utente admin Nsa dalla rete interna Nsa.

- [x] cancellazione BVS dalle banche abilitate al portale (migration 878 - db robinhood)