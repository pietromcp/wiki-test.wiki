*Dettaglio processo di sincronizzazione da GesFin a "portale BPM"*

 - il sistema attiva la pratica da GesFin al portale BPM quando sia lo sviluppatore sia la data di invio report sono specificate. Qualora, dopo una prima attivazione, venisse modificato uno di questi due parametri (sviluppatore e/o data invio report) la pratica verrebbe inoltrata nuovamente al portale BPM, sovrascrivendo quella precedente. (ATTENZIONE: in questo caso eventuali modifiche verrebbero sovrascritte e, quindi, perse)
 - il sistema sincronizza i valori di "data presentazione garanzia" e "data concessione garanzia" una volta impostati in GesFin. A fronte di modifiche di questo valore in GesFin tali modifiche vengono riportate anche sul portale BPM
 - il sistema sincronizza lo stato della pratica (sospesa/attiva) una volta impostato in GesFin. A fronte di modifiche di questo valore in GesFin tali modifiche vengono riportate anche sul portale BPM

Il processo di sincronizzazione e' schedulato affinche allinei il portale BPM a fronte delle modifiche avvenute in GesFin, una volta ogni 2 ore (parametro configurabile)

*Dettaglio processo di sincronizzazione da "portale BPM" a GesFin*

 - il sistema aggiorna il valore del parametro "avanzamento banca" di GesFin a **istruttoria**, quando lo step corrispondente viene completato
 - il sistema aggiorna il valore del parametro "avanzamento banca" di GesFin a **crediti**, quando lo step corrispondente viene completato
 - il sistema aggiorna il valore del parametro "avanzamento banca" di GesFin a **deliberata**, quando lo step corrispondente viene completato. Viene inoltre sincronizzata la "data delibera", impostando in GesFin il valore della data di completamento di tale step.
 - il sitema aggiorna il valore del parametro "stato avanzamento" di GesFin a **7.erogazione**, quando lo step corrispondente viene completato. Viene inoltre sincronizzata la "data erogazione", impostando in GesFin il valore della data di completamento di tale step.
 - il sitema aggiorna il valore del parametro "stato avanzamento" di GesFin a **rinuncia**, quando la pratica viene interrotta dal cliente
 - il sitema aggiorna il valore del parametro "stato avanzamento" di GesFin a **respinta da banca**, quando la pratica viene interrotta dalla banca

Il processo di sincronizzazione e' schedulato affinche allinei GesFin a fronte delle modifiche avvenute sul portale BPM, una volta ogni 1 giorno (parametro configurabile)
