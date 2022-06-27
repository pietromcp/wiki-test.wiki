Questo errore di presenta di solito dopo un'interruzione di servizio a seguito di una manutenzione dei server (aggiornamenti, riavvio).
Per risolvere il problema basta andare nella seguente coda di rabbit:

`http://192.168.1.104:15672/#/queues/caiman/activities_error` e ripubblicare i messaggi.

