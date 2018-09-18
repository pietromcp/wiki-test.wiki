 - Gesfin1: da UI, pagina di dettaglio fascicolo, pannello Caratteristiche Operazione, sbiancare la data `Doc completi`

 - Gesdoc: robomongo, accedere al db `gesfin`, collezione `fascicoliAttivi`, selezionare fascicolo attivo, entrare in modifica e: 
    1. impostare `Stato` "Attivo" e impostare a _null_ la `Data chiusura`
    2. Verificare che tale fascicolo sia nuovamente restituito dalla pagina di ricerca "Fascicoli in corso"