## Dati necessari
 - id consulente 
 - email consulente
 - ~~account gmail del consulente (deve essere già stato configurato da NSA)~~

## Istruzioni  
(Attività non più richiesta dal 12/10 in concomitanza del passaggio da calendario google a calendario outlook)
~~**1 - Generare il token per il GoogleCalendar**~~
~~Vedi wiki:~~
~~[TokenGoogleCalendar](Gesfin/TokenGoogleCalendar)~~

**2 - Configurare il nuovo consulente su Gesdoc (per generazione offerta fuori sede)**  
 - collegarsi al database `gesfin` di produzione (che è il database del progetto Gesdoc - Raccolta documenti)
 - aggiungere nuovo record alla collection `consulenti`, impostando:
   * `_id` (uguale a quello impostato sul db sql), 
   * `Nominativo` (concatenare cognome e nome), 
   * `Email` (impostare la mail di nsa, non la mail del calendario google), 
   * `Societa` (impostare NSA)  


**3 - Abilitazione utente in applicativo consulenti**  
Gli utenti abilitati per caiman si trovano nella collection `users` del db `caiman`. Vengono aggiornati automaticamente, pertanto non è richiesta alcuna azione.

## Vecchie istruzioni 
Utilizzate per attivare un nuovo consulente nel vecchio applicativo desktop (littlejohn)

**1 - generare un'istanza di "parametri sync framework", configurati a partire dal "template sync framework" `consultant_data`, affinché il consulente possa sincronizzare dal proprio applicativo**  
 - Repository `LittleJohn`
 - Aprire la solution `LittleJohn.sln`
 - Aprire il progetto `CodicePlastico.LittleJohn.DbInit`
 - Aggiornare il file "consulenti.txt" con gli id/account (separati da punti e virgola) dei consulenti da attivare. Se più di uno, porli uno sotto l'altro.
 - Aggiornare la stringa connessione nell'app.config affinchè punti al db sql di **produzione**
 - Eseguire il progetto `CodicePlastico.LittleJohn.DbInit` (NB: è corretto che molte parti siano commentate. Eseguire le poche righe scommentate raggiungibili dal main). Questa operazione andrà a creare una nuova riga nella tabella del db sql di produzione `Sync.scope_parameters`