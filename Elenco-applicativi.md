## Infrastruttura

| Nome | Test | Produzione | Porta |
| ---  | ---- | ---------- | ----- | 
| MongoDB | 192.168.1.147  | Vedi [Configurazione istanze mongoDb](Infrastruttura/MongoDb) | 27100, 27200, 27300   |
| SQL Server| 192.168.1.176  | 192.168.1.145 <br> 192.168.1.131 (DB report) |
| Team City | | 192.168.1.134 |
| Octopus Deploy Server | | 192.168.1.134 |
| RabbitMQ | http://192.168.1.162:15672 <br> http://192.168.1.174:15672 | http://192.168.1.104:15672 <br> http://192.168.1.158:15672 | 

## Gesfin
| Nome | Test | Produzione | Percorso | Coda Rabbit | Deploy | Avvio |
| ---  | ---- | ---------- | -------- | ----------- | ------ | ----- | 
| GesFin.Consultants.Server

## Gesdoc
| Nome | Test | Produzione | Percorso | Coda Rabbit | Deploy | Avvio |
| ---  | ---- | ---------- | -------- | ----------- | ------ | ----- | 
| GesFin.Documentation
| GesFin.Documentation.Integration
| GesFin.Documentation.Integration.Mail

## Gesfin2

| Nome | Test | Produzione | Percorso | Coda Rabbit | Deploy | Avvio |
| ---  | ---- | ---------- | -------- | ----------- | ------ | ----- |   
| Gesfin2.Web | http://192.168.1.147 | http://192.168.1.137
| Gesfin2.Services |

## Gesfin 3
| Nome | Test | Produzione | Percorso | Coda Rabbit | Deploy | Avvio |
| ---  | ---- | ---------- | -------- | ----------- | ------ | ----- | 
| Bos.IO.Host.Service.Caronte
| Bos.IO.Host.Service.Denormalizer
| Bos.IO.Host.Service.LongProcessRunner
| Bos.IO.Host.Service.ProcessRunner
| Bos.Io.Host.IIS
| Bos.Io.Host.Web

## Softeco
| Nome | Test | Produzione | Percorso | Coda Rabbit | Deploy | Avvio |
| ---  | ---- | ---------- | -------- | ----------- | ------ | ----- | 
| GesFin.Integration.Softeco.Bridge
| mGesFin.Integration.Softeco.Cache

## Marketing
| Nome | Test | Produzione | Percorso | Coda Rabbit | Deploy | Avvio |
| ---  | ---- | ---------- | -------- | ----------- | ------ | ----- | 
| GesFin.Marketing.Integration

## Sales
| Nome | Test | Produzione | Percorso | Coda Rabbit | Deploy | Avvio |
| ---  | ---- | ---------- | -------- | ----------- | ------ | ----- | 
| GesFin.SalesManagement.Backend.Api

