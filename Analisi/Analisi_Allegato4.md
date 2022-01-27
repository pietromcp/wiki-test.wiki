Gli operatori raccolta documenti, possono generare documenti (es: Richiesta finanziamento, Offerta fuori sede, Allegato4)

I documenti hanno un template word con dei placeholder che vengono "riempiti" con i dati contestuali recuperati dal sistema.

I documenti vengono generati da un servizio `DocumentBuilder` che ne fornisce la possibilita' di download.
Il `DocumentBuilder` ha la competenza di recuperare le informazioni necessarie per la generazione del documento. Chi invoca il servizio puo' sovrascrivere alcune informazioni.

Nella Issue #4301 ci sono tutte le regole da implementare per la generazione dell'Allegato4

