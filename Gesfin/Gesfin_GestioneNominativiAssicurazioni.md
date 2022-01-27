Per gestire l'integrazioni con il sistema denominato "Tsunami" e' stata aggiunta la possibilita' di caricare manualmente  in GesFin, tramite apposita procedura descritta di seguito, i nominativi delle persone fisiche, non ancora presenti nel sistema, in modo di garantire l'operabilita' del sistema "assicurativo".

*Note tecniche* 
La tabella contenente i nominativi si chiama **dbo.NominativiAssicurazioni**. Ai fini dell'esecuzione della procedura di importazione e' stata creata una tabella di appoggio **Staging.NominativiAssicurazioni** nella quale vengono caricati temporaneamente i nominativi da importare a sistema per eseguire tutti i controlli del caso.
La procedura che esegue effettivamente l'importazione si chiama **dbo.ImportaNominativiAssicurazioni**

*Procedura di importazione*

 1. Copiare il file csv denominato NominativiAssicurazione.csv nella folder **D:\RobinHood.Server\Data** (per il server di produzione) e **E:\RobinHood.Server\Data** (per il server di test). Un esempio di tracciato del file e' il seguente: [NominativiAssicurazioni.csv](/projects/nsa/notebook/raw/Attachments/NominativiAssicurazioni.csv).
 2. Eseguire da Sql Management Studio il comando: **EXEC ImportaNominativiAssicurazioni**

NOTA: qualora il nominativo non sia nato in Italia, specificare il valore "ESTERO" nel campo relativo al codice istat del comune di nascita

NOTA: e' possibile modificare i dati associati ad un particolare nominativo, importando un nuovo file contenente il codice fiscale del/dei nominativo/i che si vogliono modificare.

*Messaggi di errore*
Qualora il codice ISTAT del comune di nascita sia errato e/o non censito in GesFin (nella tabella Cities) la procedura di importazione fallisce riportando il messaggio: 'Codice ISTAT comune non valido e/o non censito'
Qualora il codice fiscale dell'azienda a cui associare il nominativo sia errato e/o non censito in GesFin (nella tabella Companies) la procedura di importazione fallisce riportando il messaggio 'Azienda non presente nel sistema'