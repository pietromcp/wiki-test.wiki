**Cosa sono i token**

I token per i google calendar sono delle informazioni che possono essere presentate a Google per compiere operazioni sui calendari dei consulenti. I token sono usati al posto delle credenziali username/password.

Gesfin ha un token per ogni consulente. Quando Gesfin vuole fare un'operazione su un calendario di un consulente (i.e. inserire un appuntamento fissato dal contact center), presenta il relativo token alle API di google. Dopo aver presentato il token, Gesfin puo' manipolare il calendario del consulente.

**Come generare i token**

 1. Del repository `LittleJohn`, aprire la solution denominata `GoogleCalendarCredentials`
 2. Lanciare l'applicazione console `GoogleCalendarCredentialsConsole` (non vi è alcun app.config da configurare, non serve neanche la VPN attiva) e inserire l'email del consulente (**inclusa** la parte @gmail.com)
 3. Si dovrebbe aprire il browser nella pagina "Sign in" di Google. A questo punto dobbiamo loggarci ai servizi Google con l'account del consulente. Quindi, se siamo gia' loggati ai servizi Google con un nostro account, dobbiamo selezionare "Add account" (che potrebbe trovarsi in alto a destra, oppure direttamente sulla pagina)
 4. Inserire le credenziali del consulente (GoogleUsername e GooglePassword che si trovano sul DB di produzione, nella tabella Users)
 5. Se tutto va bene, e' stato generato un nuovo file che contiene il token. Bisogna andare a prenderlo (dal nostro pc locale dal quale abbiamo lanciato la procedura, dal path `C:\Users\XXX\AppData\Roaming\GesfinCalendar`) e copiarlo sul server di produzione dove gira il Workflow Runner, sia nel percorso `C:\Users\admincp\AppData\Roaming\GesfinCalendar` che sulla cartella sul desktop, sul medesimo server, ove teniamo una copia di backup dei token
