Un appuntamento può essere in uno dei seguenti stati:

- appuntamento da confermare
- appuntamento confermato
- appuntamento spostato
- appuntamento spostato (da confermare)
- appuntamento annullato

**Appuntamento da confermare**
Questo appuntamento viene generato quando il contact center imposta come esito di una telefonata l'esito "Appuntamento da confermare". Questa operazione riserva sul calendario di google/blackberry l'impegno per il consulente in modo da evidenziarne la disponibilità, ma non procede all compilazione del fascicolo e alla richiesta di analisi per la predisposizione per l'appuntamento.

L'operazione consentita su un appuntamento in questo stato è:
- [[Appuntamenti/Conferma appuntamento]]

**Appuntamento confermato**
Questo appuntamento viene generato quando il contact center imposta come esito di una telefonata l'esito "Fissato appuntamento".
Questa operazione riserva sul calendario di google/blackberry l'impegno per il consulente in modo da evidenziarne la disponibilità, genera un nuovo fascicolo e richiede la predisposizione dell'analisi da parte del backoffice. Inoltre viene generata una mail diretta al consulente, per avvisarlo dell'appuntamento stesso, e una mail alla banca qualora sia stata concordata la possibilità di richiedere la visura camerale.

Le operazioni consentite su un appuntamento in questo stato sono:
- [[Appuntamenti/Sposta appuntamento]]
- [[Appuntamenti/Annulla appuntamento]]

**Appuntamento spostato**
Questo appuntamento è un appuntamento non più "attivo" che serve semplicemente a tenere traccia di tutte le operazioni fatte su un appuntamento. Rappresenta l'appuntamento originario da cui è scaturito un nuovo appuntamento.

Non sono consentite operazioni su un appuntamento in questo stato.

**Appuntamento annullato**
Questo appuntamento è un appuntamento non più "attivo" che serve semplicemente a tenere traccia di tutte le operazioni fatte su un appuntamento. 

Non sono consentite operazioni su un appuntamento in questo stato.