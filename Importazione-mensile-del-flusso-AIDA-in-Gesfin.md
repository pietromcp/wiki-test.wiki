# Panoramica
Mensilmente, NSA ci fornisce un'esportazione da AIDA, un servizio sviluppato da terzi che raccoglie informazioni complete sulle società in Italia. Tale esportazione contiene informazioni aggiornate su anagrafica, bilanci ed esponenti delle azienda italiane.

L'esportazione è formata da 8 file CSV che hanno un peso complessivo di circa 2GB e sono situati in una sottodirectory della share di rete `\\192.168.1.131\scambio`. NSA ci comunica, aprendo una issue, in quale specifica directory si trovano, ad esempio `\\192.168.1.131\scambio\Aida Aprile 2022`.

# Checklist
I file CSV devono essere importati in Gesfin, seguendo questi passi:

1. Importare i file CSV in ambiente di test;
2. Informare NSA sul numero di nuove aziende e nuovi bilanci importati in test e chiedere conferma a procedere con l'importazione in produzione;
3. Importare i file CSV in ambiente di produzione, fuori orario lavorativo;
4. Informare NSA sull'effettivo numero di nuove aziende e nuovi bilanci importati in produzione e chiudere la issue.

Segue il dettaglio dei 4 passi elencati.

# 1. Importare i file CSV in ambiente di test
L'ambiente di test, in questo caso, è costituito dal database `RobinHood` che si trova su un'istanza Sql Server ospitata sulla macchina `TESTSQL01.nsa.local` (192.168.1.176). Collegarsi via Desktop Remoto a questa macchina e svolgere i seguenti punti:

1. Aprire la directory `D:/Robinhood.Server/Data` ed eliminare gli eventuali file CSV già presenti perché usati per un'importazione precedente. È possibile eliminarli eseguendo il file `clean_folder.cmd`;

2. Collegarsi alla share di rete indicata da NSA, ad esempio `\\192.168.1.131\scambio\Aida Aprile 2022` e copiare-incollare i seguenti 8 file CSV in `D:/Robinhood.Server/Data` (tralasciare i file non in elenco);
    * `anagrafica.csv`
    * `bilancio.csv`
    * `CCIAA_precedenti.csv`
    * `esponenti.csv`
    * `ownershipEntities.csv`
    * `ownershipLinks.csv`
    * `ownershipLinksControl.csv`
    * `ownershipLinksIndiv.csv`

3. Rinominare i file nel seguente modo. È possibile rinominarli velocemente eseguendo il file `prepare.cmd`:
    * `anagrafica.csv` --> `C_SQL.csv`
    * `bilancio.csv` --> `B_SQL.csv`
    *  `CCIAA_precedenti.csv` --> non deve essere rinominato
    * `esponenti.csv` --> `ESP_SQL.csv`
    * `ownershipEntities.csv` --> `E_SQL.csv`
    * `ownershipLinks.csv` --> `L_SQL.csv`
    * `ownershipLinksControl.csv` --> `LC_SQL.csv`
    * `ownershipLinksIndiv.csv` --> `LI_SQL.csv`

4. Aprire Sql Server Management Studio, espandere `Sql server Agent` -> `Jobs` e fare doppioclick sul job `AIDA` per aprirne le proprietà.
    <img width="500" alt="image" src="https://user-images.githubusercontent.com/97305465/166222255-368804f4-8a72-441b-a484-5eaf27d084b9.png">

5. Cliccare la sezione `Schedules` nelle proprietà del Job, che mostra le sue pianificazioni. Cliccare `New` per crearne una nuova e indicare quanto segue:
    * `Name`: scegliere un nome indicativo, come `AIDA_test_2022_aprile`;
    * `Schedule type`: `One time`;
    * `Enabled`: spuntato;
    * `Date`/`Time`: aggiungere giusto un minuto alla data ora corrente.

    Cliccare OK e attendere l'avvio automatico del Job alla data/ora impostata.

    <img width="500" src="https://user-images.githubusercontent.com/97305465/166222769-2ba60515-184b-4644-ae83-99e41987fb7c.png">

6. Monitorare il completamento del job
L'esecuzione potrebbe richiedere da 40 minuti a svariate ore, in base alla mole di dati da processare. È possibile capire se il job sia ancora in esecuzione o se sia terminato facendo doppioclick sul `Job Activity Monitor`.

    <img width="500" alt="image" src="https://user-images.githubusercontent.com/97305465/166223548-634f3942-86b8-4f8a-9972-b10d00aa99a3.png">

7. (Opzionale) Al termine del job, è possibile sapere quanto tempo ha impiegato facendo tasto destro sul job `AIDA` e selezionando `View History`. La durata sarà indicata in basso, nel riquadro dei dettagli.

   <img width="362" alt="image" src="https://user-images.githubusercontent.com/97305465/166224139-ff846f69-5157-4d02-a644-45a7a08d3d15.png">

# 2. Informare NSA sull'esito dell'importazione in test
1. A job terminato, aprire Sql Server Management Studio sulla macchina di test `TESTSQL01.nsa.local` (192.168.1.176) ed eseguire le seguenti due query nel db `RobinHood` per ottenere, rispettivamente, il conteggio dei nuovi bilanci e delle nuove aziende importate.

```
SELECT COUNT(*) FROM Staging.Balances WHERE IsNew = 1;
SELECT COUNT(*) FROM Staging.Companies WHERE IsNew = 1;
```

2. Inviare un'email a Marco Zanaglio e Devis Sertori, includendo anche `gesfin@codiceplastico.com` in CC, per informarli dei conteggi ottenuti.
Contestualmente, chiedere conferma per l'importazione in produzione (fuori orario lavorativo).

> Ogg: Importazione in test del flusso Aida di marzo<br><br>
  Ciao Marco, ciao Devis,<br>
  abbiamo importato il flusso AIDA di marzo in ambiente di test.
  L'importazione si è conclusa correttamente e sono stati importati 9664 nuovi bilanci e 165 nuove aziende.<br>
  Possiamo schedulare, se ci date conferma, l'esecuzione dell'importazione in ambiente di produzione per la serata odierna.

# Fase preparatoria
1. Collegarsi al server 192.168.1.155 (PRODSQL03.nsa.local)  
2.  La cartella contenente i file `.csv` da importare si trova sul desktop (viene predisposta da NSA) con un nome "parlante".  
3. Cancellare da  `D:/Robinhood.Server/Data` i file già presenti nella cartella relativi a un'importazione precedente (vedi nomi file al punto 5)  (**è possibile utilizzare il file `clean_folder.cmd` per eliminare i file**): 
4. Copiare i file seguenti (tralasciare file non in elenco) in `D:/Robinhood.Server/Data`:  
    * `anagrafica.csv`
    * `bilancio.csv`
    * `esponenti.csv`
    * `ownershipEntities.csv`
    * `ownershipLinks.csv`
    * `ownershipLinksControl.csv`
    * `ownershipLinksIndiv.csv`  


5. Rinominare i file nel seguente modo (i nomi devono corrispondere a quelli utilizzati dalle SP) (**è possibile utilizzare il file `prepare.cmd` per rinominare i file**):  
    * anagrafica --> `C_SQL.csv`
    * bilancio --> `B_SQL.csv`
    * esponenti --> `ESP_SQL.csv`
    * ownershipEntities --> `E_SQL.csv`
    * ownershipLinks --> `L_SQL.csv`
    * ownershipLinksControl --> `LC_SQL.csv`
    * ownershipLinksIndiv --> `LI_SQL.csv`    


# Passaggi

## Importazione tramite job eseguito nel weekend (modalità correntemente utilizzata)
Tramite Microsoft SQL Management Studio pianificare una esecuzione del job **AIDA** per il fine settimana.   
Nota: per schedulare il job è necessario entrare nelle Properties del job, schedules e poi NEW. Ricordarsi di impostare uno scheduling "One Time" e dare un nome **univoco e parlante** allo scheduling, questo perchè il nome dello scheduling è cross-job, quindi se esistesse un altro scheduling con il medesimo nome, esso acquisirebbe lo scheduling che stiamo impostando. Quindi tipicamente è meglio dare un nome come "20220117 - importazione aida dicembre 2021"

Solitamente viene eseguito il **sabato pomeriggio alle 15.30**.

Non ci sarà bisogno di alcun intervento manuale, in quanto gli step del job corrispondono alle varie fasi della SP `dbo.BulkImportTask`

Al termine dell'esecuzione è possibile verificare, nella cronologia del job, che i passaggi siano terminati correttamente.

### Passaggi successivi
Dopo aver completato l'importazione Aida, è necessario eseguire due cose:

   - la geolocalizzazione Roma-Milano [link](GeolocROMI)
   - ricalcolo aziende con esponenti/partecipate/partecipanti/partecipazioni aggiornate per Softeco [link](Softeco_RicalcoloAziende)


## Importazione _manuale_ flusso AIDA (deprecated)
### **N.B.** 
Prima di inziare l'importazione avvisare Marco, così come al termine dell'importazione. In questo modo Marco può informare gli operatori che ci sono delle modifiche in corso e che potrebbero visualizzare dei dati "parziali" (l'importazione avviene gradualmente e può capitare che gli operatori "interferiscano" con l'importazione dei nuovi dati relativi ad aziende e bilanci andando, per esempio, a modificare bilanci non ancora del tutto inseriti)

### Procedimento

1. Eseguire la stored procedure `BulkImportTask` -  **ATTENZIONE** Questa SP potrebbe metterci un po' e c'è il rischio che vada in timeout. Va eseguita **a pezzi**, ovvero eseguendo separatamente le SP chiamate al suo interno.  
     In particolare vengono chiamate le seguenti SP (**Durante l'esecuzione "manuale" delle SP utilizzare le query riportate di seguito per fare alcune verifiche**):  
      -  `BulkImportCompaniesTask` -> eseguire "tutta intera" con `EXEC dbo.BulkImportCompaniesTask`
      -  `BulkImportBalancesTask` -> aprirla ed eseguirla "a pezzi", in particolare quando si inseriscono le voci di bilancio lanciare 4-5 righe alla volta (valutare in base al numero totale di bilanci importati, perché ogni riga inserisce una voce di bilancio per ogni nuovo bilancio)
      - `ImportaPartecipazioniAziende`-> eseguire intera
      - `ImportaEsponenti` -> eseguire intera  
      - *Eseguire anche le istruzioni che seguono le 4 SP*  

#### Query utili
```sql
 -- query verifica importazione aziende (modificare il numero 5000 con numero aziende 
 -- inserite risultanti da exec sp bulkImportCompaniestask)
 SELECT TOP 5000 * FROM Companies
 order by CreationDate desc

 --query verifica inserimento bilanci
 select * from BalanceHeaders 
 where id in (select id from Staging.Balances)

 select * from BalanceItems 
 where BalanceHeaderId in (select id from staging.Balances)
 and BalanceKeyId > 403
 order by BalanceKeyId

 --query di controllo per verificare che nessun operatore stia intervenendo 
 --sui dati di bilancio che si stanno importando
 select * from BalanceItems
 where BalanceHeaderId in (select id from staging.Balances)
 and UserId <> 1

 -- query verifica importazione partecipazioni aziende 
 SELECT * FROM LinkedCompanies 
 ORDER BY CreationDate DESC

 SELECT * FROM LinkedOtherCompaniesOwnedIndividualShareholders 
 where UserId = 1
 ORDER BY CreationDate DESC

 SELECT * FROM LinkedControllingShareholders 
 where UserId = 1
 ORDER BY CreationDate DESC

 -- query verifica importazione esponenti
 select * from CompanyPartners
 order by CreationDate desc
```

