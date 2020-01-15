In ambiente di **test** RabbitMQ è configurato su due macchine

## VM 192.168.1.112

* L'istanza è installata in un container docker
* La versione installata è: RabbitMQ 3.2.2, Erlang 18
* Plugins installati: `rabbitmq_shovel` e `rabbitmq_management`
* Shovels: definiti staticamente nel file di configurazione, denominato `rabbitmq.config`

### Come accedere al filesystem del container docker (ad esempio per accedere al file `rabbitmq.config`)

## VM 192.168.1.174

* L'instanza è installata fisicamente sulla VM
* La versione installata è: RabbitMQ 3.6.6, Erlang 19.1
* Plugins installati: `rabbitmq_shovel` e `rabbitmq_management`
* Shovels: definiti dinamicamente da UI