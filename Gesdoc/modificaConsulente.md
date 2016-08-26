Quando si cambia un consulente di un fascicolo in Gesfin, il fascicolo viene cancellato e ne viene creato uno nuovo.

Bisogna avere l'ID del fascicolo vecchio e di quello nuovo: questi ID vengono comunicati da NSA quando viene eseguita la stored procedure (oppure li recuperiamo in qualche modo).

In Gesdoc bisogna:

  - aspettare che l'ACL allinei il nuovo fascicolo
  - cancellare il fascicolo vecchio dalla cache
  - in fascicoliAttivi, copiare i dati del fascicolo vecchio su quello nuovo (a meno del consulente, ovviamente); aggiornare i riferimenti al fascicolo nuovo della proprieta' Path di drafts e documents.