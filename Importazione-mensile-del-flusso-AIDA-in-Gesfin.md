# Panoramica
Mensilmente, NSA ci fornisce un'esportazione da AIDA, un servizio sviluppato da terzi che raccoglie informazioni complete sulle società in Italia. Tale esportazione contiene informazioni aggiornate su anagrafica, bilanci ed esponenti delle azienda italiane.

L'esportazione è formata da 8 file CSV che hanno un peso complessivo di circa 2GB e sono situati tipicamente (dalla dismissione del server 131) in una cartella sul server `192.168.1.125` (`srvrdp-2019`). NSA ci comunica, aprendo una issue, in quale specifica directory si trovano.

# Checklist
I file CSV devono essere importati in Gesfin, seguendo questi passi:

1. [Importare i file CSV in ambiente di test](#1-importare-i-file-csv-in-ambiente-di-test);
2. [Informare NSA sul numero di nuove aziende e nuovi bilanci importati in test e chiedere conferma a procedere con l'importazione in produzione](#2-informare-nsa-sullesito-dellimportazione-in-test);
3. [Importare i file CSV in ambiente di produzione, fuori orario lavorativo](#3-importare-i-file-csv-in-ambiente-di-produzione-fuori-orario-lavorativo);
4. [Informare NSA sull'effettivo numero di nuove aziende e nuovi bilanci importati in produzione e chiudere la issue](#4-informare-nsa-sullesito-dellimportazione-in-produzione);
5. [Eseguire le azioni successive](#5-passaggi-successivi).

Segue il dettaglio dei 5 passi elencati.

# 1. Importare i file CSV in ambiente di test
L'ambiente di test, in questo caso, è costituito dal database `RobinHood` che si trova su un'istanza Sql Server ospitata sulla macchina `TESTSQL01.nsa.local` (192.168.1.176). Collegarsi via Desktop Remoto a questa macchina e svolgere i seguenti punti:

1. Aprire la directory `D:/Robinhood.Server/Data` ed eliminare gli eventuali file CSV già presenti perché usati per un'importazione precedente. È possibile eliminarli eseguendo il file `clean_folder.cmd`;

2. Collegarsi alla macchina 192.168.1.125. Nella cartella `C:/SW_CP/FLUSSO AIDA`, denominata Flusso Aida ove sono ubicati in files del nuovo flusso e copiare-incollare i seguenti 8 file CSV in `D:/Robinhood.Server/Data` (tralasciare i file non in elenco);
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
    * `Name`: scegliere un nome parlante, come `20220502 - importazione AIDA aprile 2022`. Attenzione: è importante che il nome sia univoco cross-job;
    * `Schedule type`: `One time`;
    * `Enabled`: spuntato;
    * `Date`/`Time`: aggiungere giusto un minuto alla data ora corrente.

    Cliccare OK e attendere l'avvio automatico del bob alla data/ora impostata. Il job eseguirà la stored procedure `dbo.BulkImportTask` che leggerà i file CSV per importarli in tabelle.

    <img width="500" src="https://user-images.githubusercontent.com/97305465/166222769-2ba60515-184b-4644-ae83-99e41987fb7c.png">

In alternativa, è possibile creare uno *schedule* ed associarlo al job d'interesse mediante i seguenti comandi T-SQL:
```
declare @the_uid uniqueidentifier;
declare @the_id int;

EXEC msdb.dbo.sp_add_schedule
	@schedule_name = N'AIDA_TEST_anno_mese'   
     ,  @enabled =  1
     ,  @freq_type =  1  
     ,  @active_start_date =  yyyyMMdd    
     ,  @active_end_date =  99991231    
     ,  @active_start_time =  HHmmss    
     ,  @active_end_time =  235959    
     ,  @schedule_uid =  @the_uid OUTPUT 
     ,  @schedule_id =  @the_id OUTPUT  ;
     
-- select @the_uid, @the_id

EXEC msdb.dbo.sp_attach_schedule  
      @job_name = 'AIDA',
      @schedule_id = @the_id
```

6. Monitorare il completamento del job
L'esecuzione potrebbe richiedere da 40 minuti a svariate ore, in base alla mole di dati da processare. È possibile capire se il job sia ancora in esecuzione o se sia terminato facendo doppioclick sul `Job Activity Monitor`.

    <img width="500" alt="image" src="https://user-images.githubusercontent.com/97305465/166223548-634f3942-86b8-4f8a-9972-b10d00aa99a3.png">

Lo stato di esecuzione e l'esito del job possono essere verificati anche mediante le seguenti query:

```
-- Monitoraggio esecuzioni correnti: nessun risultato a job concluso
SELECT *
FROM 
    msdb.dbo.sysjobs_view job
JOIN
    msdb.dbo.sysjobactivity activity
ON 
    job.job_id = activity.job_id
WHERE activity.start_execution_date is not null
and activity.stop_execution_date is null
and job.name = 'AIDA'
order by activity.start_execution_date desc

-- History esecuzioni JOB, con durata ed esito
select SJH.run_date, SJH.run_time, SJH.run_duration,  CASE WHEN SJH.run_status=0 THEN 'Failed'
                     WHEN SJH.run_status=1 THEN 'Succeeded'
                     WHEN SJH.run_status=2 THEN 'Retry'
                     WHEN SJH.run_status=3 THEN 'Cancelled'
               ELSE 'Unknown' 
          END [Job Outcome], *
FROM   msdb.dbo.sysjobhistory SJH 
JOIN   msdb.dbo.sysjobs SJ 
ON     SJH.job_id=sj.job_id 
WHERE  SJ.name = 'AIDA' 
order by SJH.run_date desc
```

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

> OGG: Importazione in test del flusso Aida di marzo<br>
  Ciao Marco, ciao Devis,<br>
  abbiamo importato il flusso AIDA di marzo in ambiente di test.
  L'importazione si è conclusa correttamente e sono stati importati 9664 nuovi bilanci e 165 nuove aziende.<br>
  Possiamo schedulare, se ci date conferma, l'esecuzione dell'importazione in ambiente di produzione per la serata odierna.

3. Riportare i conteggi anche nella issue.

# 3. Importare i file CSV in ambiente di produzione, fuori orario lavorativo
Dopo aver ottenuto conferma da Marco o Devis, eseguire gli stessi passi indicati al [punto 1](#1-importare-i-file-csv-in-ambiente-di-test) in produzione, con i seguenti accorgimenti:
  * La macchina a cui collegarsi via Desktop Remoto è quella di produzione: `PRODSQLROBINHOOD.nsa.local` (192.168.1.113);
  * Nello scheduling del job `AIDA` impostare una data/ora **fuori dall'orario lavorativo, ad esempio la sera alle 21.30**.

# 4. Informare NSA sull'esito dell'importazione in produzione
Al termine del job, il giorno lavorativo seguente:
1. eseguire gli stessi passi eseguiti in fase di test ([punto 2](#2-informare-nsa-sullesito-dellimportazione-in-test)) ma rivolgendo le query di conteggio al db `RobinHood` di produzione ospitato su `PRODSQLROBINHOOD.nsa.local` (192.168.1.113);
2. inviare l'email a Marco e Devis per confermare l'avvenuta importazione in produzione e comunicare i conteggi;
3. riportare i conteggi anche nella issue;
4. spostare la issue in approvato, chiuderla e archiviarla.

# 5. Passaggi successivi
Dopo aver completato l'importazione Aida, è necessario eseguire due cose:
   - la geolocalizzazione Roma-Milano [link](GeolocROMI)
   - ricalcolo aziende con esponenti/partecipate/partecipanti/partecipazioni aggiornate per Softeco [link](Softeco_RicalcoloAziende)
   - dalle importazioni AIDA di luglio 2022, cioè da quando è entrata in produzione la regola ammisibilità banca di Aidexa, al termine di AIDA è necessario uno step ulteriore manuale (spiegato in questa card tech https://github.com/CodicePlastico/tech/issues/124), che vorremmo automatizzare, di cui per ora si è sempre occupata VALE. 

# Query utili
Segue un elenco di query per la verifica i dati importati, nel caso si siano verificati problemi.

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

