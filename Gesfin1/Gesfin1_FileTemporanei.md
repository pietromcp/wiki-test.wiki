**Rimozione dei file temporanei sul server di produzione di Robinhood **

Quando si effettua il deploy di Robinhood sul server di produzione, potrebbe essere necessario rimuovere i file ASP temporanei. I file temporanei si trovano nella folder C:\Windows\Microsoft.NET\Framework64\v4.0.30319\Temporary ASP.NET Files\root.

Una corretta procedura di deploy dovrebbe:

 - spegnere IIS
 - copiare la nuova versione di Robinhood in C:\inetpub\wwwroot\RobinHood.Web
 - rimuovere la cartella che si trova all'interno di C:\Windows\Microsoft.NET\Framework64\v4.0.30319\Temporary ASP.NET Files\root
 - riaccendere IIS

