 - Aprire la solution LittleJohn.sln
 - Aprire il progetto CodicePlastico.LittleJohn.DbInit
 - Aggiornare il file "consulenti.txt" con gli id/account (separati da punti e virgola) dei consulenti da attivare. Se più di uno, porli uno sotto l'altro.
 - Eseguire il progetto CodicePlastico.LittleJohn.DbInit (dopo essersi accertati che la stringa di connessione punti al db di produzione)

NB: dopo aver effettuato questa attività, ricordarsi di:
 - attivare i Token per GoogleCalendar   [[Gesfin/TokenGoogleCalendar]]
 - configurare su db gesdoc il consulente con riferimento società NSA per generazione offerta fuori sede: aggiungere nuovo documento (con id, nominativo (cognome nome), società (NSA oppure NSAMF, che ci comunicherà marco), email) alla collection Consulenti nel db di gesdoc