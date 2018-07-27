Con cadenza annuale Lorenzo Castellini richiede, spesso sollecitati da noi, l'importazione di nuovi MarketSegments.

**Cosa sono i market segments**
Nel database di Gesfin2 vi è una collection denominata MarketSegments. Riporta una serie di record, ognuno dei quali associato ad un codice ateco. Vi riporto un **estratto** della struttura di un record

 - `id`: "non ha importanza", non viene referenziato da alcuna parte. È solo un id generato.
 - `Settore`: ultime due cifre del codice Ateco, in formato stringa
 - `ListaValoriGrafici`: una lista di 5 coppie (infatti i market segments contengono dati relativi a 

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

