Per creare un container docker di RabbitMQ direttamente con il `management` plugin (https://www.rabbitmq.com/management.html) installato, con utente guest/guest di default:

- `docker run -d --hostname rabbitMQhostname -p 5671:5671 -p 5672:5672 -p 15672:15672 --name rabbitMQ rabbitmq:3-management`

Per abilitare lo `shovel` plugin e lo `shovel management` plugin sul container appena creato:

- `docker exec -it NOMECONTAINER bash`
- `rabbitmq-plugins enable rabbitmq_shovel`
- `rabbitmq-plugins enable rabbitmq_shovel_management`


