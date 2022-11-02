Procedura per sbloccare un documento di Gesdoc per cui nel flusso di invio a Kofax non si sono allineati correttamente tutti gli stati:
  
*  Collegarsi al MongoDB di Gesdoc, database `gesfin` (192.168.1.191:27200 oppure 192.168.1.132:27200)
*  Selezionare il documento da sbloccare nella collection `documents` (utilizzando l'identificativo del documento che NSA deve fornire nella richiesta)
*  Modificare il valore del campo `Stato` del documento da `InviaKofax` a `InviatoKofax`
*  Aprire la pagina di gestione del documento su Gesdoc e verificare che il tasto `Chiudi` sia abilitato 

NOTA: il documento può essere caricato su più di un fascicolo, basta un idfascicolo qualunque per ottenere la pagina `http://192.168.1.158:3000/dossier/#/{idFascicolo}/metadataDetail/{idDocumento}`  
Oppure si può accedere a questa pagina: `http://192.168.1.158:3000/documentiGestioneEsterna/#/metadata/{idDocumento}/template/{idTemplate}`