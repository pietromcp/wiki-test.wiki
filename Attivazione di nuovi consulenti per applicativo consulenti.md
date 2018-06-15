**Condizioni necessarie per poter attivare un nuovo consulente (= quali dati ci devono comunicare)**
 - id consulente (o account, dal quale reperire id)
 - l'account gmail del consulente deve essere già stato configurato (da NSA)
 - sapere se è un consulente NSA o NSAMF

**Passo 1 - generare il template per il consulente per il sync framework, affinchè tale consulente possa sincronizzare dal suo applicativo**
 - Aprire la solution LittleJohn.sln
 - Aprire il progetto CodicePlastico.LittleJohn.DbInit
 - Aggiornare il file "consulenti.txt" con gli id/account (separati da punti e virgola) dei consulenti da attivare. Se più di uno, porli uno sotto l'altro.
 - Eseguire il progetto CodicePlastico.LittleJohn.DbInit (dopo essersi accertati che la stringa di connessione punti al db di produzione)

**Passo 2 - Generare il token per il GoogleCalendar**
[[Gesfin/TokenGoogleCalendar]]

**Passo 3 - Configurare il nuovo consulente su Gesdoc (per generazione offerta fuori sede)**
 - aggiungere nuovo documento (con id, nominativo (cognome nome), società (NSA oppure NSAMF, che ci comunicherà marco), email) alla collection Consulenti nel db di gesdoc