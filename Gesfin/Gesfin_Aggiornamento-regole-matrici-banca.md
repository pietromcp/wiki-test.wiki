# Regole matrici banca
## Introduzione
Quando NSA chiede di aggiornare le regole di calcolo dei costi esposti sul fascicolo invia un documento excel contenente 8 fogli, ciascuno relativo a un tipo di costo diverso. Ogni foglio mette in relazione uno dei tipi di costo con le varie banche (da qui il termine "matrice"), dal momento che NSA può avere accordi diversi con le varie banche. Poiché un fascicolo è associato una banca, i costi esposti saranno calcolati mediante le regole relative a tale banca. Vi sono alcune banche che non hanno regole "specifiche" ma rientrano nelle regole del tipo "per tutte le altre banche".

**N.B.** Le regole hanno una data di "attivazione" e una data di "disattivazione". Le regole utilizzate per calcolare i costi di un fascicolo sono quelle che risultano "attive" nella **data arrivo busta** del fascicolo. La data di arrivo busta si trova eseguendo la query
```sql
SELECT EnvelopeDate FROM Documents WHERE CompanyFileId = '3c99c860-9328-4866-9d25-3004455dec6d'
```

## FILE EXCEL IN VIGORE - TENERE AGGIORNATA QUESTA SEZIONE
 * File per regole introdotte ad aprile con data di attivazione 2019-03-15 (introduzione di molti zuccheri sintattici nuovi e cambiamento di _tutte_ le regole precedenti in seguito a introduzione nuova ammissibilità e nuove tipologie operazione/modalità presentazione) [Matrice_costi_-_2019.04.30_aggiornato_codice_plastico.xlsx](uploads/3d37c6227d3c4bc25b8afa681b446b5c/Matrice_costi_-_2019.04.30_aggiornato_codice_plastico.xlsx)

 * File per regole introdotte a giugno 2019 con data di attivazione 2019-05-28 [20190529_MatriceCosti.xlsx](uploads/0d2209fac2ff79ef45ebe2551f59b953/20190529_MatriceCosti.xlsx)

 * File per regole introdotte a luglio 2019 con data di attivazione 2019-07-01 (vedi issue #4377 per le modifiche introdotte rispetto alla versione precedente) [20190701_MatriceCosti.xlsx](uploads/b8d9bcd8138df4957cf8861dae9baa3a/20190701_MatriceCosti.xlsx)

 * File per regole introdotte a ottobre 2019 con data di attivazione 2019-09-24 (vedi issue #4431 per le modifiche introdotte rispetto alla versione precedente)[20190924_MatriceCosti.xlsx](uploads/7e2f60d5fbfbb04293a799ffed22a3af/20190924_MatriceCosti.xlsx)

 * File per regole introdotte a novembre 2019 con data di attivazione 2019-10-23 (vedi issue #4480 per le modifiche introdotte rispetto alla versione precedente) [20191023_MatriceCosti.xlsx](uploads/a49a157463bf12348056e5af271bac59/20191023_MatriceCosti.xlsx)

 * File per regole introdotte a febbraio 2020 con data di attivazione 2020-02-07 (vedi issue #4593 per le modifiche introdotte rispetto alla versione precedente) [20202006_MatriceCosti.xlsx](uploads/78f91d73aadd004d7041763c9b0cec10/20202006_MatriceCosti.xlsx)

 * File per regole introdotte a febbraio 2020 con data di attivazione 2020-02-12 (vedi issue #4608 per le modifiche introdotte rispetto alla versione precedente) [20202012_MatriceCosti.xlsx](uploads/8fb30bcffd8f53ecb360bbaa20b0bf94/20202012_MatriceCosti.xlsx)

 * File per regole introdotte a marzo 2020 con data di attivazione 2020-03-02 (vedi issue #4629 per le modificihe introdotte rispetto alla versione precedente) [20203002_MatriceCosti__1_.xlsx](uploads/44a9f455626d86783d2dbfb7af171a0c/20203002_MatriceCosti__1_.xlsx)

 * File per regole introdotte a marzo 2020 con data di attivazione 2020-03-16 (vedi issue #4642 per le modificihe introdotte rispetto alla versione precedente) [20203017_MatriceCosti.xlsx](uploads/d58923f157ca09f06c4e56fa9ce5fc0b/20203017_MatriceCosti.xlsx)

 * File per aggiornamento regole costi garanzia (issue #4645) (N.B. in fase di hotfix dal seguente file sono state aggiornate le sole regole relative ai COSTI GARANZIA. Le altre modifiche sono state successivamente introdotte con la issue #4642; questo file contiene anche le modifiche relative a tale issue) [20203018_MatriceCosti.xlsx](uploads/0bc4acacfd3f72a0c1e22b274833df6f/20203018_MatriceCosti.xlsx)
 
 * File per regole introdotte a Marzo 2020 dopo l'introduzione del prodotto _Finanziamento 5daYes_ (issue #4650) con data di attivazione 2020-03-23. [20203023_MatriceCosti.xlsx](uploads/b14354a0072ccda8fd208cb09bf6749b/20203023_MatriceCosti.xlsx)

 * File per regole introdotte a Maggio 2020 esclusivamente per Pop Sondrio (issue #4678) con data di attivazione 2020-05-06. Il file contiene anche le regole aggiornate per Banco Desio che saranno importate nell'ambito della issue #4656 [20200506_MatriceCosti.xlsx](uploads/9b6ec16e995914659da4400cdab0070d/20200506_MatriceCosti.xlsx)

 * File per regole introdotte a Giugno 2020 - [20200603_MatriceCosti.xlsx](uploads/5c87f5b50160a0460b555e589e61a87b/20200603_MatriceCosti.xlsx) - include modifiche relative alle issue
    * #4656 (nuove regole per finalità attive dal 21/05/2020)
    * #4765 (regole attive dal 03/06/2020)
    * #4782 (regole attive dal 01/06/2020)

 * File per regole introdotte a Giugno 2020 - [20200619_MatriceCosti.xlsx](uploads/17dead15fe173053758a62df8f6f3fc3/20200619_MatriceCosti.xlsx) con la issue #4817 (nuove regole per dimensione MidCap, attive dal 22/06/2020)

 * File per regole introdotte a Luglio 2020 - [20200722_MatriceCosti.xlsx](uploads/18f3458d8f03975be74058b54bccfdcf/20200722_MatriceCosti.xlsx) con la issue #4866 (nuove regole per SACE e GaranziaISMEA per BVS, BPC, POP SONDRIO e BPFELICE, attive dal 07/07/2020)

 * File per regole introdotte a agosto 2020 - [20200824_MatriceCosti.xlsx](uploads/d23b602c1da8dbb02e0011a2b88b1415/20200824_MatriceCosti.xlsx) con la issue #4885 (nuove regole Finanziamento5DAYES per BVS, attive dal 24/08/2020)

 * File per regole introdotte a agosto 2020 - [20200826_MatriceCosti.xlsx](uploads/c60027392d136e041f8d277c0c729ea1/20200826_MatriceCosti.xlsx) con la issue #4887 (nuove regole per banca FININT, attive dal 27/08/2020)

 * File per regole introdotte a dicembre 2020 [20201223_MatriceCosti.xlsx](uploads/0cb8cbe49ec14b73073fd9c23cb2db5d/20201223_MatriceCosti.xlsx)
 con la issue #5002 (nuove regole per BVS attive dal 01/01/2021)

* File per regole introdotte a gennaio 2021 [20210112_MatriceCosti.xlsx](uploads/4c735d626daa0bbb2a572550aa6cade3/20210112_MatriceCosti.xlsx)
 con la issue #5011 (nuove regole per Banca Popolare di Sondrio attive dal 19/01/2021)

* File per regole introdotte a gennaio 2021 [20210115_MatriceCosti.xlsx](uploads/5e1fe8647dacdca14876402d4fa799dd/20210115_MatriceCosti.xlsx)
 con la issue #5020 (nuove regole per BVS attive dal 15/01/2021)

* File per regole introdotte a febbraio 2021 [20210204_MatriceCosti.xlsx](uploads/6d6a68808600b03835904232a7d839a7/20210204_MatriceCosti.xlsx)
 con la issue #5072 (nuove regole per OCTOBER) 

* File per regole introdotte a aprile 2021 [20210415_MatriceCosti.xlsx](uploads/0e934a1b070d93faf91ea8aedd676c37/20210415_MatriceCosti.xlsx)
 con la issue #5275 (nuove regole per POP SONDRIO) 

* File per regole introdotte a maggio 2021 [20210426_MatriceCosti.xlsx](uploads/5d0ff9e457b4609f195d2e6b6775cfe1/20210426_MatriceCosti.xlsx)
 con la issue #5307 (nuove regole per BVS attive dal 17/05/2021)

* File per regole introdotte a giugno 2021 [20210607_MatriceCosti.xlsx](uploads/bdda4a738925ed6ddbdd0a5a90a1894e/20210607_MatriceCosti.xlsx) con la issue #5353 (nuove regole per BVS attive dal 08/06/2021)

* File per regole introdotte a ottobre 2021 [20211028_MatriceCosti.xlsx](uploads/69e57ab436c2e089c440f1cbb433f100/20211028_MatriceCosti.xlsx) con la issue #5603 (nuove regole per BVS attive dal 28/10/2021)

* File per regole introdotte a dicembre 2021 
[20211202_MatriceCosti.xlsx](https://github.com/CodicePlastico/backlog-nsa/files/8110594/20211202_MatriceCosti.xlsx)
 con la issue #5681 (nuove regole per BVS attive dal 02/12/2021)

* File per regole introdotte a dicembre 2021 [20211210_MatriceCosti.xlsx](uploads/4ad9341a72a1108f2b96ac46cc915f17/20211210_MatriceCosti.xlsx) con la issue #5684 (nuove regole per BVS attive dal 10/12/2021)

* File per regole introdotte a gennaio 2022 
[20220114_MatriceCosti.xlsx](https://github.com/CodicePlastico/backlog-nsa/files/8110585/20220114_MatriceCosti.xlsx)
 con la issue #5725 (nuove regole per OPYN attive dal 17/01/2022)

* File per regole introdotte a gennaio 2022 
[20220120_MatriceCosti.xlsx](https://github.com/CodicePlastico/backlog-nsa/files/8110574/20220120_MatriceCosti.xlsx)
 con la issue #5727 (nuove regole per BVS attive dal 20/01/2022)

* File per regole introdotte a febbraio 2022 
[20220201_MatriceCosti.xlsx](https://github.com/CodicePlastico/backlog-nsa/files/8110530/20220201_MatriceCosti.xlsx)
 #5741 (nuove regole per CEFIN attive dal 14/07/2021 e OPYN attive dal 17/11/2021)

* File per regole introdotte a febbraio 2022 
[20220210_MatriceCosti.xlsx](https://github.com/CodicePlastico/backlog-nsa/files/8110508/20220210_MatriceCosti.xlsx)
 con la issue #5744 (nuove regole per BVS attive dal 01/02/202 e disattivazione regole CREVAL dal 07/02/2022)

* File per regole introdotte a marzo 2022 [20220303_MatriceCosti.xlsx](https://github.com/CodicePlastico/backlog-nsa/files/8246171/20220303_MatriceCosti.xlsx)
 con la issue #5791 ( CEFIN nei fogli INCARICO A BANCA CONSULENTE, INCARICO A BANCA SERVICE, COSTI FISSI NSA)

* File per regole introdotte a marzo 2022 [20220321_MatriceCosti.xlsx](https://github.com/CodicePlastico/backlog-nsa/files/8361587/20220321_MatriceCosti.xlsx) con la issue #5814 (rimozione del costo garanzia dalle regole dal 01/04/2022)

* File per le regole introdotte ad aprile 2022 [20220404_MatriceCosti.xlsx](https://github.com/CodicePlastico/backlog-nsa/files/8483908/20220404_MatriceCosti.xlsx) con le issue #5844 (Gesfin - aggiornamento matrice costi banca del 05/04/2022) e #5843 (Caiman + Vega + Gesdoc - configurazione nuova banca AideXa) 

* File per le regole introdotte ad aprile 2022 [20220413_MatriceCosti.xlsx](https://github.com/CodicePlastico/backlog-nsa/files/8609242/20220413_MatriceCosti.xlsx) con la issue #5849 (Gesfin - aggiornamento matrici costi banca - 14/04/2022)

* File per le regole introdotte ad aprile 2022 [20220422_MatriceCosti_bis.xlsx](https://github.com/CodicePlastico/backlog-nsa/files/8562948/20220422_MatriceCosti_bis.xlsx) con le issue #5844 (Gesfin - aggiornamento matrice costi banca del 05/04/2022) e #5843 (Caiman + Vega + Gesdoc - configurazione nuova banca AideXa) (è un ulteriore aggiornamento rispetto alla matrice allegata originariamente)(include anche le matrici aggiornate del file delle regole relativo alla issue #5849)

* File per le regole introdotte ad aprile 2022 con la issue #5849 (https://github.com/CodicePlastico/backlog-nsa/issues/5849); 
[20220413_MatriceCosti (1).xlsx](https://github.com/CodicePlastico/backlog-nsa/files/8966052/20220413_MatriceCosti.1.xlsx). Le modifiche da inserire, rispetto al file precedente, sono state evidenziate in alcuni screenshot nella issue.

* File per le regole introdotte a maggio 2022 [20220509_MatriceCosti (1).xlsx](https://github.com/CodicePlastico/backlog-nsa/files/8714350/20220509_MatriceCosti.1.xlsx) con la issue #5873 (Gesfin - aggiornamento matrici costi consulenti (nuovo prodotto Mutuo Sostieni Impresa) - 09/05/2022)

* **NON RILASCIATE VEDI NOTA** File per le regole introdotte a maggio 2022 [20220517_MatriceCosti.xlsx](https://github.com/CodicePlastico/backlog-nsa/files/8714352/20220517_MatriceCosti.xlsx) con la issue #5887 (Gesfin + Caiman - aggiornamento matrici costi banca e consulente - Ingenii - 17/05/2022) (Nota: le regole di questo file sono state aggiornate e superate da quelle di giugno 2022)

* File per le regole introdotte a giugno 2022 [20220608_MatriceCosti.xlsx](https://github.com/CodicePlastico/backlog-nsa/files/9110419/20220608_MatriceCosti.xlsx) con la issue #5938 (Gesfin + Caiman - aggiornamento matrici costi banca e consulente - Cassa di Risparmio Volterra + LBO FRANCE + CEFIN + BVS + OPYN)

* File per le regole introdotte a giugno 2022 [20220608_MatriceCosti.xlsx](https://github.com/CodicePlastico/backlog-nsa/files/9110419/20220608_MatriceCosti.xlsx) con la issue #5948 per la sola parte di INGENII (Gesfin - aggiornamento matrici costi consulente e banca - finanziamento spese Ingenii - 22/06/2022) Nota : le regole per le banche non ingenii sono già state rilasciate (vedi punto precedente)

* **PROD** File per le regole introdotte a giugno 2022 [20220622_MatriceCosti_update.xlsx](https://github.com/CodicePlastico/backlog-nsa/files/9251709/20220622_MatriceCosti_update.xlsx) con la issue #5938 (Gesfin + Caiman - aggiornamento matrici costi banca e consulente - Cassa di Risparmio Volterra + LBO FRANCE + CEFIN + BVS + OPYN), 
NOTA: questa versione del file contiene la versione ultima delle matrici, perchè nel file precedente erano stato riportate erroneamente delle regole di CRVOLTERRA

* **TEST** File per le regole introdotte a agosto 2022 [20220808_MatriceCosti.1.xlsx](https://github.com/CodicePlastico/backlog-nsa/files/9314748/20220808_MatriceCosti.1.xlsx) con la issue #6018 Gesfin + Caiman - aggiornamento matrici costi banca e consulente - Mutuo Sostieni Impresa - 08/08/2022 

## Tipi di costo
Per ciascun fascicolo, nella pagina di dettaglio fascicolo > sezione "FATTURAZIONE" si trovano i costi. Nella tabella di seguito sono in relazione:

 - La voce presente nella pagina di dettaglio fascicolo
 - Il nome del foglio excel relativo
 - La tabella nella quale vengono salvati i costi calcolati

|Tipo Costo| Voce Gesfin             | Foglio excel                   | Tabella                                       |
|----------|-------------------------|--------------------------------|-----------------------------------------------|
| Banca    | **Incarico a banca**       | INCARICO A BANCA CONSULENTE    | BankCommissionCostCalculationRules            |
| Banca    | **Incarico a banca**       | INCARICO A BANCA SERVICE\*     | BankCommissionCostUserSystemCalculationRules  |
| Banca    | **Mediazione a banca**     | MEDIAZIONE A BANCA 662 CONS    | MediationAtBankCostCalculationRules           |
| Banca    | **Mediazione a banca**     | MEDIAZIONE A BANCA 662 NO CONS | MediationAtBankCostCalculationRules           |
| Banca    | **Mediazione a banca**     | MEDIAZIONE A BANCA SERVICE\*   | MediationAtBankUserSystemCostCalculationRules |
| Cliente  | **Costi garanzia**         | COSTO GARANZIA                 | WarrantyCostCalculationRules**                |
| Cliente  | **Costi istruttoria banca**| COSTI ISTRUTTORIA BANCA        | BankPreliminaryCostCalculationRules           |
| Cliente  | **Costi fissi a cliente**  | COSTI FISSI NSA                | CustomerCommissionCostCalculationRules        |
 
- le tabelle Caiman sono legate tutte ad un unico foglio chiamato 'Applicativo Consulenti'. Ogni tabella è legata ad una colonna del foglio.

|Tipo Costo| Voce Caiman             | Colonna excel                  | Tabella                                               |
|----------|-------------------------|--------------------------------|-------------------------------------------------------|
|          | CostiPresentazioneDomanda662                    | COSTO PRESENTAZIONE DOMANDA 662| Caiman.Eligibility662VerificationCostCalculationRules |
|          | CostiGaranzia                    | COSTI GARANZIA                 | Caiman.WarrantyCostCalculationRules                   |
|          | CostiIstruttoriaBanca                    | COSTI ISTRUTTORIA BANCA        | Caiman.BankPreliminaryCostCalculationRules            |
|          | CostiFissiNsa                    | COSTI FISSI NSA                | Caiman.CustomerCommissionCostCalculationRules|
|          | CostiGestionePratica(ex CostiProcessoGaranzia)                    | COSTI PROCESSO DI GARANZIA     | Caiman.CostiProcessoGaranziaRules                     |

\* I fogli excel che finiscono con "SERVICE" sono relativi ai fascicoli creati dall'utente _system_ che ha id _1_ e le regole ad essi relativi si trovano in tabelle specifiche.

** La tabella WarrantyCostCalculationRules esiste ancora ma il foglio corrispondente 'Costo Garanzia' è stato rimosso dal file di excel. Tutte le regole della tabella WarrantyCostCalculationRules sono state disattivate in data 01/04/2022

Un'altra voce di Gesfin che ci interessa (soprattutto per testare le regole) è **Costi verifica ammissibilità L662/96** (che nelle regole prende il nome di `Eligibility662VerificationCost`): questa voce viene inserita "a mano" dall'utente in base al contratto stipulato con l'azienda e viene utilizzato per calcolare gli altri costi. Rappresenta il costo che NSA chiede al cliente per "verificare" se esso risulta ammissibile per poter chiedere un finanziamento (o altro prodotto) che afferisce al fondo di garanzia 662.

## Inserimento delle regole
Le regole vanno inserite nelle tabelle sopra indicate creando una migration. 
**Consiglio:** Per evitare sforzo inutile nello scrivere le regole "da zero" cercare migration precedenti contenenti regole simili.

### Linee guida
Le regole vanno sempre scritte in modo **esplicito**\* (anche introducendo un'eventuale ridondanza) allo scopo di:

 - renderle maggiormente intellegibili e confrontabili con il foglio excel
 - facilitarne la "manutenzione" nel caso di aggiornamento di una singola regola

\* Questo punto sarà chiarito dall'esempio.

Per i costi banca, l'**id** delle regole va sempre inserito "manualmente" recuperando l'ultimo id inserito nelle tabelle di _produzione_.

### ESEMPIO

#### Estratto del foglio excel COSTI ISTRUTTORIA BANCA
| BANCA GRUPPO       | LEGGE DI RIFERIMENTO                | MODALITA' PRESENTAZIONE                                                                            | Dimensione              | PREAMMORTAMENTO | COSTI ISTRUTTORIA BANCA                     | BANKID | OPERAZIONI DIVERSE DA 662                                      |
|--------------------|-------------------------------------|----------------------------------------------------------------------------------------------------|-------------------------|-----------------|---------------------------------------------|--------|----------------------------------------------------------------|
| BANCA DEL PIEMONTE | 662 med.cred., 662 + nuova sabatini | Semplificata, Ordinaria, Start Up, Start Up Innovativa, Sabatini (nuovi criteri), importo  ridotto | MICRO, PICCOLA,   MEDIA | ---             | € 75,00                                     |        | selezione Modalità presentazione errata                        |
| BANCA DEL PIEMONTE | 662 med.cred., 662 + nuova sabatini | Semplificata, Ordinaria, Start Up, Start Up Innovativa, Sabatini (nuovi criteri), importo  ridotto | GRANDE                  | ---             | dimensione non compatibile con prodotto 662 |        | selezione Modalità presentazione errata                        |
| BANCA DEL PIEMONTE | 662 med.cred., 662 + nuova sabatini | Microcredito                                                                                       |                         |                 | Valore non determinabile                    |        | selezione Modalità presentazione errata                        |
| BANCA DEL PIEMONTE | 662 med.cred., 662 + nuova sabatini | Non gestita Da NSA                                                                                 |                         | ---             | selezione Modalità presentazione errata     |        | Non è previsto un compenso per questa combinazione di prodotto |

#### Istruzione C# per inserire le regole di cui sopra in stile "vecchie migration"
```csharp
Database.ExecuteNonQuery(@"INSERT INTO BankPreliminaryCostCalculationRules (Id, BankDescription, BankId, TypeOperation, TypeValue, Value, ActivationDate, DeactivationDate, DescriptionValue)
             VALUES (133,'BANCA DEL PIEMONTE','206', 'LawIdIn(1418, 1461, 1488) && ModPresentazioneMccIdIn(1, 2, 3, 4, 5, 9) && CompanySizeIn(1, 2, 3)', 'Fixed','75', '2018-07-12', '2999-01-01', ''),
                    (134,'BANCA DEL PIEMONTE','206', 'LawIdIn(1418, 1461, 1488) && ModPresentazioneMccIdIn(1, 2, 3, 4, 5, 9) && CompanySizeIs(4)', 'Descriptive', 'Dimensione non compatibile con prodotto 662', '2018-07-12', '2999-01-01', ''),
                    (135,'BANCA DEL PIEMONTE','206', 'LawIdIn(1418, 1461, 1488) && ModPresentazioneMccId == 7', 'Descriptive', 'Valore non determinabile', '2018-07-12', '2999-01-01', ''),
                    (136,'BANCA DEL PIEMONTE','206', 'LawIdIn(1418, 1461, 1488) && ModPresentazioneMccId == 8', 'Descriptive', 'Selezione modalità presentazione errata', '2018-07-12', '2999-01-01', ''),
                    (137,'BANCA DEL PIEMONTE','206', 'LawIdNotIn(1418, 1461, 1488) && ModPresentazioneMccIdIn(1, 2, 3, 4, 5, 9) && CompanySizeIn(1, 2, 3)', 'Descriptive', 'Selezione modalità presentazione errata', '2018-07-12', '2999-01-01', ''),
                    (138,'BANCA DEL PIEMONTE','206', 'LawIdNotIn(1418, 1461, 1488) && ModPresentazioneMccIdIn(1, 2, 3, 4, 5, 9) && CompanySizeIs(4)', 'Descriptive', 'Selezione modalità presentazione errata', '2018-07-12', '2999-01-01', ''),
                    (139,'BANCA DEL PIEMONTE','206', 'LawIdNotIn(1418, 1461, 1488) && ModPresentazioneMccId == 7', 'Descriptive', 'Selezione modalità presentazione errata', '2018-07-12', '2999-01-01', ''),
                    (140,'BANCA DEL PIEMONTE','206', 'LawIdNotIn(1418, 1461, 1488) && ModPresentazioneMccId == 8', 'Descriptive', 'Non è previsto un compenso per questa combinazione di prodotto', '2018-07-12', '2999-01-01', '')");
```
**N.B.** Da 4 righe del foglio excel sono state estratte, in questo _specifico_ caso, 8 regole, perché l'ultima colonna rappresenta il `Value` da utilizzare sotto le stesse condizioni ma con legge di riferimento diversa da 662. __Sebbene più regole abbiano lo stesso `Value` (potrebbero essere potenzialmente "accorpate" in un'unica regola) lasciamo che ad ogni riga del foglio excel corrisponda una regola, per questioni di leggibilità e manutenibilità__.

**N.B.2**: Per le tabelle Caiman le righe del foglio csv si riferiscono alle tabelle nel foglio 'Applicativo Consulenti'. Nel momento in cui si scrive, le tabelle sono 5 e legate ai prodotti (per esempio: 'Finanziamento' e 'Linee a Breve'). Per ogni tabella in cui compare una banca ci può essere una riga del csv di excel con specificato il prodotto corrispondente alla tabella. Per avere un esempio si possono guardare le regole aggiunte in data 01/04/2022

ll `TypeValue` può essere _Fixed_, _Descriptive_ o _Calculate_.

Il campo `DescriptionValue` è la descrizione mostrata all'utente nel caso di regole il cui `Value` è _Calculate_.
Ogni regola ha una `ActivationDate` e una `DeactivationDate`: la data di attivazione va concordata con NSA, mentre quella di disattivazione è di default impostata al `'2999-01-01'`.
**ATTENZIONE** Ricordarsi di "disattivare" vecchie regole eventualmente "aggiornate" (le nuove regole vanno sempre in `INSERT` e mai in `UPDATE`).

### Parole chiave e "zuccheri sintattici" da utilizzare nelle regole
Chi utilizza le regole inserite nel db?
Il progetto `CodicePlastico.RobinHood.ApiService` (nella solution `RobinHood.Server`).
Gli "zuccheri sintattici" che si possono utilizzare nelle regole si trovano nella classe `FleeExpressionNormalizer`.

**ATTENZIONE**  Ci sono differenze tra i parametri usati dalle regole per i costi _banca_ e quelli utilizzati dalle regole per i costi _cliente_.
Per evitare problemi confrontare sempre le regole che si inseriscono in una tabella con quelle già presenti nella tabella. 
Esempio per i costi _cliente_ viene utilizzato il parametro `ModPresentazioneMccId`, mentre lo stesso dato viene indicato con il parametro `Mcc` nelle regole dei costi _banca_.

### Nota sui COSTI FISSI NSA
Nel foglio dei costi fissi, NSA specifica sempre, per i costi "calcolati", la formula "completa".
Per esempio:  
`Costi verifica ammissibilità L. 662/96 - (importo contratto x 1,25%) - (importo contratto x 80% x commissione al fondo %)`

In realtà la prima parentesi contiene la formula specificata per i _costi istruttoria banca_ nel corrispettivo foglio excel, mentre la seconda parentesi contiene la formula del _costo garanzia_. I costi fissi vengono infatti calcolati come somma/differenza degli altri costi, cioè la formula sopra riportata sarà tradotta, nella tabella `CustomerCommissionCostCalculationRules`, come:  
`Eligibility662VerificationCost - BankPreliminaryCost - WarrantyCost` (cioè "_Costi esposti sul contratto_ - _costi istruttoria banca_ - _costo garanzia_").  
`BankPreliminaryCost` e `WarrantyCost` sono due variabili che contengono rispettivamente i costi istruttoria banca e i costi garanzia calcolati automaticamente, oppure, se presenti, quelli inseriti dall'utente.

In seguito alla issue https://github.com/CodicePlastico/backlog-nsa/issues/5813, `Costi verifica ammissibilità L662/96` viene rinominato in 
`Costi di gestione pratica` quindi da ora in poi ci si riferisce al campo `Costi verifica ammissibilità L662/96` viene indicata con il nuovo nome `Costi gestione pratica` ma si può continuare ad utilizzare `Eligibility662VerificationCost`.

### Stile nuove migration
Recentemente è stato introdotto nel migrator l'utilizzo di file CSV. I file utilizzati finora per salvare le regole si trovano nelle cartelle del tipo `CsvResources\RulesYYYYMMDD` dove la data non è la data di "sviluppo" ma la data di attivazione delle regole contenute nel file csv. 

**N.B.** I file **CSV** possono essere usati sia per inserire "ex novo" un'intera tabella delle regole, sia per inserirne solo alcune e hanno come "intestazione" il nome delle colonne da inserire.

## Testare le regole
Testare la correttezza _sintattica_ delle regole dopo averle inserite nel proprio db locale con il progetto `CodicePlastico.RobinHood.ApiService.RuleRunner`

## Processing costi banca e costi cliente
Nell'ApiService ci sono due diversi controller per i costi: il `BankCommissionAndMediationController` e il `CustomerCostsController`. In seguito a un refactoring introdotto nel giugno 2019, entrambi ricevono solamente l'id del fascicolo per il quale calcolare i costi e recuperano i dati necessari dal database.

Collection Postman con richieste ad API per ricalcolare costi banca e costi cliente: [Robinhood_ApiService.postman_collection.json](uploads/dcba545f3338098a254d53ed6bd23e7b/Robinhood_ApiService.postman_collection.json)

I risultati dei costi calcolati vengono salvati nelle tabelle `BankCommissionAndMediationHistory` e `CustomerCostsHistory` e sono visibili nella sezione FATTURAZIONE della pagina di dettaglio del fascicolo (campi *Incarico a banca*, *Mediazione a banca*, *Costi di garanzia suggeriti per verifica costi contratto*, *Costi istruttoria banca* e *Costi fissi a cliente*).