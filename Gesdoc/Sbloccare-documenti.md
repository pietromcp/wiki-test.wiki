Procedura per sbloccare un documento di Gesdoc:  
*  Collegarsi al MongoDB di Gesdoc, database `gesfin`
*  Selezionare il documento da sbloccare nella collection `documents` (utilizzando l'identificativo del documento che NSA deve fornire nella richiesta)
*  Modificare il valore del campo `Stato` del documento da `InviaKofax` a `InviatoKofax`
*  Aprire la pagina di gestione del documento su Gesdoc e verificare che il tasto `Chiudi` sia abilitato