Allegati versione 16:
 - [FEA20_DettaglioXML V16.docx](/projects/nsa/notebook/raw/Attachments/FEA20_DettaglioXML%20V16.docx)
 - [FEA20 - Allegato – Tabelle Tipologiche V16.xlsx](/projects/nsa/notebook/raw/Attachments/FEA20%20-%20Allegato%20%E2%80%93%20Tabelle%20Tipologiche%20V16.xlsx) 
 - [FEA20_InputValidation_v16.zip](/projects/nsa/notebook/raw/Attachments/FEA20_InputValidation_v16.zip) 

Allegati versione 17:
 - [FEA20_DettaglioXML-V17.pdf](uploads/6cdb1164eb6e4a8c76e57b5298e4c5c9/FEA20_DettaglioXML-V17.pdf)
 - [FEA20_InputValidation-V17.cs](uploads/830629e57f3faa373b32f5352c111a44/FEA20_InputValidation-V17.cs)
 - [FEA20_OutputValidation-V17.xsd](uploads/9b17218733ddb382db64e304b29b5966/FEA20_OutputValidation-V17.xsd)
 - [FEA20-Allegato-_-Tabelle-Tipologiche-V17.xlsx](uploads/bff50415ec6d8c9925debdd14849c16a/FEA20-Allegato-_-Tabelle-Tipologiche-V17.xlsx)

# Invio domanda XML a MCC
Questo documento ha lo scopo di descrivere la funzionalità di Gesfin che permette di gestire il tracciato richiesto dalla procedura FEA 2 (Fogli Elettronici Agevolati) per l'invio massivo delle domande al fondo di garanzia MCC. 

Le specifiche del servizio FEA 2 sono attualmente disponibili al seguente link:

http://www.fondidigaranzia.it/normativa-e-modulistica/guide-e-manuali/

**La soluzione implementata in Gesfin è compatibile con la versione 17 del servizio FEA 2. Attualmente dal link sopra indicato è possibile recuperare la documentazione dell'ultima versione rilasciata da MCC.**

## Descrizione funzionale

La procedura per l'invio massivo delle domande si articola nelle seguenti fasi:

1. Compilazione della domanda relativa ad un singolo fascicolo.
2. Generazione della distinta, in cui vengono raggruppate una o più domande da inviare a MCC.
3. Invio del file della distinta a MCC.
4. Impostazione della data di presentazione della distinta.

Gesfin permette di gestire le fasi 1, 2 e 4 della procedura.

### Compilazione della domanda

Gesfin prevede un'apposita pagina per la compilazione della domanda relativa ad un fascicolo da inviare a MCC, a cui è possibile accedere dalle pagine `Dettaglio Fascicolo`  e `Pratiche da presentare` selezionando prima il menu `Azioni` e poi una delle seguenti opzioni:

* `Crea domanda XML MCC`
* `Visualizza domanda XML MCC`

Le due opzioni vengono visualizzate in alternativa in base all'esistenza o meno di una domanda associata al fascicolo. La pagina di compilazione della domanda può essere aperta in modalità di sola lettura anche dalla pagina di gestione delle distinte.

Quando viene creata una nuova domanda, alcuni campi richiesti dal tracciato vengono automaticamente popolati da Gesfin utilizzando le informazioni del fascicolo e dell'azienda ad essa collegati.
L'operatore ha comunque la possibilità di modificare manualmente questi campi in fase di compilazione.

Le informazioni richieste dal tracciato sono suddivise in sezioni. Le regole per la compilazione della domanda sono definite dalle specifiche del servizio FEA 2. 
La compilazione di alcune sezioni e di alcuni campi diventa obbligatoria oppure opzionale in funzione del valore di altri campi del tracciato. I campi non richiesti vengono automaticamente disabilitati da Gesfin.

Le regole principali che caratterizzano la compilazione di una domanda sono le seguenti:

* Durante la compilazione, l'operatore può salvare i dati inseriti in qualsiasi momento. Gesfin oltre a salvare i dati, verifica la completezza e la validità delle informazioni fornite.
* Quando i dati forniti sono completi, l'operatore è in grado di generare la domanda. Solo le domande generate possono essere incluse all'interno di una distinta per essere inviate a MCC.
* Una domanda generata può essere successivamente modificata, ma l'operatore dovrà ri-generare la domanda al termine delle modifiche.
* Dopo essere stata inclusa all'interno di una distinta, una domanda non può più essere modificata e può essere visualizzata in modalità di sola lettura. In questo caso, Gesfin offre la possibilità di creare una nuova domanda per il medesimo fascicolo. La nuova domanda può essere generata 
  - importando da zero i dati da Gesfin,
  - copiando tutti i dati inseriti nella domanda precedente.

Ad un fascicolo possono essere associate più domande, ma solo l'ultima di queste può essere in fase di compilazione (cioè non ancora inclusa in una distinta). Quando sono presenti più domande per il medesimo fascicolo, il menu `Visualizza domanda XML MCC` nelle pagine `Dettaglio Fascicolo`  e `Pratiche da presentare` provoca l'apertura dell'ultima domanda creata.

### Gestione delle distinte
Gesfin prevede un'apposita pagina per la gestione delle distinte da inviare a MCC a cui è possibile accedere selezionando l'opzione `Fascicoli -> Gestione distinte` dal menu principale dell'applicazione.
Le regole principali che caratterizzano la gestione di una distinta sono le seguenti:

* In ogni distinta è possibile includere una o più domande. Una domanda può essere inclusa in una distinta solo se è già stata generata e se non è ancora stata inclusa in un'altra distinta.
* Tutte le domande incluse in una distinta devono afferire al medesimo _codice soggetto ente_. Il codice soggetto ente di una domanda è ricavato da una tabella di mapping in funzione della _banca_ associata al fascicolo a cui si riferisce la domanda.
* Ogni domanda è associata a un "identificativo operazione", costituito da un numero progressivo (diverso per ogni _codice soggetto ente_). L'identificativo viene creato durante la prima generazione della domanda. Se la generazione viene invalidata a causa di un salvataggio successivo, l'identificativo operazione rimane valido.
* Ogni distinta è contraddistinta da un _codice soggetto ente_ (quello a cui sono associate a tutte le domande incluse) e da un numero progressivo (diverso per codice soggetto ente).
* In fase di creazione di una distinta, viene generato un file XML in cui vengono salvati i dati della distinta e delle domande incluse.
* Il contenuto del file XML ed il suo nome devono rispettare le regole definite dalle specifiche del servizio FEA 2.
* La pagina di gestione delle distinte di Gesfin permette di scaricare il file XML della distinta in un file di archivio. NSA invia il file di archivio scaricato da Gesfin a MCC per inoltrare la domanda al fondo di garanzia. 
* Dopo l'inoltro della domanda a MCC, è possibile impostare su Gesfin la data di presentazione della distinta. La data di presentazione della distinta viene automaticamente riportata anche nei fascicoli associati alle domande incluse nella distinta.

## Note tecniche

I dati per la gestione delle domande e delle distinte sono salvati nelle seguenti tabelle del database di Gesfin:

* `XmlMccDomande`
* `XmlMccDistinte`
* `XmlMccDistinteStream` (contenuto binario del file XML associato ad una distinta)
* `XmlMccCodiceSoggettoEnte` (mapping tra banche e codice soggetto ente)
* `XmlMccDatiReferenteRichiedente` (dati di NSA automaticamente riportati da Gesfin nella sezione Dati Richiedente di ogni domanda creata)

Il file XML di una distinta deve rispettare il formato definito dal file XSD fornito con le specifiche del servizio FEA 2. 
Il file XSD è incluso in Gesfin.
I dati inseriti in fase di compilazione di una domanda vengono salvati in formato JSON nella tabella `XmlMccDomande`.
Quando una domanda viene generata, Gesfin converte la domanda dal formato JSON al formato XML e valida il contenuto XML sulla base del file XSD del servizio FEA 2.
La domanda in formato XML non viene salvata sul database, ma in caso di successo la domanda viene marcata come "pronta per essere inclusa in una distinta".
Ogni successivo salvataggio della domanda comporta la modifica del formato JSON e di conseguenza viene rimossa la marcatura che indica la domanda come "pronta per essere inclusa in una distinta".
Quando viene creata una distinta, ogni domanda selezionata viene nuovamente convertita in formato XML a partire dal formato JSON. 
Le domande in formato XML vengono concatenate all'interno del file XML della distinta che viene infine validato sulla base del file XSD del servizio FEA 2.