## Scopo del progetto
La richiesta di NSA è quella di sviluppare un tool che permetta, a fronte di un elenco di pratiche fornite da BVS tramite file Excel, di:
- generare il file XML da caricare sul portale per effettuare la presentazione della distinta
- allineare i valori nell'applicativo Gesfin ed aggiungere una nota a ciascun fascicolo la cui presentazione è stata accettata dal Fondo fi Garanzia.

BVS identificherà i fascicoli mediante l'idMCC, o posizioneAsm.

NSA comunica che il tool è temporaneo e dovrebbe servire a modificare un migliaio di fascicoli: per questo è stato implementato un tool da riga di comando. Inoltre viene richiesto di tenere traccia dei valori prima e dopo la modifica per eventuali verifiche future: in un primo step è sufficiente tenere traccia nel DB e non è richiesta alcuna visualizzazione delle modifiche apportate nel dettaglio fascicolo in Gesfin.

## Operatività
La presentazione ed il successivo allineamento di Gesfin comporta i seguenti passi.

### 1. Generazione della distinta
1. BVS fornisce ad NSA un file Excel contenente i fascicoli da modificare. Per ogni fascicolo può essere modificato l'importo e/o la durata.
2. Accedere in desktop remoto al server **192.168.1.131**
3. Navigare il percorso **D:\SCAMBIO\Import25K**
4. Accedere alla cartella 
	- **VariazioniImport25K-PROD** per importazioni in ambiente di *PROD*
	- **VariazioniImport25K-TEST** per importazioni in ambiente di *TEST*
5. Copiare il file Excel nella sotto-cartella **Import**
6. Eseguire il file bat **1 - GeneraDistinta.bat**
7. Al temine dell'esecuzione il file verrà 
	- rinominato in *{timestamp}-{importId}-{nomeFile}.xlsx*
	- spostato nella cartella **Imported**
8. Nella cartella **Output** sarà presente il file XML denominato, ad esempio, *FDG-9-0002751-0000004-20200824.xml* che dovrà essere caricato sul portale. Inoltre, sempre nella medesima cartella sarà presente un file che riassume l'esito dell'importazione denominato *{timestamp}-{importId}-Output.txt* contenente l'indicazione di
	- quali fascicoli del file non corrispondono ad un idMCC presente in Gesfin. La relazione è tra la colonna *posizioneAsm* del foglio Excel e la colonna *MCC* della tabella *CompanyFiles* del database *RobinHood*
	- quali fascicoli del file sono presenti in Gesfin ma non sono dossier25k. Questa caratteristica la si evince dal valore del campo *idModalitaPresentazioneMcc* della tabella *CompanyFilesExtension* che per i dossier25k dev'essere valorizzata col valore *13*.

ATTENZIONE: questo step non modifica alcun valore relativo a fascicoli in Gesfin. L'unica operazione che altera lo stato di Gesfin è la generazione di una distinta con conseguente calcolo del numero di distinta associato ad un ente ad ogni importazione. Se dovessimo lanciare più volte il programma per il medesimo file Excel e l'esecuzione avesse ogni volta esito *POSITIVO*, verranno generati più file XML con conseguente generazione di diversi numeri di distinta. Questo può portare a dei "buchi" nella numerazione delle presentazioni per un certo Ente (identificato dal CodiceSoggettoEnte). 

### 2. Allineamento applicativo Gesfin
L'esito della presentazione è asincrono e non immediato, è necessario attendere il file di output inviato dal Fondo di Garanzia a Giordano Calzoni. Una volta in possesso di questo file:
1. BVS fornisce ad NSA un file Excel contenente i fascicoli da modificare. Per ogni fascicolo può essere modificato l'importo e/o la durata.
2. Accedere in desktop remoto al server **192.168.1.131**
3. Navigare il percorso **D:\SCAMBIO\Import25K**
4. Accedere alla cartella 
	- **VariazioniImport25K-PROD** per importazioni in ambiente di *PROD*
	- **VariazioniImport25K-TEST** per importazioni in ambiente di *TEST*
5. Copiare il file con estensione XML o XML.TXT nella sotto-cartella **Import**
6. Esecuire il file bat **2 - AllineaGesfin.bat**
7. Al temine dell'esecuzione il file verrà 
	- rinominato in *{timestamp}-{importId}-{nomeFile}.{estensione xml o xml.txt}*
	- spostato nella cartella **Imported**
8. Nella cartella **Output** sarà presente un file che riassume l'esito dell'importazione denominato *{timestamp}-{importId}-Output.txt* contenente l'indicazione di
    - i valori di ImportoPostDelibera e DurataPostDelibera dei fascicoli deliberati (in base alla tabella GestionFascicoliDeliberati) presenti in Gesfin 
	- quali fascicoli del file non corrispondono ad un idMCC presente in Gesfin. La relazione è tra la colonna *posizioneAsm* del foglio Excel e la colonna *MCC* della tabella *CompanyFiles* dela database *RobinHood*
	- quali fascicoli del file sono presenti in Gesfin ma non sono dossier25k. Questa caratteristica la si evince dal valore del campo *idModalitaPresentazioneMcc* della tabella *CompanyFilesExtension* che per i dossier25k dev'essere valorizzata col valore *13*.

ATTENZIONE: questo step *modifica* i valori di importoPostDelibera e durataPostDelibera della tabella GestioneFascicoliDeliberati, ed aggiunge una nota a ciacun fascicolo presentato **con esito positivo** (cioè col campo *esito* valorizzato a **ACQUISITA CON SUCCESSO.**) di cui è stato possibile recuperare l'id fascicolo tramite posizioneAsm.    
Inoltre, per questi fascicoli, verranno inviati i messaggi sulla coda rabbit per il **ricalcolo dei costi**. 

## Database
Il progetto coinvolge 2 tabelle:
- *Staging.ImportazioneVariazioni25K*
Contiene informazioni che caratterizzano lo step di *generazione della distinta*, quali:
	- id importazione
	- data di inizio e fine, quest'ultima valorizzata SOLO se l'importazione è andata a buon fine
	- numero e data distinta (calcolati al termine dell'importazione, se avvenuta con esito positivo)
	- id fascicolo, idModalitàPresentazioneMcc, valori di importo e durata post delibera associati a ciascuna posizione
- *Staging.ImportazioneVariazioni25KEsitoMcc*
Contiene informazioni che caratterizzano lo step di *allineamento Gesfin*, quali:
	- id importazione
	- data di inizio e fine quest'ultima valorizzata SOLO se l'importazione è andata a buon fine
	- numero e data distinta (recuperati dal file importato)
	- id fascicolo, idModalitàPresentazioneMcc, valori di importo e durata post delibera associati a ciascuna posizione aggiornati all'istante in cui viene eseguito questo step

## Repository

https://gitlab.com/codiceplastico/NsaGroup/CodicePlastico.RobinHood.Cli

## Deploy   

- Aprire la solution **CodicePlastico.RobinHood.Cli**
- Tasto destro sul progetto **CodicePlastico.RobinHood.Cli.Dossier25k**:
- Selezionare *Pubblica*
- Selezionare    
	- *TEST Deploy* per il rilascio in TEST
	- *PROD Deploy* per il rilascio in PROD
- In base all'ambiente di deploy, prendere il file eseguibile dalla cartella locale
	- *\CodicePlastico.RobinHood.Cli.Dossier25k\bin\Release\netcoreapp3.1\publish\TEST* per deploy in *TEST*
	- *\CodicePlastico.RobinHood.Cli.Dossier25k\bin\Release\netcoreapp3.1\publish\PROD* per deploy in *PROD*
- Copiare il file eseguibile nella cartella 
	- **D:\SCAMBIO\Import25K\VariazioniImport25K-PROD** per importazioni in ambiente di *PROD*
	- **D:\SCAMBIO\Import25K\VariazioniImport25K-TEST** per importazioni in ambiente di *TEST*
- Non modificare, cancellare altri files o sotto-cartelle presenti nelle cartelle indicate al punto precedente

## Integrazione con Slack
L'esecuzione delle importazioni notificherà ciascun passo dell'importazione sul canale slack **#nsa-import-25k**.     

## Gestione errori    
### Il campo *Fonte dato* contiene un valore errato     
Se viene mostrato il seguente errore    
[[/uploads/d985734c7f39a880f428e017a6b0b799/image.png|image]]       
è necessario modificare il valore contenuto alla riga 3, campo *Fonte dato*. I valori ammessi sono i seguenti:   
- Ultimo Bilancio Depositato
- Ultima Dichiarazione Fiscale Presentata
- Autocertificazione Ai Sensi Dell'art. 47 Del Dpr 28 Dicembre 2000 N. 445
- Altra Idonea Documentazione
