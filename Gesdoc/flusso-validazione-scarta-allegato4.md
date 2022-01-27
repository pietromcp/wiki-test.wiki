[_TOC_](_TOC_)

Nota: per poter abilitare i pulsanti di Scarta/Valida, è necessario raggiungere l'ultima pagina del documento.

In fondo ho inserito alcune indicazioni pratiche per come fare setup dell'infrastruttura per poter provare tutto il giro.

## Contesto di utilizzo    
Fino a Febbraio 2020, prima dell’insorgere dell’emergenza Covid-19, l’Allegato4 veniva generato dall’Ufficio Raccolta Documenti o dall’Ufficio Report. L’assegnazione della generazione di tale documento ad uno o all’altro ufficio era demandata ad un calcolo, effettuato dalla piattaforma, che prendeva in considerazione parametri legati a fascicolo e azienda. Semplificando, le condizioni che consentivano l’assegnazione della generazione di un fascicolo ad un ufficio o all’altro erano legate a:        
- Ufficio Raccolta Documenti per fascicoli il cui importo non era troppo alto oppure l’azienda non troppo grande.       
- Ufficio Report per scenari di maggior complessità in cui erano richieste competenze specifiche in tema per consentire l’avanzamento della pratica. Tali competenze era presenti in questo ufficio.         

Durante il ciclo di vita del fascicolo la competenza veniva ricalcolata in caso di modifiche.
Il documento Allegato 4 poteva essere generato:        
- da GesDoc, all’interno della pagina di Dettaglio Fascicolo, quando di competenza dell’Ufficio Raccolta Documenti      
- da Gesfin2 quando di competenza dell’Ufficio Report     

Durante il periodo dell’emergenza Covid il flusso ha subito 2 variazioni:        
- in una prima fase venne richiesto di assegnare la competenza dell’Allegato 4 unicamente all’Ufficio Report per sgravare l’Ufficio Raccolta Documenti, al tempo oberato di lavoro. Questo intervento ha consentito di sbloccare lo stato di avanzamento delle pratiche. L’intervento consisteva nell’impedire la generazione dell’Allegato 4 a partire dalla pagina di Dettaglio Fascicolo all’interno dell’applicativo GesDoc.      
- in una seconda fase si è ritenuto necessario ricorrere all’Ufficio Analisi per velocizzare ulteriormente l’avanzamento delle pratiche, il cui numero cresceva costantemente. L’intervento è stato duplice:       
    - consentire la generazione dell’Allegato 4 direttamente al cliente da GesfinCloud       
    - implementare un flusso di verifica, validazione e richiesta di documenti Allegato 4 all’interno dell’applicazione GesDoc, implementando la sezione Verifica Allegato 4, che aveva lo scopo di isolare questi documenti e non mostrarli nelle sezioni Verifica Documenti Cloud e Documenti da verificare, diminuendo così i documenti in carico all’Ufficio Raccolta Documenti.       

L’implementazione della nuova sezione di validazione del documento Allegato 4 in GesDoc è stata progettata per rispondere a queste necessità.


## Flusso valida allegato 4 (rif. [4775](https://gitlab.com/codiceplastico/NsaGroup/backlog-nsa/-/issues/4775))

### Requisiti funzionali
Dalla pagina di dettaglio allegato 4, se l'operatore ritiene che l'allegato 4 sia corretto, procederà con la validazione. 

Tramite il pulsante di Valida, il sistema propone all'operatore 4 alternative:

- Il documento è già correttamente timbrato e firmato (flusso D). Questo flusso invierà una mail direttamente all’operatore Ufficio Raccolta Documenti che ha in carico la pratica con mittente valorizzato con l’indirizzo dell’operatore dell’Ufficio Analisi che ha in carico la gestione del documento.         
- Desidero inviare il documento per firma olografa (flusso C). Questo flusso invierà una mail direttamente al contatto principale del cliente con mittente firma@grupponsa.it       
- Desidero inviare il documento a Namirial per firma digitale:
  - se ho telefono, documenti identità e email del legale rappresentante (cioè se imposto entrambe le checkbox): flusso A. Questo flusso invierà una mail a mailnamirial@grupponsa.it con mittente valorizzato con l’indirizzo dell’operatore dell’Ufficio Analisi che ha in carico la gestione del documento.     
  - manca o telefono o doc identità o email del legale rappresentante, dobbiamo chiedere integrazioni al cliente: flusso B. Il documento rimane in standby nella corrispondente sezione, in modo che non appena sono disponibili queste informazioni, l'utente possa "riprendere" il flusso Namirial. Questo flusso invierà una mail direttamente al contatto principale del cliente con mittente valorizzato con l’indirizzo dell’operatore dell’Ufficio Analisi che ha in carico la gestione del documento.

Nei flussi A e C vengono allegati alla mail dei documenti. Nel caso di       
- flusso A viene allegato l'Allegato4, i documenti di identità selezionati dall'operatore (di default la piattaforma mostra tutti i documenti di identità selezionati) e i documenti banca       
- flusso C viene allegato l'Allegato4 e i documenti banca      

E’ onere dell’operatore, che sa se i documenti banca sono già stati inviati al cliente, esplicitare se devono essere inviati o meno.     

I documenti inviati dal cliente via mail o tramite busta (in seguito, ad esempio, ai flussi C e D) seguirebbero il flusso GesDoc standard, perché in questo scenario è necessario che tali documenti vengano validati per verificare quanto inviato dal cliente (ad es., ha opportunamente timbrato e firmato, ha modificato i valori, etc...).
E’ opportuno ricordare che per tutti e quattro i flussi il sistema effettua una pre-compilazione di mittente e destinatario, ma l'operatore può modificare a piacimento tali indirizzi e contenuto della mail.
Se il documento Allegato 4 risultasse incompleto o contenesse dati errati l’operatore potrà scartare il documento che può essere scaricato in formato Word e       
- corretto e caricato nuovamente nel sistema se la modifica è fattibile lato operatore      
- gestito come un nuovo documento da inviare al cliente    


### Soluzione tecnica
In base alla scelta effettuata, viene recuperato il template della mail. Sono stati creati nel progetto *Emails* 4 nuovi template:

- ValidazioneAllegato4NamirialModelloA
- ValidazioneAllegato4RichiestaDocumentiModelloB
- ValidazioneAllegato4RichiestaFirmaOlografaModelloC
- ValidazioneAllegato4TimbratoFirmatoModelloD

Nel *MailValidazioneAllegato4Service* vengono popolati alcuni placeholder necessari e, dopo aver recuperato il template, vengono popolati alcuni mittenti/destinatari dinamici.

All'operatore viene mostrata una popup contenente i dettagli della mail che il sistema ha predisposto (mittente/destinatario/cc/oggetto/testo). L'operatore può a piacimento modificare i dati della mail. Tutti i campi, ad eccezione del CC, sono obbligatori. 

In fase di invio email, come vedremo poi, per due flussi (A e C), dovremo generare e allegare alla mail anche i documenti banca. Ma per alcuni fascicoli, quando il sistema andrà in produzione, i documenti sono stati già generati e inviati al cliente, quindi non devono essere ri-generati e inviati. È l'operatore che ha le conoscenze per sapere se per il tal fascicolo i documenti banca devono o meno essere generati. A questo proposito, nella popup di invio mail, in occorrenza del flusso A e C, viene mostrata anche una checkbox, selezionata di default, che mostra indicazione di "Genera documenti banca". Deselezionandola, l'operatore ha la possibilità di inibire la generazione dei documenti in fase di invio mail.   

Per quanto riguarda esclusivamente il flusso A, se sono presenti documenti di identità, verranno mostrati nella modale di invio. Tutti i documenti, di default, saranno selezionati e sarà cura dell'operatore deselezionare eventuali documenti da non allegate alla mail.

Quando l'operatore invia procede con l'invio della mail, vengono dapprima effettuati delle validazioni riguardanti la mail e la correttezza degli indirizzi inseriti. Nel caso la validazione non desse risultato positivo, la popup non viene chiusa e viene mostrato un messaggio di errore in rosso, in modo che l'operatore abbia la possibilità di risolvere il problema e procedere nuovamente con l'invio.

In caso positivo, invece, vengono eseguite le seguenti operazioni:

- vengono salvate sul *documento allegato 4* le impostazioni relative alla validazione effettuata
  - **Validato**: true per i flussi A, C, D, rimane false per il flusso B (standby, che vediamo dopo)
  - **IsActive**: false (ad indicare che non è più un documento che deve essere "lavorato" nella tab principale della sezione di Verifica Allegato 4 e pertanto non verrà più visualizzato in essa)
  - **StandBy**: true per il flusso B, false nei restanti casi
  - **DataVerifica**: data (per impostare la data in cui è stata chiusa la popup effettuando la selezione)
  - Viene aggiunto un record all'array **ImpostazioniValidazione**, contenente un oggetto che riporta:
    - quale opzione è stata selezionata nella popup
    - nel caso di Namirial, quali checkbox sono state selezionate
    - il valore del flag *Genera documenti banca*
    - l'oggetto riporta poi, non valorizzate in fase di nuovo oggetto, l'id della mail che verrà mandata e la data in cui la mail è stata effettivamente inviata
- viene inviato un messaggio asincrono *InviaMailValidazioneAllegato4Message* per l'invio mail 
- viene avvertito utente tramite un feedback verde che la mail è stata presa in gestione e il sistema lo riporta alla schermata di lista allegati 4.

#### Cosa avviene a fronte del primo punto

Dopo aver persistito le impostazioni relative alla validazione effettuata, viene inviato un messaggo di *DocumentoAllegato4Modificato*, che verrà intercettato dal consumer dedicato. Se il *documento allegato 4* è in stato standby, allora nulla viene variato (a livello di draftExternalDocuments, documents, externalDocuments), perchè l'allegato 4 si trova in uno stato appunto di standby, in cui non è ancora definitiva la sua validazione.

Se il *documento allegato 4* non è in uno stato standby, se siamo arrivati qua a fronte della validazione, vuol dire che il documento è stato considerato corretto. Nel caso l'allegato 4 abbia origine CLOUD, andrà a creare un nuovo *document* ed un nuovo *externalDocument* per questo allegato4. Poi, per entrambe le origini CLOUD/GESDOC, viene aggiornato lo stato del documento a **Definitivo**. 

Una nota importante, che ci servirà per il secondo punto. Nel caso di un allegato 4 con origine GESDOC, il *document* avrà già valorizzate, quando "arriva" nella sezione di Verifica Allegato 4, sia l'array con le immagini, sia le proprietà **pdf** e **pdfLight**. Mentre nel caso di un allegato 4 con origine CLOUD, quando esso "arriva" nella sezione di Verifica Allegato 4, esso ha solamente (nel draftExternalDocument), l'array con le immagini. Quando in questa fase verrà creato un nuovo document/externalDocument, viene pubblicato un messaggio di *DocumentoCreato*, che viene intercettato dal consumer *PdfCreator*, il quale a partire dalle immagini andrà a creare il documento pdf e poi andrà ad impostare, tramite una api, le proprietà *pdf* e *pdfLight* sul documento.

#### Cosa avviene a fronte del secondo punto

La logica per invio mail è all'interno del consumer del messaggio *InviaMailValidazioneAllegato4Message*. Questi i punti principali del flusso:

- Per il flusso A e C dovrà essere allegato alla mail anche il pdf dell'allegato 4 validato; ma, come ricordavo nella nota importante sopra, la creazione del pdf non avviene immediatamente ma a seguito dell'operato del PdfCreator. Quindi, quando ci troviamo in questo consumer, nel caso di un documento che aveva origine CLOUD, potremmo non avere ancora il pdf, e pertanto dobbiamo attendere. Per fare questo, nel messaggio di *InviaMailValidazioneAllegato4Message* è stata inserita una proprietà di RetryCount, in modo da poter ripubblicare N volte il messaggio (dopo un certo delay), ogni volta incrementando il count di uno. 
- Per il flusso B e D, e per il flusso A e C quando in possesso del pdf, si procede con l'invio vero e proprio della mail. Si chiede inoltre ad un service dedicato di restituire gli id dei pdf da allegare alla mail (vedi sotto nel dettaglio)
- Una volta inviata la mail, si va ad impostare l'id della mail e la data di invio effettivo nell'ultimo record dell'array *ImpostazioniValidazione*.

#### Gestione allegati email

Il responsabile degli allegati da includere alla mail validazione è il *AllegatiMailAllegato4ValidatoService*. Esso, in base al template della mail, ha la logica su cosa deve essere allegato. In particolare, nel caso del flusso B e D, nulla verrà allegato.

Nel caso del flusso A viene allegato l'allegato4 (di cui siamo sicuri di avere già id pdf), i documenti di identità selezionati dall'operatore (di default la modale di invio del modello A mostra tutti i documenti di identità selezionati) e i documenti banca, se l'utente ha confermato dalla popup di invio mail di volerli generare.

Nel caso del flusso C viene allegato l'allegato4 (di cui siamo sicuri di avere già id pdf) e i documenti banca, se l'utente ha confermato dalla popup di invio mail di volerli generare.

Per procedere con la generazione dei documenti banca, dapprima vengono recuperati tutti i dati che servono per la generazione di questi documenti, quindi, per ogni documento:

- vengono reperiti i bytes del documento generato in formato word
- viene convertito il documento da word a pdf
- viene persistito il documento pdf (avremo quindi in mano id pdf)

Al termine, per ogni documento effettivamente generato:

- viene creato un corrispettivo *document/externalDocument* a partire dal pdf, in stato *completo*, con adeguata tipologia documento, tramite il metodo _CreaDocumentFromPdf_ (introdotto con il flusso email e con la parte di sincronizzazione gesfin->gesdoc). Al termine di questo metodo, viene lanciato un messaggio per il recupero delle immagini (che avviene poi in asincrono; a noi per la mail è strettamente necessario il pdf, le immagini serviranno per gli operatori per accedere al dettaglio di questi documenti nella pagina dettaglio fascicolo)

Con gli id dei pdf degli allegati da allegare alla mail in mano, il servizio di invio email costruisce l'array di URL con cui valorizzerà la proprietà *AttachmentUris* .

<u>Nota</u>: si vedrà che la rotta utilizzata è *$"{host}/api/streams/{a}/streamPerMail"*; esiste già una rotta di GET nell'*FsStreamController* ma il formato di quanto ritornato non era sufficiente al progetto emails per allegare correttamente il file. Ho quindi introdotto una rotta ad hoc (è vero il nome è un pò infelice forse), che ritorna esattamente quanto richiesto. Inoltre, come condiviso durante uno standup, ho effettuato una ulteriore modifica in quel metodo per due motivi:

- il nome del file viene recuperato dalla omonima proprietà nell'oggettino streamMetadata. Ma se per i documenti banca questo nome è parlante e glielo assegno io in fase di generazione, per gli allegati4 provenienti da flusso gesdoc/cloud, questo nome è un objectId, quindi non parlante -> quindi abbiamo pensato, per non allegare files con nomi criptici, di formare il nome del file a partire dalla tipologia documento. Ma ho dovuto: 
  - 1) concatenare anche l'id del documento (o comunque un identificativo), perchè nel caso di due documenti della stessa tipologia (ad esempio due documenti identità per flusso Namirial), avremmo avuto due nomi files uguali e il progetto Emails non li supporta (o meglio, quando va a fare il download dei documenti va a creare una folder chiamata come il nome del file, quindi se gli diamo due files con nome uguale, lui creerà una sola folder e rimpiazzerà il contenuto del secondo file sul primo, quindi avremo un solo file allegato alla mail -> sarebbe sbagliato!)
  - 2) ho dovuto rimuovere spazi e lettere accentate dalla tipologia documento, perchè altrimenti il progetto Emails, nel creare la cartella chiamata come il nome del file, andava in errore

#### Flusso stand-by

Nel caso l'utente scelga il flusso B (Namirial in cui manca o telefono o doc identità o entrambi), abbiamo visto che viene impostata la proprietà StandBy = true. Questo comporta che l'allegato 4 venga visualizzato nella tab *Integrazioni richieste* nella sezione di *Verifica allegato 4*. L'operatore, quando avrà recuperato in modo autonomo i documenti mancanti, accederà, tramite questa sezione, nuovamente al dettaglio dell'allegato 4 e procederà nuovamente con la validazione. Poichè questa gestione dello standby era stata una nostra proposta e quindi avevamo "carta bianca" a riguardo, abbiamo pensato di valorizzare di default, quando utente clicca su Valida a partire da un allegato 4 in standby, l'opzione Namirial e di impostare come disponibili entrambi i documenti. Ovviamente poi l'utente potrà impostare ciò che desidererà, ma era un modo per velocizzare l'operatività. 

#### Blocco validazione per dati TAEG incompleti (rif. 4808)

Nella pagina di dettaglio allegato 4, nel caso il documento banca *TAEG* (compenso mediazione) sia previsto per il fascicolo (le regole si possono trovare nel *GenerazioneDichiarazioneTaegService*), viene mostrato un riquadro con i seguenti valori, in sola lettura, recuperati dalla sezione fatturazione di gesfin:

- Tipo premio + importo premio

- Costo consulenza a cliente

- Costi fissi a cliente (valore inserito dall'operatore + valore matrice)

Inoltre, se il documento è previsto per il fascicolo, viene verificato se ci sono dati incompleti oppure la generazione di tale documento TAEG è possibile. In particolare la logica per determinare se ci sono dati incompleti si trova nel metodo *RequiredDataAreSet* del service. In particolare le condizioni in presenza delle quali ci troviamo di fronte a dati incompleti sono le seguenti (almeno una deve essere verificata):

- tutti i valori siano null

- se il costo fisso a cliente non è valorizzato e il valore della matrice è di tipo testuale (mostrare risultato della matrice)

- il tipo premio è specificato, ma l'importo è nullo

In caso di dati incompleti, viene mostrato un avviso all'utente *ATTENZIONE: la generazione della documentazione è disabilitata; verifica i costi di fatturazione e mandato* e viene inibito il pulsante di **VALIDA**.

## Flusso scarta allegato 4 (rif. 4828)

Dalla pagina di dettaglio allegato 4, se l'operatore ritiene che l'allegato 4 non sia corretto, procederà con scartare tale documento. Viene chiesta conferma all'operatore tramite una popup. Se l'operatore decide di confermare, il sistema scaricherà in automatico l'allegato 4 in formato word (tramite chiamata al builder), quindi verranno impostate le seguenti proprietà sul "*documento allegato 4*":

- **Validato** = false (ad indicare che è stato scartato)
- **IsActive** = false (ad indicare che non è un più un documento che deve essere "lavorato" nella sezione di Verifica allegato 4 e pertanto non sarà più visualizzato in essa)
- **StandBy** = false (questo perchè il documento potrebbe essere stato messo in standby precedentemente e l'operatore si potrebbe accorgere successivamente, immagino in rari casi, che il documento invece era da scartare. In questo modo resettiamo la proprietà di standby in modo che non sia più visibile nella sezione dedicata)
- **DataVerifica** = data (per impostare la data in cui è stato scartato)

Quindi viene inviato un messaggio di DocumentoAllegato4Modificato, che verrà intercettato dal consumer dedicato. Esso, nel caso l'allegato 4 abbia origine CLOUD, andrà a creare un nuovo *document* ed un nuovo *externalDocument* per questo allegato4. Poi, per entrambe le origini CLOUD/GESDOC, viene aggiornato lo stato del documento a **Non corretto**.

<u>Questo flusso è stato rilasciato in produzione in data 1/6/2020</u>

Successivamente è stata introdotto il seguente flusso, che si va ad inserire al termine dell'esistente. Una volta impostate le proprietà di cui sopra, all'utente viene mostrata una popup che chiede all'operatore se desidera caricare la versione aggiornata del pdf. Questo perché può accadere che  l'operatore ritenga che l'allegato 4 non sia corretto ma che necessiti solo di una o più modifiche marginali per le quali non è necessario un invio al cliente per accettazione (es: aggiunta della data per firma olografa). In questo caso, l'operatore interviene sul documento word che il sistema gli ha scaricato, provvede a modificarlo, lo trasforma in pdf e poi lo ricarica tramite la popup visualizzata. 

Una volta chiuso il *FileUploader*, il file selezionato viene persistito sul file system (<u>Nota</u>: Attualmente il salvataggio dello stream e creazione del record nella collection *streamsMetadata* avveniva tramite la chiamata alla POST dell' *FsStreamsController*. Visto che nelle altre sezioni dell'applicazione si è cercato di rimuovere le chiamate alle rotte dei controller di Gesdoc da parte di services/consumer/repository di Gesdoc stesso, andando piuttosto ad invocare i relativi metodi messi a disposizione dai services, ho creato un *FsStreamsService* con un nuovo metodo per fare upload di un file pdf. Esso va a scrivere "manualmente" sul filesystem e quindi va a creare un nuovo record nella collection *streamsMetadata*.) e viene ritornato alla UI lo *streamId*. Quindi l'operatore clicca il pulsante di **Carica**.

Durante le operazioni che seguono, all'operatore viene mostrato un messaggio di *"Caricamento documento in corso..."* per diversi secondi:

- viene creato un nuovo *document*  (di tipo allegato4, relativo allo stesso fascicolo dell'allegato 4 scartato, non originale, con tutti i controlli visivi superati, con i metadati dell'allegato4, in stato *NonVerificato*) + *external document,* impostando sul document direttamente le proprietà pdf e pdfLight (*documentsService.CreaDocumentFromPdfWithImages*)
- per il recupero delle immagini a partire dal pdf, nell'altro metodo simile (creato sempre per il flusso validazione e per il flusso sync gesfin->gesdoc), chiamato *documentsService.CreaDocumentFromPdf*, il recupero delle immagini avviene tramite messaggi e un consumer dedicato che possiede la logica (un primo sms per recupero del token dal DocumentProcessing, un sms eventualmente rischedulato per chiedere se sono pronte le immagini, un sms ad attività conclusa). Ma nel nostro caso, non vogliamo che il processo sia asincrono perchè obiettivo è poter avere nel minor tempo possibile le immagini per poter caricare il dettaglio del nuovo allegato 4 e avere il viewer che visualizza le immagini. Allora abbiamo introdotto il metodo *CreaDocumentFromPdfWithImages*, in cui proviamo a recuperare prima il token, e poi le immagini, tramite un nuovo metodo GetImages, in cui andiamo a fare N tentativi di recupero immagini (i parametri di retry e delay sono stati introdotti ex novo nel web.config). Se non riusciamo nel tempo stabilito a recuperare le immagini (mi aspetto che sia un caso limite), allora facciamo fall back sul metodo classico a messaggi, in modo da poter però liberare l'utente.
- a fronte del messaggio di *DocumentoModificato* che viene buttato fuori dal metodo *AggiornaStato*, che chiamiamo nel *CreaDocumentFromPdfWithImages*, in modo asincrono verrà creato (tramite il consumer *GestisciDocumentoAllegato4Consumer*), un record di *DocumentoAllegato4*, di default senza presa in carico. Ma noi vogliamo che tale record abbia direttamente la presa in carico con l'utente che ha scartato il documento. Allora, sempre nel controller, dopo aver eseguito il punto precedente, andiamo a creare manualmente un nuovo record di DocumentoAllegato4 e ne facciamo l'upsert. Poi chiamiamo subito il metodo che ne imposta la presa in carico.
- avvertiamo l'utente che il caricamento si è concluso correttamente e ricarichiamo la pagina, modificando ad hoc l'url per poter caricare il dettaglio del nuovo allegato 4 caricato. 

## Effetti collaterali
Questi interventi hanno portato ad alcuni effetti collaterali:        
- Il cliente ha perso l’univocità del contatto vedendosi recapitare email da diversi uffici che operavano all’oscuro dello stato di avanzamento della pratica per attività effettuate di altri uffici       
-  L’introduzione di funzionalità direttamente disponibili al cliente ha consentito il verificarsi di interazioni che hanno portato alla generazione multipla di documenti Allegato 4 con conseguente necessità di sincronizzazione tra uffici.

## Indicazioni pratiche per setup in locale

Vi lascio le configurazioni che io utilizzo in locale per poter testare tutto il giro e con cui mi trovo bene:

- RabbitMQ locale (necessario virtual host gesfin.full)
- nel web.config imposto <add key="GesfinEmailApiUri" value="http://localhost:8080" />
- faccio partire in locale il progetto *Gesfin.Emails* impostando nel _dowload.js_ le credenziali della mia macchina e nel _build.js_ e _development.js_ la porta 5025. 
- predispongo nel db locale del progetto *Gesfin.Emails* i quattro template utilizzati (che ad oggi 2/7 si trovano a questo link, in cui dovete variare l'host, https://gitlab.com/codiceplastico/NsaGroup/gesfin.documentation/-/issues/154#note_359298893)
- faccio partire in locale un server SMTP "fake" con docker: `docker run -d --name fakeSmtpServer -p 5080:5080 -p 5081:5081 -p 5025:5025 gessnerfl/fake-smtp-server` che poi è facilmente accedibile da UI, per consultare le email inviate e relativi allegati, all'url `http://localhost:5080/`
- nel web.config, punto ai db mongo locali e al builder di test e robinhood di test.
- nel web.config imposto     `<add key="FileSystemRootPath" value="D:\Data\tempGesdoc" />` (o comunque una vostra folder esistente). Questo per poter fare upload su filesystem in locale.
- nell'app.config del DocumentProcessing.Host imposto   `<add key="stream.LocalStorageRoot" value="D:\Data\tempGesdoc" />` (non deve essere necessariamente uguale al percorso precedente). Questa è la folder nella quale il document processing crea le sottocartelle per estrarre le immagini dai pdf.
- Ultima cosa: se utilizzate un allegato 4 presente nella sezione Verifica Allegato 4 con origine CLOUD, sono andata a creare su filesystem (e nella streamsMetadata) i files corrispondenti alle immagini che trovate nella draftExternalDocument. Altrimenti se usate un allegato già esistente con origine GESDOC, accertatevi di creare su filesystem (e nella streamsMetadata aggiornare il path puntando a quello vostro locale) i files corrispondenti sia alle immagini che al pdf che trovate nell'oggetto _document_ (nella collection _documents_). Questo perchè? Perchè le immagini vi servono per essere visualizzate nel viewer, mentre il pdf (nel caso di origine GESDOC; nel caso di origine CLOUD come ho spiegato sopra il pdf viene creato in fase di validazione) serve in fase di invio mail. 
- Ultimissima cosa: per il flusso Namirial alla mail vengono allegate anche le carte identità. Quindi nel caso il vostro fascicolo ne avesse, accertatevi di creare su filesystem (e aggiornare nella streams metadata il path) anche i files relativi a quelle carte identità!         

### Effetti collaterali
Questi interventi hanno portato ad alcuni effetti collaterali:        
- Il cliente ha perso l’univocità del contatto vedendosi recapitare email da diversi uffici che operavano all’oscuro dello stato di avanzamento della pratica per attività effettuate di altri uffici       
-  L’introduzione di funzionalità direttamente disponibili al cliente ha consentito il verificarsi di interazioni che hanno portato alla generazione multipla di documenti Allegato 4 con conseguente necessità di sincronizzazione tra uffici.
