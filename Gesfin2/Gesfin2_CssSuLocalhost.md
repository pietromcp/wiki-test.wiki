**15/01/2015**

Quando viene fatta una installazione di un PC consulente da zero, potrebbe succedere che Gesfin2 non visualizza correttamente i file CSS.

Il problema risiede in una impostazione di Windows: di default, IIS non e' impostato per servire contenuti statici. 

Per risolvere il problema, andare su Pannello di controllo -> Programmi e funzionalita' -> Attivazione o disattivazione delle funzionalità windows. Qui, sotto Internet Information Services > Servizi Web > Funzionalità HTTP Comuni, spuntare tutte le voci (inclusa la voce "contenuto statico").
