## Scopo del progetto
La richiesta di NSA è quella di sviluppare un tool che permetta, a fronte di un elenco di pratiche fornite da Banco Popolare di Sondrio tramite file Excel, di aggiornare
- lo stato delle pratiche non in fase di delibera oppure già in questa fase ma con
	- importo mancante, oppure 
	- con importo, ma con altri parametri come parametro di riferimento, spread, durata, garanzia, preammortamento, valore e descrizione garanzia integrativa mancanti
- le finalità.

Pop Sondrio identificherà i fascicoli mediante l'identificativo del fascicolo.

## Operatività
La presentazione ed il successivo allineamento di Gesfin comporta i seguenti passi.

### 1. Importazione del file Excel
1. BVS fornisce ad NSA un file Excel contenente i fascicoli da modificare. Per ogni fascicolo può essere necessario
	- aggiornare i fascicoli impostandoli come deliberati
	- modificato uno o più parametri dei fascicoli già in fase di delibera.
2. Accedere in desktop remoto al server **192.168.1.131**
3. Navigare il percorso **D:\SCAMBIO\ImportDeliberePopSondrio**
4. Accedere alla cartella 
	- **ImportDeliberePopSondrio - PROD** per importazioni in ambiente di *PROD*
	- **ImportDeliberePopSondrio - TEST** per importazioni in ambiente di *TEST*
5. Copiare il file Excel nella sotto-cartella **Import**
6. Eseguire il file exe **CodicePlastico.Utility.DeliberePopSondrio.exe**
7. Al temine dell'esecuzione il file verrà 
	- rinominato in *{timestamp}-{importId}-{nomeFile}.xlsx*
	- spostato nella cartella **Imported**
8. Nella cartella **Samples** sono presenti dei files Excel di esempio.

## Database
Il progetto coinvolge la tabella *Staging.ImportazioneDeliberePopSondrio*. Questa tabella ha lo scopo di:
- tenere traccia delle varie importazioni effettuate, identificabili tramite ImportId. Le date *ImportBeginDate* e *ImportEndDate* consentono di capire quando è iniziata l'importazione e quando è finita. La data *ImportEndDate* verrà valorizzata solo in caso di importazione terminata con successo.
- funge da base di appoggio per raccogliere i dati necessari ed a creare le condizioni necessarie all'aggiornamento dello stato dei fascicoli.

## Repository

https://gitlab.com/codiceplastico/NsaGroup/popsondrio_procedura_aggiornamento_fascicoli

## Deploy   

- Aprire la solution **CodicePlastico.Utility.DeliberePopSondrio**
- Tasto destro sul progetto **CodicePlastico.Utility.DeliberePopSondrio**:
- Compilare
- Prendere i files prodotti dalla compilazione **ad esclusione** dei file
	- *CodicePlastico.Utility.DeliberePopSondrio.exe.config*
	- *log4net.config*
- Non modificare, cancellare altri files o sotto-cartelle presenti nelle cartelle indicate al punto precedente

## Integrazione con Slack
L'esecuzione delle importazioni notificherà ciascun passo dell'importazione sul canale slack **##nsa-import-delibere-popsondrio**.
