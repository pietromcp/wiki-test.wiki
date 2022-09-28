Questo errore si presenta di solito dopo un'interruzione di servizio a seguito di una manutenzione dei server (aggiornamenti, riavvio).
Per risolvere il problema basta andare nella seguente coda di rabbit:

`http://192.168.1.104:15672/#/queues/caiman/activities_error` e ripubblicare i messaggi sulla coda `activities`.

Per la ripubblicazione dei messaggi andare in "Move messages" e spostare i messaggi in activities:

![image](https://user-images.githubusercontent.com/88315898/175910114-1aab1208-7364-422c-9277-f12b96c49582.png)


**NOTA**: probabilmente il problema potrebbe essere risolto, o comunque mitigato, a monte implementando un'opportuna *retry policy* (in memoria o mediante *job* periodico) che permetta ai messaggi che incontrano errori "risolvibili" (timeout di connessione al DB, conflitto di versione su update, ...) di essere riprocessati: questo eviterebbe non solo la necessità di monitorare la coda e ripubblicare a mano i messaggi bensì anche (soprattutto!) il disservizio per gli utenti e le conseguenti segnalazioni.