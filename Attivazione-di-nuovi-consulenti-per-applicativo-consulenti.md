**Condizioni necessarie per poter attivare un nuovo consulente (= quali dati ci devono comunicare)**
 - id consulente (o account, dal quale reperire id)
 - l'account gmail del consulente deve essere già stato configurato (da NSA)
 - ~~sapere se è un consulente NSA o NSAMF~~ (non serve più, ora sono tutti NSA)

**Passo 1 - generare un'istanza di "parametri sync framework", configurati a partire dal "template sync framework" `consultant_data`, affinché tale consulente possa sincronizzare dal suo applicativo**
 - Repository `LittleJohn`
 - Aprire la solution `LittleJohn.sln`
 - Aprire il progetto `CodicePlastico.LittleJohn.DbInit`
 - Aggiornare il file "consulenti.txt" con gli id/account (separati da punti e virgola) dei consulenti da attivare. Se più di uno, porli uno sotto l'altro.
 - Aggiornare la stringa connessione nell'app.config affinchè punti al db sql di **produzione**
 - Eseguire il progetto `CodicePlastico.LittleJohn.DbInit` (NB: è corretto che molte parti siano commentate. Eseguire le poche righe scommentate raggiungibili dal main). Questa operazione andrà a creare una nuova riga nella tabella del db sql di produzione `Sync.scope_parameters`

**Passo 2 - Generare il token per il GoogleCalendar**
[[Gesfin/TokenGoogleCalendar]]

**Passo 3 - Configurare il nuovo consulente su Gesdoc (per generazione offerta fuori sede)**
 - collegarsi al database `gesfin` di produzione (che è il database del progetto Gesdoc - Raccolta documenti)
 - aggiungere nuovo record alla collection `consulenti`, impostando: `_id` (uguale a quello impostato sul db sql), `Nominativo` (concatenare cognome e nome), `Email` (impostare la mail di nsa, non la mail del calendario google), `Societa` (impostare NSA ~~o NSAMF in base alle indicazioni che hanno dato quando hanno chiesto di attivare il consulente~~).