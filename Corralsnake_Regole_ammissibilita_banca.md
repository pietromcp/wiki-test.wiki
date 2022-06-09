# Introduzione
## Video introduttivi
- [Introduzione funzionale](https://drive.google.com/file/d/1vUGw2NYD7wqc_HO9rGTSAsO6mIlA44ld/view?usp=sharing)
- [Introduzione tecnica](https://drive.google.com/file/d/1UTobSkeZCKIlWq2JRkCbxY2kwWJXNdzd/view?usp=sharing)

## WIP - Bozze appunti

💡 Definizione ammissibilità
Ammissibilità è un termine ampio in NSA. Di solito è legato al fondo di garanzia MCC. Ma in questo caso indica l’ammissibilità di un cliente in relazione alla banca con cui NSA non lavora (ammissibilità banca o bancabilità). 

livelli di controllo ammissibilità

- livello normativo (a forndo di garanzia)
- livello NSA
- livello singolo banca

In questo modo cercano di capire i potenziali clienti con parametri che rispettano le policy corrette.

Nella prima fase avrà effetto sul fatto che l’azienda venga contatta o no o che venga contattata da una specifica banca (per cui rispetta le policy).

Il ricalcolo delle regole potrebbe modificare l’ammissibilità di un’azienda. Il ricalcolo avviene in base a una serie di variazioni dei parametri dell’azienda. Esistono già dei messaggi che scatenano queste modifiche in corralSnake ritriggerando applicazione regola.

Cambiano le logiche vengono ricalcolate tutte le regole.

Se cambia una regola per ora cambia pietro e ricalcola per tutti, in futuro UI per lasciare calcolare a loro. 

3 possibili valori di ammissibilità:

- positivo
- negativo
- errore (se almeno un predicato va in errore)

Per NSA è importante solo il positivo

Regola: insieme di predicati con nome, fonte e operazioni sui parametri.

Dove ci sono numeri strani sono riferimenti a voci di bilancio.
Predicato particolare: OR generalizzato (se almeno n di m condizioni sono verificate)

Sono state introdotte classi per ogni tipo di predicato.

Sul singolo predicato si può indicare (non obbligatorio) quale valore deve avere se genera un errore (è possibile che se non c’è un valore di un dato, la regola che lo usa sia true).

Il motore di calcolo butta fuori azienda, regola, risultato e altre info (banca, prodotto e legge di riferimento)

Ogni volta che una regola viene ricalcolata viene lanciato un messaggio che verrà letto da chi si mette in ascolto.

Attività svolte:

- corralSnake non aveva tutti i dati necessari per alcune regole → sono state introdotte (per esempio legate alle regioni e al numero di dipendenti)
    - l’info viene cercata o in messaggi già esistenti o consumandone di nuo
    - oppure query su robinhood
- Codificare queste regole → c’era già un’implemetazione su [[Flee](https://github.com/mparlak/Flee)](https://github.com/mparlak/Flee), ma non supportava alcuni predicati strani (or con almeno n di…). In più non permetteva di ottimizzare alcune cose → implementazione di classi che implementano i vari tipi di predicato (classi che implementano or, and, maggiore, espressioni, costanti ecc…)
- Sistemazione vari problemi e dubbi nsa
    - aggiunta variante per poter indicare per ogni singolo predicato quale sarebbe il valore da avere in caso di errore


# File originali di definizione delle regole
## 24/05/2022
- [V.2022.05.24 - Parametri Ammissibilità banche.xlsx](https://github.com/CodicePlastico/backlog-nsa/files/8860017/V.2022.05.24.-.Parametri.Ammissibilita.banche.xlsx)
- Email di Marco Zanaglio:
```
Ciao Pietro,
allego file dove è stata depurata delle regole commerciali  la regola generale di “buon senso” .
E’ rimasta quindi la condizione di Ammissibilità (che integra la forma giuridica) e la condizione sugli Ateco.
Grazie
```
- Sulla base di questo file è dunque stata aggiornata la sola regola "generale",mentre sono rimaste inalterate le regole legate alle singole banche.
## 16/05/2022
- [V.2022.05.16 - Parametri Ammissibilità banche.xlsx](https://github.com/CodicePlastico/backlog-nsa/files/8860020/V.2022.05.16.-.Parametri.Ammissibilita.banche.xlsx)
- [V.2022.05.16 - Descrizione modifiche.docx](https://github.com/CodicePlastico/backlog-nsa/files/8860021/V.2022.05.16.-.Descrizione.modifiche.docx)

# Approfondimento tecnico
## Predicati disponibili
- `AndPredicate`: and logico tra n predicati figli
- `OrPredicate`: or logico tra n predicati figli
- `NotPredicate`: not logico di un predicato
- `AtLeastNPredicate`: "almeno n" di un insieme di predicati figli
- `RuleReferencePredicate`: riferimento al *root predicate* di un'altra regola, referenziata per id
- `GtPredicate`: operatore >, tra espressioni numeriche
- `GtePredicate: operatore >=, tra espressioni numeriche`
- `LtPredicate`: operatore <, tra espressioni numeriche
- `LtePredicate`: operatore <=, tra espressioni numeriche
- `EqPredicate`: operatore ==, tra espressioni numeriche
- `NeqPredicate`: operatore !=, tra espressioni numeriche
- `ContainedInPredicate`
- `StringEqPredicate`: operatore ==, tra espressioni stringa
- `StringContainedInPredicate`
- `ClasseFinanziariaMccLtePredicate`
- `FasciaMccLtePredicate`
- `IsStartupPredicate`: vero se la data costituzione azienda risale a meno di tre anni nel passato
- `ConstitutedSinceLessThanPredicate`: vero se la data costituzione azienda risale a meno di n anni nel passato
- `Ateco2007Predicate`: predicato che confronta il codice ateco dell'azienda con un insieme di valori, con due modalità di valutazione (e la possibilità di lavorare in logica negata):
    - modalità `Matches`
    - modalità `Starts`

## Espressioni numeriche supportate
- ConstantExpression: valore numerico costante, specificato in sede di definizione del predicato
- VariableExpression: valore numerico corrispondente ad uno dei *parametri* disponibili per l'azienda su cui si sta conducendo la validazione (es: PdCerved, voci di bilancio B????, ...)

## Espressioni testuali supportate
- ConstantStringExpression: valore testuale costante, specificato in sede di definizione del predicato
- VariableStringExpression: valore testuale corrispondente ad uno dei *parametri* disponibili per l'azienda su cui si sta conducendo la validazione (es: StatoPlafond, Regione, , ...)

## Codifica manuale predicati ed espressioni
Ciascun tipo corrispondente ad un predicato e ad una espressione prevede un tipo associato "serializzabile", il cui nome si ottiene (per convenzione) aggiungendo il suffisso `Document` al nome del tipo.
Codificando a mano le regole, nello script JS contenente i comandi di insert sul DB sarà dunque necessario indicare i tipi dei documenti utilizzando i nomi dei tipi serializzabili: ad esempio, per definire un predicato di tipo `Or` si utilizzerà `"_t": "OrPredicateDocument"`.
Esempi di codifica di regole sono disponibili in `scripts/insert-all-rules.js`, script contenente la definizione di tutte le regole attualmente censite nel sistema.

# Operatività
## PostMan
Nella codebase è presente un file `docs/CorralSnake.postman_collection.json` contenente la collection [PostMan](https://www.postman.com) di tutte le chiamate utilizzate per interagire con il sistema; ad alcune di tali chiamate si fa riferimento, a titolo di esempio, nelle sezioni che seguono.
Per utilizzare le richieste presenti in tali collection è necessario definire, a livello di [environment PostMan](https://learning.postman.com/docs/sending-requests/managing-environments), la variabile `CORRALSNAKE_API`; di seguito i valori da utilizzare per puntare, in diverse modalità, ai diversi ambienti:
| Ambiente   | Modalità                                            | Valore CORRALSNAKE_API                                                           |
| ---------- | --------------------------------------------------- | -------------------------------------------------------------------------------- |
| Locale     |                                                     | http://localhost:8005/api                                                        |
| Test       | Da macchina fisica in VPN                           | http://192.168.1.182:8005/api                                                    |
| Produzione | Da macchina fisica in VPN                           | http://192.168.1.103:8005/api                                                              |
| Test       | Da macchina fisica tramite macchina virtuale in VPN | http://VM_NAME_OR_IP:VM_FORWARDED_TEST_PORT/api<br />Es: http://venere:22014/api |
| Produzione | Da macchina fisica tramite macchina virtuale in VPN | http://VM_NAME_OR_IP:VM_FORWARDED_PROD_PORT/api<br />Es: http://venere:23014/api |


## Aggiornamento regole
Al momento non è disponibile alcune interfaccia utente per l'inserimento e la modifica delle regole note al sistema. Intervenire sulle regole richiede pertanto di
- modificare il file `scripts/insert-all-rules.js` come da variazioni delle regole richieste dal cliente
- eseguire tale script tramite il cliente `mongo`, puntando al database dell'ambiente d'interesse. La cosa può essere effettuata utilizzando lo script BASH `scripts/insert-rules.sh` (nel quale è possibile impostare la variabile `mongo_url` in modo da puntare al DB desiderato) oppure invocando direttamente il comando `mongo --disableImplicitSessions ${mongo_url} insert-all-rules.js` dove `mongo_url` è qualcosa come `mongodb://localhost/corralsnake`.

## Avvio una simulazione ed estrazione dei risultati
### Avvio di una simulazione
È possibile avviare una simulazione effettuando la chiamata API
```
POST /api/simulations
{
    "draftId": "0628a7cb-3866-45c4-b2ca-f99ce554f000"/*,
    "taxCodes": [], // lista di uno o più codifi fiscali di azienda
    "taxCodeCsv": "" // encoding base64 di un file di testo contenente i codici fiscali, uno per riga
}
```
In assenza di `taxCodes` e `TaxCodeCsv`, la simulazione viene eseguita su tutte le aziende disponibili (cioè per le quali è presente un documento nella collection *parameters*).

Es: Chiamata PostMan *Start simulations/Start simulations (benchmark)/Start SIM Rule 000 "Ammissibilità 662"*
### Estrazione dei risultati di una simulazione (aggregati per regola), con dettaglio dei risultati dei singoli predicati

### Estrazione dei risultati di una simulazione (aggregati per azienda)
L'estrazione dei dati aggregati per azienda delle simulazioni di una serie di regole su una serie di aziende può essere effettuata tramite la chiamata API
```
POST /api/rules/result/by-company
{
    "ruleIds": [
        "0628a7cb-3866-45c4-b2ca-f99ce554f000",
        "0628a7cb-3866-45c4-b2ca-f99ce554f001",
        "0628a7cb-3866-45c4-b2ca-f99ce554f002"
    ],
    "taxCodes": [
        "01565270491",        "00933920290",        "01397590355",
       "03324700362",        "05590900485",        "02208440442",
       "02160070229",        "00411590474",        "02385320367",
       "02493570069",        "11817700963",        "03209730724",
       "03323450167",        "02848510968",        "03613401201",
       "02312770064",        "03388541207",        "03755190612"
    ]
}
```
Es: Chiamata PostMan *Get Rules Result (by company)*

che restituisce i dettagli delle ultime simulazioni disponibili delle regole indicate sui dati delle aziende indicate.
L'aggregazione di tali dati è per azienda: per ciascuna di esse cioè è indicato il valore assunto da ciascuna regola.

Per motivi pratici NSA preferisce ricevere il risultato in formato CSV. Uno script (NodeJs) di "trasformazione" dell'output della chiamata suddetta nel formato richiesto è disponibile nella directory `scripts` e può essere lanciato come segue:
```
node extract-per-company-report.js response.json > response.txt
```
dove `response.json` è il file nel quale è stato salvato il payload di risposta della chiamata API di cui sopra.

### Estrazione dei risultati di una simulazione (aggregati per regola)
L'estrazione dei dati delle simulazioni di una serie di regole su una serie di aziende può essere effettuata tramite la chiamata API
```
POST /api/rules/result/by-rule
{
    "ruleIds": [
        "0628a7cb-3866-45c4-b2ca-f99ce554f000",
        "0628a7cb-3866-45c4-b2ca-f99ce554f001",
        "0628a7cb-3866-45c4-b2ca-f99ce554f002"
    ],
    "taxCodes": [
        "01565270491",        "00933920290",        "01397590355",
       "03324700362",        "05590900485",        "02208440442",
       "02160070229",        "00411590474",        "02385320367",
       "02493570069",        "11817700963",        "03209730724",
       "03323450167",        "02848510968",        "03613401201",
       "02312770064",        "03388541207",        "03755190612"
    ]
}
```
Es: Chiamata PostMan *Get Rules Result (by rule)*

che restituisce i dettagli delle ultime simulazioni disponibili delle regole indicate sui dati delle aziende indicate.
**Tali dettagli comprendono il valore di ciascun predicato presente nella regola, a qualunque livello di profondità (il che è ed è stato utile in fase di *tuning* delle regole stesse da parte del cliente).**

Per motivi pratici NSA preferisce ricevere file in formato non JSON. Uno script (NodeJs) di "trasformazione" dell'output della chiamata suddetta in formato *plain text* è disponibile nella directory `scripts` e può essere lanciato come segue:
```
node extract-per-rule-report.js response.json > response.txt
```
dove `response.json` è il file nel quale è stato salvato il payload di risposta della chiamata API di cui sopra.