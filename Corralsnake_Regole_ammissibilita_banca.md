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

# Operatività
## Avviare una simulazione ed estrarne i risultati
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