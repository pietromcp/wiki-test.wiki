# Descrizione issue
Non vengono inviate le mail da Gesfin.

# Soluzione
1. Entrare nella [webmail](https://webmail.grupponsa.it/owa) per verificare che siano presenti delle email ricevute non lette (e quindi che `GesFin.Documentation.Integration.Mail` non stia funzionando correttamente). Questo passaggio è importante anche per capire se, finito il ripristino, il servizio abbia ripreso a funzionare correttamente. Per maggiori dettagli su come accedere alla webmail consultare la pagina https://github.com/CodicePlastico/backlog-nsa/wiki/Gesdoc_Importazione-delle-email
2. Accedere al desktop remoto `prod-win-node02.nsa.local` (ricordarsi di cambiare l'utente in `admincp`)
3. Aprire il task manager e riavviare il servizio `GesFin.Documentation.Integration.Mail` anche nel caso fosse in stato "Running"
4. Rientrando nella webmail, verificare che le email precedentemente trovate nella posta in arrivo stiano diminuendo. Potrebbero volerci anche alcuni minuti per preparare e spedire una email
5. Come ulteriore controllo, accedere alla sezione "Verifica email" di [Gesdoc di produzione](http://192.168.1.158:3000/) per verificare che la lista di email venga popolata con nuove email (quelle precedentemente bloccate)

**Nota**: 
Potrebbero rimanere nella webmail alcune email molto più vecchie rispetto al momento in cui il servizio ha smesso di funzionare ma non è detto che sia un problema.
