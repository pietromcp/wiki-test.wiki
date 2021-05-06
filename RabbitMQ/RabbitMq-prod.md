In ambiente di **prod** RabbitMQ è configurato su due macchine

## VM 192.168.1.158

* L'istanza è installata in un container docker (denominato `testrabbit01`)
* La **versione** installata è: RabbitMQ 3.2.2, Erlang R16B03
* **Plugins** installati: `rabbitmq_shovel` e `rabbitmq_management`
* **Shovels**: definiti staticamente nel file di configurazione, denominato `rabbitmq.config`, che si trova, nel filesystem della macchina, al path `C:\Users\admincp\AppData\Roaming\RabbitMQ`. Per rendere effettive le modifiche al file config, è necessario un riavvio di Rabbit (vedi sotto)
* **Utenti**: presenti due utenti amministratori (`guest` e `codiceplastico`; _a breve metterò le password sul LastPass aziendale_), che accedono a tutti i virtual hosts. Presente un utente `kofax` per accesso al solo virtual hosts `gesdoc` (che non è il progetto "Gesdoc", che invece si trova legato al virtual host `Gesfin.full`); la parte di kofax non è più utilizzata al momento.

### Come riavviare RabbitMQ

* Riavviare il servizio RabbitMQ può servire, ad esempio, per rendere effettive le modifiche apportate al file `rabbitmq.config`
* Collegarsi alla macchina virtuale 158
* Aprire una command prompt con privilegi da amministratore
* Accedere alla folder `C:\Program Files (x86)\RabbitMQ Server\rabbitmq_server-3.2.2\sbin`
* Eseguire i seguenti comandi:
   * `rabbitmq-service stop`  
   * `rabbitmq-service remove`  
   * `rabbitmq-service install` 
   * `rabbitmq-service start`

## VM 192.168.1.104

* L'instanza è installata fisicamente sulla VM (`C:\Program Files\RabbitMQ`)
* La **versione** installata è: RabbitMQ 3.6.6, Erlang 19.1
* **Plugins** installati: 
  * `rabbitmq_shovel`
  * `rabbitmq_management`
  * `rabbitmq_delayed_message_exchange`
* **Shovels**: definiti dinamicamente da UI, tramite il pannello `Admin` -> `Shovel management`. Gli shovel dinamici non richiedono un riavvio di RabbitMq per essere "effettivi". Non è possibile modificare uno shovel esistente; è invece possibile eliminarlo e ricrearlo qualora dovesse essere modificato.
* **Utenti**: è presente un utente `admin` (_a breve metterò la password sul LastPass aziendale_) più, per convenzione nostra, abbiamo deciso di creare, per ogni virtual host, un utente dedicato, con username coincidente con il nome del virtual host e password uguale allo username più il suffisso `_test` oppure `_prod`.