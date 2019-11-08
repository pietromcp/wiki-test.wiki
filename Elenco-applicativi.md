## Infrastruttura

| Nome | Test | Produzione | Porta |
| ---  | ---- | ---------- | ----- | 
| MongoDB | 192.168.1.147  | 192.168.1.91 <br> 192.168.1.132 <br> 192.168.1.133 <br> Vedi [Configurazione istanze mongoDb](Infrastruttura/MongoDb) | 27100, 27200, 27300   |
| SQL Server| 192.168.1.176  | 192.168.1.145 <br> 192.168.1.131 (DB report) |
| Team City | | 192.168.1.134 |
| Octopus Deploy Server | | 192.168.1.134 |
| RabbitMQ | http://192.168.1.162:15672 <br> http://192.168.1.174:15672 | http://192.168.1.104:15672 <br> http://192.168.1.158:15672 | 

## Gesfin
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio)
| ---  | ---- | ---------- | -------- | 
| RobinHood.Web | http://192.168.1.178/ | http://192.168.1.106 <br> http://192.168.1.146
| CodicePlastico.RobinHood.ACL | 192.168.1.178 | 192.168.1.146
| CodicePlastico.RobinHood.ApiService | http://192.168.1.178:8001 | http://192.168.1.106:8001
| RobinHood.Evolution | 192.168.1.178 | 192.168.1.146
| RobinHood.G2Activations | 192.168.1.178 | 192.168.1.146
| RobinHood.Integration | 192.168.1.178 | 192.168.1.146
| RobinHood.Workflow | 192.168.1.178 | 192.168.1.106

## Gesdoc
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio)
| ---  | ---- | ---------- | -------- | 
| GesFin.Documentation | http://192.168.1.162:3000 | http://192.168.1.158:3000
| GesFin.Documentation.Integration | 192.168.1.162 | 192.168.1.158
| GesFin.Documentation.Integration.Mail | 192.168.1.162 | 192.168.1.158
| GesFin.Documentation.DocumentProcessing.Host | 192.168.1.162 | 192.168.1.158
| GesFin.Documentation.Scanner | 192.168.1.162 | 192.168.1.158
| GesDoc | 192.168.1.162 | 192.168.1.158
| GesDoc.Service | 192.168.1.162 | 192.168.1.158

## PrestiPro
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio)
| ---  | ---- | ---------- | -------- | 
| GesFin.PrestiPro.Contact.Frontend | http://192.168.1.162:4200 |  http://192.168.1.106:4200
| GesFin.PrestiPro.Integration.Api | http://192.168.1.162:1919 | http://192.168.1.103:1919
| GesFin.Integration.PrestiPro.Client | 192.168.1.162 | 192.168.1.103
| GesFin.PrestiPro.Contact.Backend | http://192.168.1.162:1920 | http://192.168.1.106:1920 

## Gesfin2
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio)
| ---  | ---- | ---------- | -------- | 
| Gesfin2.Web | http://192.168.1.147 | http://192.168.1.137
| Gesfin2.Services | 192.168.1.147 | 192.168.1.137

## Gesfin 3
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio)
| ---  | ---- | ---------- | -------- | 
| Bos.IO.Host.Service.Caronte
| Bos.IO.Host.Service.Denormalizer
| Bos.IO.Host.Service.LongProcessRunner
| Bos.IO.Host.Service.ProcessRunner
| Bos.Io.Host.IIS
| Bos.Io.Host.Web

## Softeco
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio)
| ---  | ---- | ---------- | -------- | 
| GesFin.Integration.Softeco.Bridge
| GesFin.Integration.Softeco.Cache
| GesFin.Integration.Softeco.Api

## Marketing
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio)
| ---  | ---- | ---------- | -------- | 
| GesFin.Marketing.Integration
| GesFin.Marketing.Web

## Sales
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio)
| ---  | ---- | ---------- | -------- | 
| GesFin.SalesManagement.Backend.Api | http://192.168.1.162:8003
| GesFin.SalesManagement.Frontend
| GesFin.SalesManagement.Backend.Integration

## Portale BVS
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio)
| ---  | ---- | ---------- | -------- | 
| Gesfin.Bank.Bvs
| Gesfin.Banks.BVS.Integration

## Portale BPM
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio)
| ---  | ---- | ---------- | -------- | 
| Gesfin.Bank.Bpm
| Gesfin.Banks.BPM.Integration

## Altro 
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio)
| ---  | ---- | ---------- | -------- | 
| GesFin.Professionisti
| GesFin.DocumentBuilder.Api
| Gesfin.CloudDocs
| Gesfin.Launcher
| GesFin.Consultants.Server
| GesFin.Business.Api | http://192.168.1.178:9001
| GesFin.Settings.Api | http://192.168.1.178:9000
| RobinHood.Flows
| Corralsnake.Api
| Rattlesnake.Backend
| Gesfin-Backoffice-Frontend
| Gesfin-Email-Api | http://192.168.1.182:9003
| Gesfin-Security
| Rattlesnake.Frontend
| Runny.Server