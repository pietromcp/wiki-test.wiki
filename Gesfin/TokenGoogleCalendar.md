Cosa sono i token
----------------------

I token per i google calendar sono delle informazioni che possono essere presentate a Google per compiere operazioni sui calendari dei consulenti. I token sono usati al posto delle credenziali username/password.

Gesfin ha un token per ogni consulente. Quando Gesfin vuole fare un'operazione su un calendario di un consulente, presenta il relativo token alle API di google. Dopo aver presentato il token, Gesfin puo' manipolare il calendario del consulente.

Come generare i token
-----------------------------

Per generare un token per un consulente, possiamo usare una piccola applicazione WPF che vive nel repository di LittleJohn. Il nome della solution e' GoogleCalendarCredentials.sln, progetto GoogleCalendarCredentials.

Gli step sono:

 1. Lanciare l'applicazione e inserire l'email del consulente (**esclusa** la parte @gmail.com)
 2. Si dovrebbe aprire il browser nella pagina "Sign in" di Google. A questo punto dobbiamo loggarci ai servizi Google con l'account del consulente. Quindi, se siamo gia' loggati ai servizi Google con un nostro account, dobbiamo selezionare "Add account" (che potrebbe trovarsi in alto a destra, oppure direttamente sulla pagina)
 3. Inserire le credenziali del consulente (GoogleUsername e GooglePassword che si trovano sul DB di produzione, nella tabella Users)
 4. Se tutto va bene, e' stato generato un nuovo file che contiene il token. Bisogna andare a prenderlo e copiarlo sul server dove gira il Workflow Runner (192.168.1.145) nel percorso C:\Users\admincp\AppData\Roaming\GesfinCalendar

In alternativa all'applicazione WPF, e' possibile usare un'applicazione console che vive nel progetto GoogleCalendarCredentialsConsole. Gli step sono:

 1. Lanciare l'applicazione console e inserire l'email del consulente (**inclusa** la parte @gmail.com)
 2. Si dovrebbe aprire il browser nella pagina "Sign in" di Google. A questo punto dobbiamo loggarci ai servizi Google con l'account del consulente. Quindi, se siamo gia' loggati ai servizi Google con un nostro account, dobbiamo selezionare "Add account" (che potrebbe trovarsi in alto a destra, oppure direttamente sulla pagina)
 3. Inserire le credenziali del consulente (GoogleUsername e GooglePassword che si trovano sul DB di produzione, nella tabella Users)
 4. Se tutto va bene, e' stato generato un nuovo file che contiene il token. Bisogna andare a prenderlo e copiarlo sul server dove gira il Workflow Runner (192.168.1.145) nel percorso C:\Users\admincp\AppData\Roaming\GesfinCalendar