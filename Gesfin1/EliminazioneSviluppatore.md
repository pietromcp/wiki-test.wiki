*  impostare a null la proprietà `SupervisorId` della tabella `CompanyFilesExtension` per il fascicolo segnalato
*  cancellare dalla collection `Pratica` del db Mongo, relativo alla banca del fascicolo (quindi o dal db `bpm` o dal db `bvs`), il documento con `id` corrispondente all'id del fascicolo 

NOTA: i db di produzione dei portali banca sono sull'istanza mongo con porta 27200 (quindi con primario o .191 o .132)