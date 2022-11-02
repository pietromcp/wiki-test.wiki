Sia in ambiente di test sia in ambiente di produzione e' stato configurato un cluster swarm.  
Per una prima overview del sistema di clusterizzazione nativo di docker si rimanda alla [documentazione ufficiale](https://docs.docker.com/engine/swarm/)

### Ambiente di test:
*  TESTMASTER01 (192.168.1.111)
*  TESTNODE01 (192.168.1.112)

### Ambiente di produzione:
*  PRODMASTER01 (192.168.1.117)
*  PRODNODE01 (192.168.1.118)

L'installazione e l'aggiornamento di uno _stack_ (insieme di piu' servizi) all'interno di un cluster swarm, avviene tramite il comando:

`docker stack deploy -c DOCKER_COMPOSE_FILE --with-registry-auth --prune STACK_NAME`

dove:
*  `DOCKER_COMPOSE_FILE` e' il path al file docker compose che descrive la configurazione dello stack. **Attenzione**: la struttura del file docker-compose differisce per un deploy standalone o per un deploy swarm. Si rimanda alla [documentazione ufficiale](https://docs.docker.com/compose/compose-file/) per le differenze.
*  il flag `--with-registry-auth` abilita il master a inviare ai nodi su cui vengono deployati i servizi, le credenziali del registry privato da cui scaricare le immagini
*  il flag `--prune` rimuove eventuali servizi non piu' referenziati nel file docker-compose
*  `STACK_NAME` e' il nome dello stack (nel nostro caso `boa`, `anaconda`, `chiron`, ...)

**NOTA**: il comando per eseguire il deploy di uno stack va effettuato dal nodo master (quindi `TESTMASTER01` o `PRODMASTER01`). Nella folder `universe`, al momento sono contenuti i file docker-compose di ogni stack.

### Alcuni comandi utili

*  `docker node ls` : elenco dei nodi che fanno parte del cluster e il loro ruolo 
*  `docker stack ls` : elenco degli stack attivi
*  `docker service ls` : elenco dei servizi attivi
*  `docker service ps SERVICE_NAME` : elenco dei task (container) appartenenti ad un servizio
*  `docker service logs SERVICE_NAME` : log di tutti i task (container) appartenenti al servizio

### Riavvio di uno stack terminato
Quando uno stack raggiunge il numero massimo di riavvi specificato nel file docker-compose, non parte più automaticamente (ad es, dopo un riavvio della macchina).

In questo caso è necessario rimuovere lo stack con
```sh
docker stack rm NOME_STACK
```
e riavviarlo con 

```sh
docker stack deploy ...
```

Tutti questi comandi devono essere eseguiti dal nodo master.