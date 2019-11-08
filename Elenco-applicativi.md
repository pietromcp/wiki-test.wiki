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
| RobinHood.Web
| CodicePlastico.RobinHood.ACL
| CodicePlastico.RobinHood.ApiService
| RobinHood.Evolution
| RobinHood.G2Activations
| RobinHood.Integration
| RobinHood.Workflow

## Gesdoc
| Nome | Test | Produzione | Percorso | Coda Rabbit | Deploy | Avvio |
| ---  | ---- | ---------- | -------- | ----------- | ------ | ----- | 
| GesFin.Documentation
| GesFin.Documentation.Integration
| GesFin.Documentation.Integration.Mail
| GesDoc
| GesFin.Documentation.DocumentProcessing.Host
| GesFin.Documentation.Scanner
| GesDoc.Service

## PrestiPro
| Nome | Test | Produzione | Percorso | Coda Rabbit | Deploy | Avvio |
| ---  | ---- | ---------- | -------- | ----------- | ------ | ----- | 
| GesFin.PrestiPro.Contact.Frontend
| GesFin.PrestiPro.Integration.Api
| GesFin.Integration.PrestiPro.Client
| GesFin.PrestiPro.Contact.Backend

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
| GesFin.Integration.Softeco.Cache
| GesFin.Integration.Softeco.Api

## Marketing
| Nome | Test | Produzione | Percorso | Coda Rabbit | Deploy | Avvio |
| ---  | ---- | ---------- | -------- | ----------- | ------ | ----- | 
| GesFin.Marketing.Integration
| GesFin.Marketing.Web

## Sales
| Nome | Test | Produzione | Percorso | Coda Rabbit | Deploy | Avvio |
| ---  | ---- | ---------- | -------- | ----------- | ------ | ----- | 
| GesFin.SalesManagement.Backend.Api
| GesFin.SalesManagement.Frontend
| GesFin.SalesManagement.Backend.Integration

## Portale BVS
| Nome | Test | Produzione | Percorso | Coda Rabbit | Deploy | Avvio |
| ---  | ---- | ---------- | -------- | ----------- | ------ | ----- | 
| Gesfin.Bank.Bvs
| Gesfin.Banks.BVS.Integration

## Portale BPM
| Nome | Test | Produzione | Percorso | Coda Rabbit | Deploy | Avvio |
| ---  | ---- | ---------- | -------- | ----------- | ------ | ----- | 
| Gesfin.Bank.Bpm
| Gesfin.Banks.BPM.Integration

## Altre 
| Nome | Test | Produzione | Percorso | Coda Rabbit | Deploy | Avvio |
| ---  | ---- | ---------- | -------- | ----------- | ------ | ----- | 
| GesFin.Professionisti
| GesFin.DocumentBuilder.Api
| Gesfin.CloudDocs
| Gesfin.Launcher
| GesFin.Consultants.Server
| GesFin.Business.Api
| GesFin.Settings.Api
| RobinHood.Flows
| Corralsnake.Api
| Rattlesnake.Backend
| Gesfin-Backoffice-Frontend
| Gesfin-Email-Api
| Gesfin-Security
| Rattlesnake.Frontend
| Runny.Server