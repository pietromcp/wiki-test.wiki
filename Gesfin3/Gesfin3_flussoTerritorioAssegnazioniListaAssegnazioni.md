**Flusso di massima dal mapping del territorio in Gesfin3 al calcolo assegnazioni  in Gesfin1**

## Mapping territorio ##
Nell'applicativo Gesfin3 (raggiungibile attualmente in test sul 192.168.1.162 e in prod al 192.168.1.158) gli operatori addetti di NSA hanno la possibilità di **mappare il territorio**. Cosa vuol dire? Vuol dire definire una serie di **associazioni** tra banche (rappresentata da una specifica filiale) e comuni. Alcune regole:
 - ogni comune può essere associato ad una o più banche (tramite l'associazione ad una filiale per ogni banca)
 - ogni banca può avere zero o una associazione verso un comune (tramite una filiale della banca)

Le banche/aree/filiali sono censite in Gesfin3 (che quindi è l'owner di queste entità) e poi dati vengono propagati (tramite il progetto di Gesfin3 Caronte, che si sottoscrive ad eventi in Gesfin3 e va ad eseguire delle SP di Gesfin1, che hanno lo schema `Gesfin3`) in Gesfin1, nelle classiche tabelle dbo.Banks/BankAreas/BankSubsidiaries e in tre tabelle aggiuntive (non era infatti possibile all'epoca aggiungere colonne alle tre dbo.XXX in quanto sotto sync framework) denominate Manually.Banche/Aree/Filiali (la chiave per collegare i record di una all'altra è il codice banca/area/filiale; infatti in gesfin3 l'identificativo **univoco** di una banca/area/filiale è il suo codice (_id nelle collection mongo); l'id numerico è solo lato Gesfin1), che contengono altri dati tipici di Gesfin3 (ex. Corporate, SogliaCorporate, Attiva).

Il mapping del territorio eseguito in Gesfin3 viene propagato in Gesfin1 (sempre tramite Caronte) nella tabella `dbo.BankMap`. Essa contiene l'id del comune (vedi tabella `dbo.Cities` per tutti i valori), l'id (gesfin1) della filiale retail associata al comune e l'**eventuale** id (gesfin1) della filiale corporate associata al comune. 

**Breve parentesi sul concetto di filiali retail e corporate** (che tornerà utile nel calcolo assegnazioni)
Alcune banche hanno il concetto di filiali corporate. Tali filiali sono delle "filiali logiche", spesso non ubicate in un indirizzo fisico specifico, che hanno lo scopo di gestire aziende con fatturati molto alti. In particolare ogni banca che ha la gestione corporate definisce una "soglia" di fatturato che serve per discriminare le aziende che verranno legate ad una filiale retail da quelle che verranno legate alla filiale corporate, sulla base del loro fatturato.
Ai fini del mapping territorio, la **prima regola elencata prima viene estesa con questa logica**:
 - ogni comune può essere associato ad una o più banche (tramite l'associazione ad una filiale retail per ogni banca e ad una eventuale filiale corporate per ogni banca)
Lato Gesfin1, l'informazione se una banca ha o meno la gestione corporate è rappresentata dalla colonna "Corporate", che assume il valore:
 - `0` per indicare che la banca **non** ha la gestione corporate
 - un numero maggiore di uno per indicare che la banca **ha** la gestione corporate e in particolare tale numero rappresenta la soglia di fatturato per quella banca

## Calcolo assegnazioni aziende ##
A partire dal mapping del territorio (quindi dal set di associazioni comuni/banche), si vanno a definire le **assegnazioni** (cioè i legami tra aziende e banche).
 - Dove vengono salvate queste assegnazioni? Nella tabella di gesfin1 `dbo.AssignedBanks`. 
 - Quali sono le informazioni più importanti di questa tabella? CompanyId, BankId, BankSubsidiaryId, AutorizzazioneBanca/TipoCliente, AssegnazioneManuale. Esse indicano l'azienda, la banca cui essa è assegnata e in particolare la filiale (sia essa retail o corporate), l'informazione sull'autorizzazione che la banca ha dato ad NSA per lavorare con tale azienda, l'informazione se tale azienda è già cliente o meno di tale banca, l'informazione se questo legame tra azienda e filiale è stato "impostato" dal sistema oppure è stato "aggiunto/modificato" manualmente dagli operatori di NSA tramite UI oppure tramite la geolocalizzazione.
 - Chi calcola le assegnazioni? Una stored procedure di Gesfin1, chiamata Gesfin3.CalcolaAssegnazioni che, riassumendo all'osso quello che fa:
  - esegue una SP che va a staticizzare il fatturato delle aziende in una tabella ACL.Aziende
  - fa il prodotto cartesiano tra le associazioni comune-banca(filiale) e le aziende ubicate (sede operativa se esiste, altrimenti sede legale) in quel comune. In output avrà i legami azienda-banca (con filiale retail o corporate a seconda della gestione corporate della banca e del fatturato dell'azienda). NB: lato gesfin3 non sono obbligati ad impostare, per le banche con gestione corporate attiva, una filiale corporate per ogni comune in cui impostano una filiale retail. Sarebbe buona norma farlo ma potrebbero dimenticarsi. Per sopperire a questo, ci hanno chiesto che, in fase di calcolo assegnazioni, se un'azienda dovrebbe essere assegnata ad una filiale corporate ma tale filiale corporate non è stata impostata per quel comune, allora viene fatto un fallback sulla filiale retail. in questo modo abbiamo sempre una filiale da assegnare alle aziende.
  - le assegnazioni frutto di questo prodotto cartesiano, che nella SP vengono messe in una tabella temporanea, vanno scremate secondo alcune logiche che man mano ci ha indicato (ad esempio se una filiale è stata sospesa definitivamente ma l'hanno ancora lasciata mappata nel territorio, elimino le assegnazioni con essa).
  - quindi si vanno a confrontare le assegnazioni proposte dalla SP con le assegnazioni presenti nella dbo.AssignedBanks (a parità di id azienda e id banca) e si distinguono tre casi:
    - le assegnazioni che la SP propone e che non ci sono nella dbo.AB -> vengono inserite
    - le assegnazioni che la SP non propone e che ci sono nella dbo.AB -> vengono eliminate (ma solo sotto certe condizioni, vedi SP per i dettagli)
    - le assegnazioni che la SP propone e che ci sono nella dbo.AB e che hanno una filiale diversa -> la filiale viene aggiornata (ma solo sotto certe condizioni, vedi SP per i dettagli
- Quando gira questa SP? ogni mattina alle 6 come uno degli step del job "assegnazioni" + tutte le volte che da UI di gesfin1 viene cambiato il comune della sede legale/operativa di un'azienda, viene mandato un messaggio al workflow, il quale chiama un servizio WCF di Gesfin3 il quale va a chiamare la nostra SP Gesfin3.calcolaAssegnazioni ==> QUINDI NON GIRARE MAI A MANO LA SP DURANTE LA GIORNATA PERCHÈ NON DEVE SOVRAPPORSI CON UNA EVENTUALE ESECUZIONE IN CORSO
 - Nella tabella dbo.AziendeInAssegnazione troviamo le aziende che in quel momento hanno scatenato il calcolo della procedura. La tabella viene troncata quando l'esecuzione della SP è terminata

## Liste assegnazioni per banca ##

Un'altra funzionalità che viene gestita a livello di Gesfin3 sono le liste assegnazioni per banca. 
Nella pagina di dashboard vengono mostrate, suddivise per banca, tutte le aziende che presentano (nelle righe di dbo.AssignedBanks) l'autorizzazione banca non definita (e che non siano già state incluse nelle liste assegnazioni). Cliccando sul nome banca, si può vedere il parziale delle aziende suddivise per forma giuridica.
A partire da questi parziali si possono creare delle liste assegnazioni (i nominativi vengono "spostati" in una lista assegnazioni, visibili nella pagina di ListeAssegnazioni). Tali nominativi vengono inviati alla banca (tramite il download di un file excel), viene chiesto alla banca di impostare autorizzazione/tipocliente, e poi viene ricaricato il file, che andrà ad aggiornare i valori in AssignedBanks. 
le liste possono anche essere eliminate.
La mattina, nel job delle 6 Assegnazioni, uno step esegue la SP **Gesfin3.AllineaListeAssegnazione**, che altro non fa che andare a calcolare il contenuto della tabella Gesfin3.Assegnazioni, che racchiude tutte le aziende da mostrare nella dashnoard, con eventuale id della lista assegnazioni di appartenenza (in quel caso non verrebbe mostrata nella dasboard),
Questa SP pùo essere eseguita quando si vuole durante la giornata, non intacca altri punti. Cristina spesso chiede di eseguirla (chiede di aggiornare la dashboard). Perchè? perchè ogni tanto elimina le liste,perchè ad esempio ha sbagliato a crearle o perchè ha importato delle liste in cui la banca ha specificato i valori solo per alcune aziende, quindi in fase di caricamento i record non valorizzati vengono tracciati come in errore, ma basta eliminare la lista e i nominativi tornano di nuovo nel calderone in quanto hanno ancora autorizzazione/tipoCliente non impostato --> il problema è che tornano di nuovo nel calderone al prossimo giro della SP. Quindi per non aspettare la mattina dopo, spesso chiede di farla girare nuovamente. Ci mette pochi secondi a girare, non ha bisogno di parametri!


