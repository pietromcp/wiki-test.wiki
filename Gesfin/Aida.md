# N.B. Importazione manuale VS Importazione tramite job SQL
Le ultime importazioni sono state eseguite tramite l'esecuzione di un job SQL pianificata per il fine settimana, non più "manualmente" come in passato.

# Fase di test/verifica dei files da importare
1. Collegarsi al server 192.168.1.176
2. Copiare dal server 192.168.1.155 (PRODSQL03.nsa.local) la cartella contenente i file `.csv` da importare si trova sul desktop (viene predisposta da NSA) con un nome "parlante". (se può servire, per copiare i files dal 155 al 176, da esplora risorsa accedere a `\\192.168.1.176\c$\Users\admincp\Desktop` e copiare la cartella) 
3. Cancellare da  `D:/Robinhood.Server/Data` i file già presenti nella cartella relativi a un'importazione precedente (vedi nomi file al punto 5) 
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
NB: il file CCIAA_precedenti.csv non viene rinominato
6. Accedendo in Remote Desktop alla 176, aprire Management Studio e lanciare il job *AIDA* sotto SQL Server Agent. Se il job, che normalmente impiega ore a completare l'esecuzione, termina con successo è possibile procedere con la schedulazione del job in produzione (vedi punto successivo).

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
   - ricalcolo aziende con esponenti/partecipate/partecipanti/partecipazioni aggiornate per Softeco [link](Softeco/RicalcoloAziende)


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

