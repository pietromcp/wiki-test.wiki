# Flusso FEA 2.0  

| | |
| ------ | ------ |
| *Stato del progetto* | POC |
| *Persone coinvolte NSA* | *Salemi Francesco* (AD), *Calzoni Giordano* (Responsabile Ufficio Presentazione Pratiche), *Zanaglio Marco* (IT Manager) |
| *Persone coinvolte CodicePlastico* | Maffi Alessandro, Bossini Gianni Bortolo, Fusar Alberto |

[[_TOC_]]

## Glossario
- **FdG**: acronimo di **F**ondo **d**i **G**aranzia, il Fondo garantisce tutte le operazioni finanziarie direttamente finalizzate all'attività d'impresa concesse da un soggetto finanziatore (banca o altro intermediario finanziario).     
- **MCC**: acronimo di **M**edio**C**redito **C**entrale, è un'istituzione finanziaria con socio unico Invitalia Spa, che ha la missione di concorrere allo sviluppo del sistema economico.      
- **FEA**: acronimo di **F**lussi **E**lettronici **A**gevolati, è la procedura di compilazione automatica della sezione del portale di MCC per la presentazione delle richieste di finanziamento al Fondo di Garanzia.     
- **Domanda**: la singola richiesta di finanziamento relativa ad una determinata pratica/fascicolo. Una domanda è costituita da diverse sezioni contenenti informazioni quali dati del richiedente, del beneficiario, degli ultimi due bilanci e dell'operazione oggetto della domanda. Tali dati verranno verificati da MCC per l'effettiva erogazione del finanziamento.    
- **Distinta**: una o più domande possono essere raggruppate in una distinta. Alla distinta dev'essere associato un identificativo univoco costituito da un codice che identifica la tipologia di domanda e da un progressivo. il codice identificativo così costituito dev'essere univoco all'atto della presentazione della domanda.      

## Descrizione del progetto
La presentazione delle domande di finanziamento ad MCC possono essere effettuate  da NSA, oppure dalle banche, in modalità:  
- *manuale*, accedendo al portale di MCC e compilando i campi con le informazioni necessarie alla richiesta di finanziamento
![image](uploads/07a0b1a7169402524811ddff24808e27/image.png)   
- *automatico*: caricando sul portale un file XML contenente tutte le informazioni necessarie alla richiesta di finanziamento. Questa modalità precompilerà i campi del portale, che eventualmente potranno essere modificati prima di effettuare l'effettiva presentazione della pratica.   

Lo scopo del progetto FEA è quello di consentire ad NSA di accedere alla modalità *automatica* di presentazione della richiesta di finanziamento, generando da Gesfin un file XML precompilato con i dati presenti nell'applicativo (o reperiti da altri servizi come Novigo) per velocizzare la presentazione della pratica.

### Storia del progetto
Il primo sviluppo del progetto risale al 2018 quando viene implementato da Alberto Fusar e Alessandro Maffi il flusso *Completo* di presentazione secondo la versione 17 del tracciato.  
La funzionalità è rimasta inutilizzata fino a Maggio 2020 quando, in seguito alla richiesta di Banco Popolare di Sondrio ed all'introduzione dei finanziamenti 25k per il problema Covid, NSA ha deciso di richiedere l'aggiornamento della funzionalità alla versione 24 del tracciato secondo i flussi che verranno presentati nel prossimi paragrafi.   
Si è deciso quindi di realizzare un POC per raccogliere feedback e testare che la funzionalità venga utilizzata.   

### Sviluppi futuri
In una call con Gianni Bossini, Alessandro Maffi ed Alessandro Melciori si è deciso che, alla prima richiesta di estensione/modifica della funzionalità si provvederà a stimare un refactoring del codice per creare un microservizio che 
- isolerà la logica    
- ci consentirà di rilasciare modifiche senza necessariamente dover rilasciare Gesfin    
- si creerà un automatismo per monitorare ed allineare future versioni dei tracciati XML    

## Flussi
Su richiesta di NSA sono stati implementati 3 flussi, presentati in ordine crescente di complessità e di quantità di informazioni necessarie:   
- *Dossier25k*: per le pratiche da 25k che NSA gestisce per conto di Banca Valsabbina (BVS) sarà possibile generare un file XML contenente le sole informazioni necessarie alla presentazione della pratica 25k. Il caricamento del file sul portale sarà effettuato da NSA. Le regole di presentazione della pagina e di validazione sono state implmentate a partire da quando NSA ci ho indicato in questo file: https://drive.google.com/file/d/1ISUvBMtOBtWtlyHnrTFElrJv6WCo9R_u/view?usp=sharing         
- *Semplificato*: flusso di presentazione per pratiche di Banco Popolare di Sondrio. Questo flusso non prevede la presentazione della pratica da parte di NSA, bensì sarà la banca ad effettuare le operazioni di presentazione. NSA fornirà a Banco Popolare di Sondrio i dati in proprio possesso in moda da avere un tracciato precompilato che poi la banca completerà con i dati in proprio possesso. Il caricamento del file sul portale verrà effettuato dalla banca, non da NSA. Le regole di presentazione della pagina e di validazione sono state implmentate a partire da quando NSA ci ho indicato in questo file: https://drive.google.com/file/d/1oMBlNnhahiag0rr4ZEblUh-jJ7AtxQ-O/view?usp=sharing  
ATTENZIONE: il nome *Semplificato* deriva dal fatto che il file XML generato tramite Gesfin non conterrà tutte le informazioni necessarie alla presentazione della richiesta di finanziamento, ma solo quelle in possesso di NSA e che consentiranno di *semplificare* le operazioni a Banco Popolare di Sondrio. Il nome potrebbe trarre in inganno e portare a pensare che è in qualche modo collegato ai bilanci semplificati.      
- *Completo*: questo flusso, *attualmente non presente in Gesfin*, consente di generare un file XML con tutte le informazioni necessarie per la presentazione al FdG di una pratica generica.     

## Funzionalità in Gesfin

In Gesfin è possibile generare domande secondo il flusso:    
- *Dossier25k* se il fascicolo è contraddistinto dalla proprietà `IdPresentazioneMcc = 13` nella tabella *CompanyFiles*      
- *Semplificato* se al fascicolo è associato ad un `BankId = 182` (a partire dal campo BankSubsidiaryId presente nella CompanyFilesExtension in join con le tabelle BankSubidiaries e BankAreas)     
- *Completo* se non ricade nei casi precedenti. Attualmente non è possibile generare domande secondo il flusso *Completo* perchè, per richiesta di NSA, ci si è concentrati sui flussi *Semplificato* e *Dossier25k*.    

In Gesfin ci sono 2 modi per creare e, una volta creata, visualizzare la domanda associata ad un fascicolo:   
- dalla menu *Azioni* della pagina di *dettaglio fascicolo*     
![image](uploads/f7fe549b11e63bbd51d8e3b2741d31bf/image.png)
- dalla menu *Azioni* di ciascuna item all'interno della pagina delle *pratiche da presentare*    
![image](uploads/29274149b0b08ba3bcd7a74b5eaa3b02/image.png)    

Dopo aver clickato su *Crea/Visualizza una domanda per il flusso Dossier25k/Semplificato*, tramite la seguente pagina è possibile inserire i dati necessari alla presentazione della domanda      
![image](uploads/24fd62ace9ee06141cf46ff219b44868/image.png)     

La pagina conterrà le seguenti informazioni:
1. l'indicazione della tipologia di flusso della domanda: come spiegato in precedenza, differenti flussi richiedono un maggior o minor numero di dati per completare con successo la presentazione della domanda. Inoltre a seconda del flusso associato al fascicolo dal sistema la domanda verrà generata con una quantità di campi precompilati e modificabili più o meno ampio.    
2. le informazioni sono suddivise in sezioni che corrispondono ai nodi principali del tracciato XML    
3. in qualsiasi istante è possibile salvare la domanda, anche se incompleta     
4. cliccando sul bottone *SALVA* solo una volta superato il processo di validazione dei campi obbligatori e delle condizioni necessarie a garantire la validità dei dati presentati, viene attivato il bottone *GENERA DOMANDA* che consentirà la generazione delle domande.    

Se la domanda non conterrà tutte le informazioni necessarie alla generazione della domanda verrà mostrato il seguente messaggio:    
![image](uploads/dbde477952fcc46b0edc811bc0647180/image.png)     

Espandendo le sezioni verrà mostrato quale campo obbligatorio risulta mancante:   
![image](uploads/1ea232ad48363cbb76ac35ee92958ffd/image.png)       

Una volta completata la pagina con tutte le informazioni necessarie sarà possibile generare la domanda cliccando sul bottone *GENERA DOMANDA*    
![image](uploads/aa67a60d7b6f52627d7ae97f3bda4a15/image.png)      

Dopo aver premuto su *GENERA DOMANDA*, sarà possibile includere questa ed altre domande in una distinta accedendo alla sezione *Gestione distinte*     
![image](uploads/28b5bb7210577f63d0ecc54cef911796/image.png)     

Selezionando la voce di menu *Gestione distinte* verrà mostrato il pulsante per generare nuove *distinte*    
![image](uploads/55daf936909bf5d9cf9c4649adb949da/image.png)     

Cliccando su *Nuova distinta* si aprirà una modale per la selezione delle domande e la creazione (ed il download) del file zip che conterrà le domande da presentare
![image](uploads/0fd7512ed9acf9b1019cb0db918206fb/image.png)

Una volta generata la *distinta* sarà possibile scaricare l'XML da caricare sul portale MCC ed impostare la data di presentazione delle distinta      
![image](uploads/99b63bec81f1348d80b9a693bfb25656/image.png)       

Quest'ultima operazione genererà un *numero progressivo* di pratica ed il *codice univoco* associato alla distinta.      

Una volta che la domanda associata ad un fascicolo verrà inserita in una distinta, tornando a visualizzare la domanda associata al fascicolo nella pagina apparirà il seguente messaggio    
![image](uploads/842fdef4414bea7b45736e3a056c2e60/image.png)     

che ci consentirà di creare una nuova domanda per il fascicolo   
- partendo da una domanda vuota, oppure     
- generando la domanda copiando i dati presenti in quella precedentemente generata   
   
![image](uploads/c26f7c83ed9ee02f6406cd7077e42746/image.png)

## Sviluppo

### Codice

#### Pagina creazione/visualizzazione pratica
- Controller Angular: CodicePlastico.RobinHood.Web > Scripts > App > editXmlMccDomandaCtrl.js    
- Pagina HTML: CodicePlastico.RobinHood.Web > Areas > Evo > Views > XmlMccDomanda > Edit.cshtml 
    - Componenti della pagina: CodicePlastico.RobinHood.Web > Areas > Evo > Views > XmlMccDomanda > Partials > ...    
- Controller .Net: CodicePlastico.RobinHood.Web > Areas > Evo > Controllers > XmlMccDomandaController.cs    
- Tracciato xsd: CodicePlastico.RobinHood.Web > Services > XmlMccNew > Data > xsd > FEA20_InputValidation_VXX.xsd
- Model del tracciato: CodicePlastico.RobinHood.Web > Services > XmlMccNew > Data > Data.cs (creata a partire dal file xsd del tracciato tramite il comando `xsd your.xsd /classes` )
- View model: CodicePlastico.RobinHood.Web > Areas > Evo > Models > XmlMccDomandaModels > DataModels.cs
- File di validazione: CodicePlastico.RobinHood.Web > Areas > Evo > Models > XmlMccDomandaModels > Validators > ...

####

### Database
Le tabelle coinvolte sono le seguenti:  
- *dbo.XmlMccCodiceSoggettoEnte*: tabella di lookup per mappare la banca al relativo codiceSoggettoEnte;      
- *dbo.XmlMccDatiReferenteRichiedente*: tabella contenente il referente generico associato alla presentazione della pratica o quello specifico identificato dalla banca      
- *dbo.XmlMccDistinte*: tabella delle distinte     
- *dbo.XmlMccDistinteStream*: tabella dei file delle distinte      
- *dbo.XmlMccDomande*: tabella delle domande    
- *dbo.XmlMccTipologieFlussi*: tabella dei flussi implementati    
- *dbo.XmlMccFlussoSemplificatoBanks*: tabella delle banche associate al flusso semplificato     

La vista *[ViewModel].[PraticheDaPresentare]* è stata modificata per mostrare il flusso dell'ultima domanda associata ad un fascicolo    
`(SELECT TOP 1 XMLTF.Flusso 
  FROM XmlMccDomande XMLD WITH (NOLOCK)
       INNER JOIN XmlMccTipologieFlussi XMLTF WITH (NOLOCK) ON XMLD.TipologiaFlusso = XMLTF.Id
  WHERE CompanyFileId = CF.Id 
  ORDER BY CreationDate DESC) AS FlussoPresentazioneMcc,`  

## Issues di riferimento
- Flusso Semplificato: https://gitlab.com/codiceplastico/NsaGroup/backlog-nsa/-/issues/4749
- Flusso Dossier25k: https://gitlab.com/codiceplastico/NsaGroup/backlog-nsa/-/issues/4829

## Meeting notes
Meeting notes e documenti sono disponibili qui: https://drive.google.com/drive/folders/1Us0MldYhY4sjH7_OCAK2-2dbS-g5iN7H?usp=sharing

## Risorse esterne
Per ulteriori informazioni fare riferimento all'indirizzo: https://www.fondidigaranzia.it/normativa-e-modulistica/guide-e-manuali/
