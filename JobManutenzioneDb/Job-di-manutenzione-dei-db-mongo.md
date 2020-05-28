## PRODMONGO02.nsa.local
Attualmente esistono i seguenti job di manutenzione:

|Nome task|Issue di riferimento|Descrizione|Triggers|
|---------|--------------------|-----------|--------|
|**GesFin - Clean Cerved documents**| |Elimina il contenuto cache-ato per i documenti Cerved del giorno precedente (collection `requestsSaga` del db `cerved`)| ogni sera alle 21:00|
|**GesFin - Clean old allegato 4 content**| #66 | Elimina il contenuto cache-ato per i documenti di tipo Allegato 4 della collection `parametriAllegato4` del db `boa`| ogni sera alle 22:00 | 