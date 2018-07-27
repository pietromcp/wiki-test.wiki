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
Ogni record della collezione `MarketSegments`