# Aggiornamento regole matrici banca
## Introduzione
Quando NSA chiede di aggiornare le regole di calcolo dei costi esposti sul fascicolo invia un documento excel contenente 8 fogli, ciascuno relativo a un tipo di costo diverso. Ogni foglio mette in relazione uno dei tipi di costo con le varie banche (da qui il termine "matrice"), dal momento che NSA può avere accordi diversi con le varie banche. Poiché un fascicolo è associato una banca, i costi esposti saranno calcolati mediante le regole relative a tale banca. Vi sono alcune banche che non hanno regole "specifiche" ma rientrano nelle regole del tipo "per tutte le altre banche".

## Tipi di costo
Per ciascun fascicolo, nella pagina di dettaglio fascicolo > sezione "FATTURAZIONE" si trovano i costi. Nella tabella di seguito sono in relazione:

 - La voce presente nella pagina di dettaglio fascicolo
 - Il nome del foglio excel relativo
 - La tabella nella quale vengono salvati i costi calcolati

| Voce Gesfin             | Foglio excel                   | Tabella                                       |
|-------------------------|--------------------------------|-----------------------------------------------|
| Incarico a banca        | INCARICO A BANCA               | BankCommissionCostCalculationRules            |
| Incarico a banca        | INCARICO A BANCA SERVICE\*       | BankCommissionCostUserSystemCalculationRules  |
| Mediazione a banca      | MEDIAZIONE A BANCA 662 CONS    | MediationAtBankCostCalculationRules           |
| Mediazione a banca      | MEDIAZIONE A BANCA 662 NO CONS | MediationAtBankCostCalculationRules           |
| Mediazione a banca      | MEDIAZIONE A BANCA SERVICE\*   | MediationAtBankUserSystemCostCalculationRules |
| Costi garanzia          | COSTO GARANZIA                 | WarrantyCostCalculationRules                  |
| Costi istruttoria banca | COSTI ISTRUTTORIA BANCA        | BankPreliminaryCostCalculationRules           |
| Costi fissi a cliente   | COSTI FISSI NSA                | CustomerCommissionCostCalculationRules        |

\* I fogli excel che finiscono con "SERVICE" sono relativi ai fascicoli creati dall'utente _system_ che ha id _1_.

Un'altra voce di Gesfin che ci interessa è **Costi verifica ammissibilità L662/96** (che nelle regole prende il nome di ``): questa voce viene inserita "a mano" dall'utente in base al contratto stipulato con l'azienda e viene utilizzato per calcolare gli altri costi.

## Inserimento delle regole
Le regole vanno inserite nelle tabelle sopra indicate creando una migration. 
**Consiglio:** Per evitare sforzo inutile nello scrivere le regole "da zero" cercare migration precedenti contenenti regole simili.

### Linee guida
Le regole vanno sempre scritte in modo **esplicito** (anche introducendo un'eventuale ridondanza) allo scopo di:

 - renderle maggiormente intellegibili e confrontabili con il foglio excel
 - facilitarne la "manutenzione" nel caso di aggiornamento di una singola regola

Questo punto sarà chiarito dall'esempio finale.

### Parole chiave e "zuccheri sintattici" da utilizzare nelle regole
Chi utilizza le regole inserite nel db?