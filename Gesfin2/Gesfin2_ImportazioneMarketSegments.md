Con cadenza annuale Lorenzo Castellini richiede, spesso sollecitati da noi, l'importazione di nuovi MarketSegments.

**Cosa sono i market segments**
Nel database di Gesfin2 vi è una collection denominata MarketSegments. Riporta una serie di record, ognuno dei quali associato ad un codice ateco. Vi riporto un **estratto** della struttura di un record

 - `id`: "non ha importanza", non viene referenziato da alcuna parte. È solo un id generato.
 - `Settore`: ultime due cifre del codice Ateco, in formato stringa
 - `ListaValoriGrafici`: una lista di 5 coppie (infatti i market segments contengono dati relativi a cinque anni consecutivi) anno/elenco di valori grafici.I valori grafici sono 16, ognuno riporta un numero e un valore decimale. Il valore di un grafico è il valore di un indice di bilancio (tranne per un caso in cui il valore rappresenta un numero di società)
 - `MsStrengthsAndWeaknesses`: riporta, per 9 indici, il valore di "forza e debolezza", che assume i valori 0/1/2/3 (Insoddisfacente/Basso/Medio/Alto)

Quindi, in breve, ogni record rappresenta un valore aggregato di tutte le aziende con codice ateco XX (come se rappresentassero un'unica azienda, quindi avessero un bilancio, degli indici di bilancio, e, a partire dagli indici di bilancio, la "bontà" che 9 di essi hanno rispetto al mercato).

```
"_id" : "5b5095681857af182c25070c",
    "Settore" : "01",
    "ListaValoriGrafici" : [ 
        [ 
            2016, 
            [ 
                {
                    "NumeroGrafico" : 1,
                    "Descrizione" : "",
                    "Valore" : 697.0
                }, 
               ...
               ...
            ]
        ], 
        [ 
            2015, 
            [ 
                {
                    "NumeroGrafico" : 1,
                    "Descrizione" : "",
                    "Valore" : 731.0
                }, 
                ...
                ...
            ]
        ],
        ...
        ...
    ],
    "MsStrengthsAndWeaknesses" : {
        "OneriFinanziariSuFatturato" : 3,
        "PfnSuFatturato" : 1,
        "PfnSuMol" : 3,
        "VariazioneOneriFinanziariSuFatturatoRispettoAnnoPrecedente" : 2,
        "PatrimonioNettoDebitiSuImmobilizzazioni" : 2,
        "AttivoCircolanteSuPassivoCirclante" : 1,
        "AttivoCircolanteMenoDispLiquideSuFatturato" : 1,
        "RimanenzeSuFatturato" : 1,
        "CreditiVersoClientiSuFatturato" : 1
    }
}
```

**I dati dei market segments da dove arrivano?**
Ogni record della collezione `MarketSegments` proviene dall'importazione di un file .xls contenente, a meno di righe di intestazione, una riga per ogni anno del quinquennio e nelle colonne le voci di bilancio più qualche colonna aggiuntiva (ex. anno di bilancio, numero di società).
Nel nostro programma di importazione andiamo a convertire ogni file .xls in un record (vedi sopra) e mettiamo questi record in una tabella vuota (locale nostra). Poi andremo a rimpiazzare la collection `MarketSegments` in test/produzione con questa nuova collection contenente i dati aggiornati.

**Dove vengono utilizzati in Gesfin2 questi record di questa collection?**
 - In fase di generazione del report .docx. All'interno del report ci sono 16 grafici nel paragrafo `5.1 Alcuni grafici`. Nella classe `DocumentDataContext.cs` nella region `Chart`: viene reperito il record di MarketSegment relativo al codice ateco dell'azienda del fascicolo; si accede alla proprietà (spiegata sopra) `ListaValoriGrafici` e si vanno a comporre i 16 grafici (ogni grafico avrà 5  valori, uno per ogni anno, a parità di numero grafico). **NB: a fronte dell'aggiornamento dei market segments in test/prod, questi grafici saranno subito aggiornati, perchè il valore aggiornato verrà preso non appena verrà scaricato il report. **
 - In fase di attivazione di un nuovo fascicolo Gesfin2. Nel metodo `ComputeStrengthsAndWeaknesses` nella classe `IntegrationService.cs` si va a prendere il recordi marketSegment relativo al codice ateco dell'azienda del fascicolo. Si accede alla proprietà `MsStrengthsAndWeaknesses` (spiegata sopra) e si passa questa proprietà, insieme ai valori degli indici dell'azienda specifica, all'engine `IntegrationComputeStrengthsAndWeaknesses`, il quale a fronte di questi due dati, va "a fare un confronto" tra la bontà dell'azienda e "l'aggregato" che rappresenta "una media" di tutte le aziende appartenenti allo stesso settore (stesso codice ateco). L'output viene persistito nella collection `CompanyStrengthsAndWeaknesses` e mostrato nella UI nella pagina `Criticità report`. **NB: a fronte dell'aggiornamento dei market segments in test/prod, questi dati ovviamente non vengono aggiornati perchè sono reperiti e utilizzati solo in fase di attivazione fascicolo. Quindi vedranno i valori aggiornati solo a fronte di ri-attivazioni o attivazioni nuove**

Di solito a Lorenzo, dopo i rilasci, ricordo le due condizioni che ho espresso negli "NB", in modo che sanno come condurre in test :)

**Alcune note sui files .xls**
 - Allego un esempio di file .xls corretto per l'importazione. In particolare esso deve avere suffisso .xls (e non .xlsx), deve avere 8 righe (3 di intestazione e 5 relative al quinquennio di dati), deve avere 229 colonne (suggerimento: i files excel di solito hanno la numerazione delle colonne con le lettere, scomoda da capire. Io di solito passo alla visualizzazione della numerazione con i numeri, che ottengo tramite la spunta dell'opzione `File -> Options -> Formulas -> R1C1 reference style`) e le colonne devono contenere i dati che si possono visualizzare nel file che allego.[01.xls](/projects/nsa/notebook/raw/Attachments/01.xls). I dati di nostro interesse devono essere presenti nel primo worksheet dell'excel (non ci interessa il nome del worksheet, noi andiamo per posizione al primo foglio). I nomi dei files devono avere il formato `codiceAteco.xls`. Loro di solito ci inviano dei files con nome `cpCodiceAteco.xls`. **Ricordarsi di rinominarli (anche con script da bash) rimuovendo il `cp` davanti.**

**Come effettuare nella pratica questa importazione marketSegments?**
 - Aprire la solution Gesfin2, impostare come progetto di startup `CodicePlastico.Gesfin2.MktSegmentImport`
 - Valorizzare nell'app.config la `folderPath`, cartella in cui avrete gli N files .xls che Lorenzo vi avrà mandato
 - Valorizzare nell'app.config la connection string `default`, che dovrà puntare ad una vostra istanza **locale** di mongo
 - Eseguire il progetto `CodicePlastico.Gesfin2.MktSegmentImport`
 - Se va tutto bene dovrete trovare sul vostro mongo locale un db `Gesfin2`, con una collection `MarketSegments`. Ogni importazione va a sovrascrivere i dati in quella collection, quindi non ci sono problemi fa farla girare più volte. Dovrete trovare N record tanti quanti sono i files che vi hanno dato.
 - Per il rilascio in test/prod io di solito procedo così:
  - sui server di test/prod tengo lo storico delle precedenti importazioni (tanto sono collection piccole). Quindi sui server troverete tante collection `MarketSegments_YYYY`. Quindi come prima cosa rinomino la mia collection local aggiornata in `MarketSegments_YYYY` (eventualmente aggiungete un suffisso o la data, se vi chiedono più di una importazione all'anno). Poi, con tool tipo MongoBooster (o si potrebbe fare anche con mongodump/mongorestore) copiare tale collection anche sul server di test/prod. In questo modo abbiamo la "history" aggiornata.
  - a questo punto (meglio in pausa pranzo, ma in realtà durando pochi secondi, questa operazione la faccio anche in orario lavorativo) droppare l'attuale collection `MarketSegments` sul server di test/prod (tanto il backup ce l'abbiamo, nella history) e poi **clonare** la collection `MarketSegments_YYYY` appena creata in `MarketSegments`: in questo modo non la togliamo dalla history e abbiamo aggiornato i dati. 
  - in test possiamo fare entrambi i test (sia generare il report e dovremo vedere nei grafici il quinquennio aggiornato, sia attivare un nuovo fascicolo e andare a vedere che i valori del settore di mercato nella sezione criticità report coinciono con i valori riportati nel record mongo associato al codice ateco dell'azienda)
  - in prod ovviamente possiamo fare solo il test del report
- Tipicamente al termine dell'importazione versiono i files .xls dell'importazione appena conclusa nel repo di Gesfin2, nella cartella `source\CodicePlastico.Gesfin2.MktSegmentImport\MktSegmentFiles` (svuoto i files presenti e metto quelli aggiornati). Ovviamente non è necessario un deploy, perchè è solo a fini nostri che versioniamo questi files.
