## Repository backlog-nsa
Le issue create nel repository backlog-nsa sono condivise con NSA.  
Tutta la comunicazione relativa ad una issue deve avvenire attraverso i commenti all'interno della issue stessa.
### Stato Pianificato
Una issue si trova in questo se soddisfa in alternativa una delle due seguenti condizioni:
*  la issue è in attesa di risposte/approfondimenti da parte di NSA. La issue è etichettata `Waiting`.
*  l'attività richiesta per l'implementazione della issue è stata valutata ed è stata espressa in termini di giorni uomo nel campo `Weight`.
### Stato In corso
*  Una issue può transitare dallo stato Pianificato allo stato In corso solo se è stata valutata l'attività richiesta per l'implementazione della issue.  
*  Nel momento in cui la issue entra nello stato In corso è necessario inserire la data in cui l'attività verrà conclusa nel campo `Due date`.
*  Se durante l'implementazione della issue emergono dettagli per cui sono richieste risposte/approfondimenti da parte di NSA, la issue viene etichettata `Waiting` e il campo `Due date` viene cancellato. Una volta ottenute le informazioni necessarie per il proseguimento dell'attività, la data `Due date` viene ricalcolata.
*  Per ogni issue di backlog-nsa In corso è possibile creare delle issue collegate nei repository dei singoli progetti. 
*  Le issue collegate devono contenere un riferimento alla issue di riferimento in backlog-nsa. 
*  Un commento della issue di backlog-nsa deve elencare le issue collegate nei repository dei singoli progetti. Ogni issue collegata deve essere associata ad una checkbox per poter valutare lo stato di avanzamento dell'attività. La checkbox deve essere selezionata quando la Merge Request associata alla issue collegata è stata approvata.


## Repository assistenza
*  Le issue create nel repository assistenza sono condivise con NSA.  
*  Le issue vengono create in stato Open dal personale di NSA per segnalare problemi di funzionamento della soluzione.  
*  Il personale tecnico di NSA verifica le issue in stato Open e, dove possibile, risolve il problema.  
*  Nei casi in cui è richiesto l'intervento di CodicePlastico per la risoluzione del problema, il personale tecnico di NSA sposta la issue in stato Pianificato .
*  Il personale tecnico di CodicePlastico valuta il problema segnalato e, se sono richiesti interventi alla soluzione crea una issue nel repository backlog-nsa.