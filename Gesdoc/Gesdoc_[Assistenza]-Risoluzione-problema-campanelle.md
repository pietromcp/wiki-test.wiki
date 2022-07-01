Per la risoluzione di questa tipologia di assistenza è necessario:
1. Recuperare l'id del fascicolo che andrà sostituito a "XXX" nelle successive query
2. Collegarsi al Mongo di PROD di Gesdoc (PRODMONGO03:27200) all'indirizzo `192.168.1.91:27200`
3. Collegarsi al database `gesfin`
4. Verificare in quale dei due casi ci troviamo eseguendo le query seguenti:             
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
5. Aprire il fascicolo in Gesdoc, selezionare _modifica_ e _salvare_ per sistemare il problema a livello visuale.

6. Risposte standard:

   **Caso 1**: 
   ```
   Ciao ..., abbiamo fatto delle verifiche e costatato che c'era un documento di tipo YYY che era stato 
   sostituito senza essere validato.
   Abbiamo esposto il documento originale in modo che possiate validarlo.
   ```
   **Caso 2**:  
   ``` 
   Ciao .. era presente un documento di tipologia YYY, impostato come duplicato, che non era stato 
   però prima validato. Abbiamo reso disponibile nuovamente il documento nell'elenco dei documenti, 
   affinché possa essere validato ed eventualmente re-impostato come duplicato.   
   ```



