Per la risoluzione di questa tipologia di assistenza è necessario:
1. Collegarsi al Mongo di PROD di Gesdoc (PRODMONGO03:27200) all'indirizzo `192.168.1.91:27200`
2. Collegarsi al database `gesfin`
3. Verificare in quale dei due casi ci troviamo eseguendo le query seguenti:             
    **Caso 1**:       
    Se la query           
    ```
    db.getCollection('documents').find({ "LinkedResources.Value": "XXX",
        DocumentoOriginale: {$ne:null},
        Stato: {$in:["NonVerificato", "CompletoDaValidare", "NonCompletoDaValidare", 
    "MetadatiInseriti"]}})
    ```         
    restituisce documenti, per risolvere il problema **settare DocumentoOriginale = null** su ciascun risultato.                    

    **Caso 2**:        
    Se la query    
    ```  
    db.getCollection('documents').find({"LinkedResources.Value": "XXX", IsDuplicato: true, Stato: 
    {$ne:"NonNecessario"}})
    ```       
    restituisce documenti, per risolvere il problema **settare IsDuplicato = false** su ciascun risultato.         
4. Aprire il fascicolo in Gesdoc, selezionare _modifica_ e _salvare_ per sistemare il problema a livello visuale.