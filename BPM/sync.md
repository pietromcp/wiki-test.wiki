*Dettaglio processo di sincronizzazione da GesFin a "portale BPM"*

 - il sistema attiva la pratica da GesFin al portale BPM quando sia lo sviluppatore sia la data di invio report sono specificate. Qualora, dopo una prima attivazione, venisse modificato uno di questi due parametri (sviluppatore e/o data invio report) la pratica verrebbe inoltrata nuovamente al portale BPM, sovrascrivendo quella precedente. (ATTENZIONE: in questo caso eventuali modifiche verrebbero sovrascritte e, quindi, perse)
 - il sistema sincronizza i valori di "data presentazione garanzia" e "data concessione garanzia" una volta impostati in GesFin. A fronte di modifiche di questo valore in GesFin tali modifiche vengono riportate anche sul portale BPM
 - il sistema sincronizza lo stato della pratica (sospesa/attiva) una volta impostato in GesFin. A fronte di modifiche di questo valore in GesFin tali modifiche vengono riportate anche sul portale BPM

Il processo di sincronizzazione e' schedulato affinche allinei il portale BPM a fronte delle modifiche avvenute in GesFin, una volta ogni 2 ore (parametro configurabile)

*Dettaglio processo di sincronizzazione da "portale BPM" a GesFin*

 - il sistema