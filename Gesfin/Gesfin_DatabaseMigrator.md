Il *database migrator* permette di eseguire aggiornamenti "strutturali" e relativi ai dati nel database, tramite un API esposta dal framework utilizzato (Migrator.Net).

Il sistema prevede la generazione di *migrazioni* con il vincolo che siano consecutive. Nella solution **RobinHood..Database** c'è un progetto di test che garantisce la consistenza applicando alcune verifiche automatiche:

- ogni classe che deriva dalla classe base `Migration` deve essere decorata anche con l'attributo `MigrationAttribute` che definisce il numero della migrazione
- le migrazioni devono essere consecutive
- non ci possono essere migrazioni con lo stesso numero
- il nome delle migrazioni deve seguire la naming convention **Mxxxxx** (dove xxxxx è il numero della versione) 

E' stata aggiunto un extension method (`UpdateResourceToVersion`) per la creazione/aggiornamento di *viste* e *stored procedure* in modo che possano essere anch'esse versionate. 
Per creare una nuova vista/stored procedure o una nuova versione di una risorsa già esistente, seguire la seguente convenzione:

 - creare, se non ancora presente, una folder con il nome della risorse che si vuole creare/modificare
 - qualora sia una risorsa già presente nel database e mai versionata, scriptare la versione corrente e aggiungerla alla folder con il nome 00001.sql
 - aggiungere lo script di creazione/modifica della risorsa alla folder seguendo la numerazione della versione (es: se l'ultimo script presente per la risorsa è il numero *00007.sql* creare lo script *00008.sql*)
 - creare una nuova migrazione, seguendo la numerazione consueta con i vincoli elencati precedentemente. All'interno del metodo `Up` utilizzare l'extension method nel seguente modo: `Database.UpdateResourceToVersion(resourceName, version, resourceType);` dove *resourceName* corrisponde al nome della folder che contiene lo scrpit che si vuole eseguire, *version* è il "nome" dello script che si vuole eseguire all'interno della folder (es: per lo script 00005.sql il valore di version sarà 5) e *resourceType* definisce se è una vista o una stored procedure