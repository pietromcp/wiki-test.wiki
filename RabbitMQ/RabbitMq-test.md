In ambiente di **test** RabbitMQ è configurato su due macchine

## VM 192.168.1.112

* L'istanza è installata in un container docker (denominato `testrabbit01`)
* La **versione** installata è: RabbitMQ 3.2.2, Erlang 18
* **Plugins** installati: `rabbitmq_shovel` e `rabbitmq_management`
* **Shovels**: definiti staticamente nel file di configurazione, denominato `rabbitmq.config`, che si trova, nel filesystem del container, al path `/home/codiceplastico/universe/testrabbit01/config`. Per rendere effettive le modifiche al file config, è necessario un riavvio di Rabbit (vedi sotto)
* **Utenti**: presenti due utenti amministratori (`guest` e `codiceplastico`; _a breve metterò le password sul LastPass aziendale_), che accedono a tutti i virtual hosts. Presente un utente `kofax` per accesso al solo virtual hosts `gesdoc` (che non è il progetto "Gesdoc", che invece si trova legato al virtual host `Gesfin.full`); la parte di kofax non è più utilizzata al momento.

### Come accedere al filesystem del container docker

* Accedere al filesystem del container docker può servire, ad esempio, per accedere al file `rabbitmq.config`
* Collegarsi in SSH al server 112 `ssh codiceplastico@192.168.1.112` (la password è presente sul LastPass aziendale, folder NSA)
* Accedere alla folder `universe`: `cd /home/codiceplastico/universe`
* Accedere al container con il comando `docker exec -it testrabbit01 /bin/bash`
* In alternativa è possibile accedere tramite ad esempio WinSPC (o programmi simili), in modo da poter editare il file config in maniera più veloce

### Come riavviare il container docker

* Riavviare il container docker può servire, ad esempio, per rendere effettive le modifiche apportate al file `rabbitmq.config`
* Collegarsi in SSH al server 112 `ssh codiceplastico@192.168.1.112` (la password è presente sul LastPass aziendale, folder NSA)
* Accedere alla folder `universe`: `cd universe`
* Il comando `docker stop testrabbit01` stoppa il container docker
* Il comando `docker start testrabbit01` avvia il container docker

## VM 192.168.1.174

* L'instanza è installata fisicamente sulla VM (`C:\Program Files\RabbitMQ`)
* La **versione** installata è: RabbitMQ 3.6.6, Erlang 19.1
* **Plugins** installati: 
  * `rabbitmq_shovel`
  * `rabbitmq_management`
  * `rabbitmq_delayed_message_exchange`
* **Shovels**: definiti dinamicamente da UI, tramite il pannello `Admin` -> `Shovel management`. Gli shovel dinamici non richiedono un riavvio di RabbitMq per essere "effettivi". Non è possibile modificare uno shovel esistente; è invece possibile eliminarlo e ricrearlo qualora dovesse essere modificato.
* **Utenti**: è presente un utente `admin` (_a breve metterò la password sul LastPass aziendale_) più, per convenzione nostra, abbiamo deciso di creare, per ogni virtual host, un utente dedicato, con username coincidente con il nome del virtual host e password uguale allo username più il suffisso `_test` oppure `_prod`.