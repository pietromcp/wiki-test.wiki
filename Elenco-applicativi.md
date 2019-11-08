## Infrastruttura

| Nome | Test | Produzione | Porta |
| ---  | ---- | ---------- | ----- | 
| MongoDB | 192.168.1.147  | Vedi [Configurazione istanze mongoDb](Infrastruttura/MongoDb) | 27100, 27200, 27300   |
| SQL Server| 192.168.1.176  | 192.168.1.145 <br> 192.168.1.131 (DB report) |
| Team City | | 192.168.1.134 |
| Octopus Deploy Server | | 192.168.1.134 |
| RabbitMQ | http://192.168.1.162:15672 <br> http://192.168.1.174:15672 | http://192.168.1.104:15672 <br> http://192.168.1.158:15672 | 