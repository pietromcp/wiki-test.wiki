 1. Collegarsi al server 192.168.1.145
 2.  La cartella contenente i file `.csv` da importare si trova sul desktop (viene predisposta da NSA) con un
      nome "parlante". 
      (vecchie istruzioni: tramite Explorer, collegarsi a 192.168.1.251 e andare al percorso 
       'aidaFtp/flussoAida/'nomeMese')
 3. Copiare i seguenti file in D:/RobinhoodServer/Data (cancellando quelli vecchi e ignorando eventuali file con nome non nell'elenco seguente):
  - `anagrafica.csv`
  - `bilancio.csv`
  - `esponenti.csv`
  - `ownershipEntities.csv`
  - `ownershipLinks.csv`
  - `ownershipLinksControl.csv`
  - `ownershipLinksIndiv.csv`
 4. Rinominare i file nel seguente modo (i nomi devono corrispondere a quelli utilizzati dalle SP):
  - anagrafica --> `C_SQL.csv`
  - bilancio --> `B_SQL.csv`
  - esponenti --> `ESP_SQL.csv`
  - ownershipEntities --> `E_SQL.csv`
  - ownershipLinks --> `L_SQL.csv`
  - ownershipLinksControl --> `LC_SQL.csv`
  - ownershipLinksIndiv --> `LI_SQL.csv`
 5. Eseguire la stored procedure `BulkImportTask`
  - **ATTENZIONE** Questa SP potrebbe metterci un po' e c'è il rischio che vada in timeout. Va eseguita **a 
     pezzi**, ovvero eseguendo separatamente le SP chiamate al suo interno.
    In particolare vengono chiamate le seguenti SP: 
      -  `BulkImportCompaniesTask` -> eseguire "tutta intera" chiamando l'`EXEC`
      -  `BulkImportBalancesTask` -> meglio aprirla ed eseguirla "a pezzi", in particolare quando si inseriscono le 
          voci di bilancio meglio lanciare 4-5 righe alla volta, perché ogni riga inserisce una voce di bilancio per
          ogni nuovo bilancio.
      - `ImportaPartecipazioniAziende`-> eseguire intera
      - `ImportaEsponenti` -> eseguire intera

Dopo aver completato l'importazione Aida, è necessario eseguire la geolocalizzazione.