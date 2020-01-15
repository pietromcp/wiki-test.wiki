In ambiente di **test** RabbitMQ è configurato su due macchine

## VM 192.168.1.112

* L'istanza è installata in un container docker (denominato `universe_broker_1`)
* La **versione** installata è: RabbitMQ 3.2.2, Erlang 18
* **Plugins** installati: `rabbitmq_shovel` e `rabbitmq_management`
* **Shovels**: definiti staticamente nel file di configurazione, denominato `rabbitmq.config`, che si trova, nel filesystem del container, al path `etc/rabbitmq/`

### Come accedere al filesystem del container docker

* Accedere al filesystem del container docker può servire, ad esempio, per accedere al file `rabbitmq.config`
* Collegarsi in SSH al server 112 `ssh codiceplastico@192.168.1.112` (la password è presente sul LastPass aziendale, folder NSA)
* Accedere alla folder `universe`: `cd universe`
* Accedere al container con il comando `docker exec -it universe_broker_1 /bin/bash`

### Come riavviare il container docker

* Riavviare il container docker può servire, ad esempio, per rendere effettive le modifiche apportate al file `rabbitmq.config`
* Collegarsi in SSH al server 112 `ssh codiceplastico@192.168.1.112` (la password è presente sul LastPass aziendale, folder NSA)
* Accedere alla folder `universe`: `cd universe`
* Il comando `docker stop universe_broker_1` stoppa il container docker
* Il comando `docker start universe_broker_1` avvia il container docker

## VM 192.168.1.174

* L'instanza è installata fisicamente sulla VM
* La **versione** installata è: RabbitMQ 3.6.6, Erlang 19.1
* **Plugins** installati: `rabbitmq_shovel` e `rabbitmq_management`
* **Shovels**: definiti dinamicamente da UI