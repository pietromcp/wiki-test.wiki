Applicativo per la gestione della raccolta documenti.

L'applicativo e' raggiungibile ai seguenti indirizzi:
- ambiente di test: http://192.168.1.162:3000/
- ambiente di produzione: http://192.168.1.158:3000/

 Le connessioni per raggiungere i db Mongo sono:
- db di test: 192.168.1.147:27200 
- db di produzione: 192.168.1.132:27200
Il db gesfin e' usato per lo store dei dati impostati dall'applicazione web, mentre il db gesfin_cache serve come cache del db sql Robinhood, in modo che il gesdoc possa accedere a tutte le informazioni di suo interesse senza dover fare query direttamente su sql.

Tipiche richieste di assistenza:
 - riapertura documenti (modifica stato documenti) ([[Gesdoc/riaperturadocumenti]])
 - cancellazione attivazione fascicolo ([[Gesdoc/cancellazioneAttivazioneFascicolo]])
 - cancellazione fascicolo da Gesfin ([[Gesdoc/cancellazioneFascicolo]])
 - modifica consulente legato a un fascicolo in Gesfin ([[Gesdoc/modificaConsulente]])