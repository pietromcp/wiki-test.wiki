Il processo di importazione delle email in Gesdoc è gestito dal servizio `GesFin.Documentation.Integration.Mail` installato sui seguenti server:
*  ambiente di test: `192.168.1.162`
*  ambiente di produzione: ~~`192.168.1.158`~~ `192.168.1.175`

L'avvio/arresto del servizio è gestito da un apposito servizio di Windows.


Il processo effettua periodicamente la scansione delle email ricevute da una casella di posta dedicata. Le email ricevute vengono importate in Gesdoc e sono visibili nella sezione `Verifica email`.

Attraverso il client [webmail](https://webmail.grupponsa.it/owa) è possibile verificare lo stato delle caselle di posta dedicate monitorate dal processo. Di seguito le credenziali di accesso:
*  username per ambiente di test: `testdoc`
*  username per ambiente di produzione: `gesdoc`  

In entrambi i casi la password dell'account è la medesima utilizzata per l'accesso ai server di NSA.

Nella cartella `Posta in arrivo` si trovano le email ricevute ma non ancora importate in Gesdoc oppure le email che non è possibile importare in Gesdoc (tipicamente per dimensione eccessiva degli allegati).
Nella cartella `Posta eliminata` si trovano le email già importate in Gesdoc (quindi già visibili nella sezione `Verifica email`).

In seguito a segnalazioni di rallentamento, si sono verificati casi di email importate in Gesdoc senza gli allegati. Il numero di allegati indicato risultava corretto, ma nella pagina di dettaglio dell'email i file degli allegati non risultavano disponibili. In questi casi è possibile re-importare l'email in Gesdoc, accedendo alla webmail e spostando l'email non correttamente importata dalla cartella `Posta eliminata` alla cartella `Posta in arrivo`. Al termine della re-importazione, nella sezione `Verifica email` di Gesdoc saranno presenti due copie per la stessa email. L'email importata senza allegati può essere rimossa dalla sezione `Verifica email` selezionando la checkbox associata all'email e poi la funzione `Imposta come gestita`.