# SITUAZIONE ATTUALE

Attività non più da svolgere (l'ACL.Zero andrebbe in errore)
I bilanci si allineano in automatico grazie al fatto che vengono inseriti nella Staging.ComputeRatings alla fine della SP di importaizione AIDA.

Il job SQL che gira in produzione "RobinHood - SetUp ReadModel inserisce, per ognuno dei bilanci presenti in Staging.ComputeRatings, un messaggio di tipo "BalanceCreatedMessage" nella tabella "WorkflowMessages"-> pertanto il bilancio verrà processato e notificato a softeco

# VECCHIA SITUAZIONE

**Breve contesto**

Le risorse che attualmente dobbiamo notificare a Softeco sono le aziende e i bilanci.
In particolare il flusso di massima è il seguente: a fronte di modifiche di aziende/bilanci lato Gesfin1, il progetto GesFin.Integration.Softeco (nostro) viene notificato. In particolare all'interno di questo progetto il componente "cache" ha il ruolo di persistere queste risorse in un db separato (cache appunto) e il componente "bridge" ha il ruolo di notificare verso l'esterno (verso Softeco) le modifiche a queste risorse. Infine abbiamo il componente "api", un progetto che espone delle API affinchè Softeco possa recuperare a suo piacimento (quindi non solo quando riceve le notifiche nostre) dati su aziende e bilanci, tramite API esposte da noi.

**Architettura**

La notifica delle modifiche delle aziende (inserimento/modifica) G1-Integration.Softeco è "automatica" (abbiamo il change tracking lato Gesfin1.Acl, che produce un sms di CompanyModified, che tramite shovel arriva nel virtual host (nostro) Softeco. Abbiamo il classico concetto di versione: il messaggio contiene una versione della risorsa e nel progetto "cache" facciamo l'upsert della risorsa (aggiorniamo se risorsa maggiore dell'attuale presente in cache, ignoriamo se risorsa minore o uguale dell'attuale presente in cache, inseriamo se risorsa con tale id non presente in cache).

Per i bilanci, abilitare il change tracking era oneroso (in quanto sarebbe stato da abilitare non solo sulle testate dei bilanci ma anche sulle N voci di bilancio.. si parla di una tabella con milionate di record). Quindi attualmente per i bilanci la situazione è questa:
 - per i nuovi bilanci inseriti/modificati **da UI**: Gesfin1 notifica il workflow  con un messaggio di tipo `BalanceCreatedMessage`; il workflow (in particolare il `NotifyBalanceUpdateToSofteco` consumer) pubblica un messaggio di "BalanceModified", impostando una versione `-1` della risorsa. Lato progetto "cache": se la versione è -1 e la risorsa non esiste in cache, inserisco la risorsa con versione 0, altrimenti faccio un update dei campi, lasciando invariata la versione esistente. 
 - per i nuovi bilanci inseriti **da SQL** (cioè a fronte del flusso AIDA, unico modo attuale per creare bilanci extra UI): dobbiamo in qualche modo simulare la creazione di questi sms di BalanceModified. Quindi abbiamo creato une eseguibile (che allego al notebook just in case), che va a creare N messaggi di BalanceModified per gli id bilancio che decidiamo noi, ed in particolare va ad impostare per tutti i messaggi una versione uguale. Ma quale versione? Ad ogni importazione di AIDA, quindi ad ogni esecuzione di questo programmino, la versione va incrementata, in modo che sappiamo che vincerà sempre (quando il messaggio verrrà consumato nel progetto di "cache"). Questo programmino si chiama "ACL.Zero" e va eseguito, con le seguenti istruzioni:

**Esecuzione dell'allineamento nuovi bilanci**

 - eseguire sul database di produzione SQL le seguenti query 
```
TRUNCATE TABLE [Staging].[AclZeroBalances]

INSERT INTO Staging.AclZeroBalances (BalanceHeaderId) SELECT Id FROM Staging.Balances

-- (stiamo andando ad inserire in questa tabella ad unico uso e consumo dell'ACL Zero 
-- gli id dei bilanci per i quali vogliamo creare un messaggio di BalanceModified. 
-- In particolare nella tabella Staging.Balances (sorgente) il flusso di Aida va ad 
-- inserire i nuovi bilanci creati)
```
 - Collegarsi in Desktop remoto al server 192.168.1.104 (server ove è ubicato il rabbit "nuova versione" di produzione, ove è presente il virtual host Softeco (nostro))
 - sul desktop si trova una folder denominata `ACL BILANCI VERSIONE DINAMICA`
 - nell'app.config in tale cartella **incrementare** la key **balancesVersion**; lasciare **invariati** gli altri parametri di configurazione
 - lanciare l'eseguibile `CodicePlastico.RobinHood.ACL.Zero`. Esso andrà a produrre 100 (page size definita nell'app.config) messaggi alla volta. In console andrà a mostrare man mano a che pagina è arrivato. Al termine mostrerà la scritta *Ho finito*. Sarà quindi possibile chiudere la console.
 - nel virtual host Softeco (sul server 192.168.1.104) si vedranno N messaggi che transitano nella coda "cache" e "bridge"; inoltre  si vedranno transitare nelle code PreProd_Balances e Prod_Balances i messaggi prodotti dal bridge e che andranno (tramite shovel) da queste code a Softeco vero e proprio.
 - andare ad aggiornare lo Storico (vedi sotto), che rimane come log per qualsiasi debug futuro

**Storico acl zero bilanci softeco con versione dinamica**

- 04/04/2017: versione 5
- 03/05/2017: versione 6
- 05/06/2017: versione 7
- 21/06/2017: versione 8 (post segnalazione softeco via mail per demo)
- 04/07/2017: versione 9
- 02/08/2017: versione 10 (post flusso aida luglio con 25 nuove voci bilancio)
- 10/08/2017: versione 11 (solo per 4 bilanci, post segnalazione softeco via mail 10/8)
- 22/09/2017: versione 12 (post flusso aida settembre) 
- 14/11/2017: versione 13 (post flusso aida ottobre)
- 11/12/2017: versione 14 (post flusso aida novembre)
- 03/01/2018: versione 15 (post flusso aida dicembre)
- 07/02/2018: versione 16 (post flusso aida gennaio)
- 07/03/2018: versione 17 (post flusso aida febbraio)
- 13/04/2018: versione 18 (post flusso aida marzo)
- 07/05/2018: versione 19 (post flusso aida aprile)
- 18/05/2018: versione 20 (post importazione bilanci tramite excel aida, solo per un set di bilanci (4381) con query specifica)
- 04/06/2018: versione 21 (post flusso aida maggio)
- 27/06/2018: versione 22 (post flusso aida giugno - prima importazione)
- 28/06/2018: versione 23 (post flusso aida giugno - seconda importazione)
- 16/07/2018: versione 24 (post flusso aida luglio - prima tranche)
- 06/08/2018: versione 25 (post flusso aida luglio - seconda tranche)
- 27/08/2018: versione 26 (post flusso aida agosto)
- 13/09/2018: versione 27 (post flusso aida settembre - prima tranche)
- 05/11/2018: versione 28 (post flusso aida ottobre - seconda tranche)
- 07/12/2018: versione 29 (post flusso aida novembre)
- 23/01/2018: versione 30 (post flusso aida gennaio)
- 08/03/2018: versione 31 (post flusso aida febbraio)
- 05/04/2018: versione 32 (post flusso aida marzo)