## Infrastruttura
| Nome | Test | Produzione | Porta |
|------|------|------------|-------|
| MongoDB | 192.168.1.147 | 192.168.1.91, 192.168.1.132, 192.168.1.133 - Vedi [Configurazione istanze mongoDb](Infrastruttura_MongoDb) | 27100, 27200, 27300 |
| MongoDB Nuovo| TESTMONGO02.nsa.local | PRODMONGO04.nsa.local, PRODMONGO05.nsa.local | 27017 |
| SQL Server | TESTSQL01.nsa.local (192.168.1.176) | PRODSQL03.nsa.local (192.168.1.155), SRVGF1.nsa.local (192.168.1.131) (DB report) |  |
| Team City |  | [http://192.168.1.134/overview.html](http://192.168.1.134/overview.html) |  |
| Octopus Deploy Server |  | [http://192.168.1.134:8080/app#/](http://192.168.1.134:8080/app#/) |  |
| Octopus Deploy Cloud |  | [https://gruppo-nsa.octopus.app/app](https://gruppo-nsa.octopus.app/app) |  |
| RabbitMQ | [http://192.168.1.112:15672/](http://192.168.1.112:1567gesfin2/), [~~http://192.168.ge1.162:15672~~](http://192.168.1.162:15672), [http://192.168.1.174:15672](http://192.168.1.174:15672) | [http://192.168.1.104:15672](http://192.168.1.104:15672), [http://192.168.1.158:15672](http://192.168.1.158:15672) |  |

## Gesfin (repository: RobinHood)
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio) |
|------|------|------------|----------------------------------------------|
| RobinHood.Web | [http://192.168.1.178/](http://192.168.1.178/) | [http://192.168.1.106](http://192.168.1.106), [http://192.168.1.146](http://192.168.1.146) | IIS |
| RobinHood Load Balancer | | https://gesfinapp.grupponsa.com/ | url da utilizzare per passare tramite il load balancer che gestisce in automatico il collegamento al 106 o al 146 |
| CodicePlastico.RobinHood.ACL | 192.168.1.178 | 192.168.1.146 |  |
| CodicePlastico.RobinHood.ApiService | [http://192.168.1.178:8001](http://192.168.1.178:8001) | [http://192.168.1.106:8001](http://192.168.1.106:8001) |  |
| RobinHood.Evolution | 192.168.1.178 | 192.168.1.146 |  |
| RobinHood.G2Activations | 192.168.1.178 | 192.168.1.146 |  |
| RobinHood.Integration | 192.168.1.178 | 192.168.1.146 |  |
| RobinHood.Workflow | 192.168.1.178 | 192.168.1.106 |  |




## Gesdoc (repository: Gesfin.Documentation)
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio) |
|------|------|------------|----------------------------------------------|
| GesFin.Documentation | [http://192.168.1.162:3000](http://192.168.1.162:3000) | [http://192.168.1.158:3000](http://192.168.1.158:3000) | IIS |
| GesFin.Documentation.Integration | 192.168.1.162 | 192.168.1.158 |  |
| GesFin.Documentation.Integration.EMail | [http://192.168.1.162:8002](http://192.168.1.162:8002) | [http://prod-win-node02.nsa.local:8002](http://prod-win-node02.nsa.local:8002) (prima [http://192.168.1.158:8002](http://192.168.1.158:8002)) |  |
| GesFin.Documentation.DocumentProcessing.Host | [http://192.168.1.162:8005](http://192.168.1.162:8005) | [http://prod-win-node02.nsa.local:8005](http://prod-win-node02.nsa.local:8005) (prima [http://192.168.1.158:8005](http://192.168.1.158:8005)) |  |
| GesFin.Documentation.Scanner | 192.168.1.162 | 192.168.1.158 |  |
| GesFin.Documentation.CervedGateway | [http://192.168.1.162:8012](http://192.168.1.162:8012) | [http://192.168.1.158:8012](http://192.168.1.158:8012) |  |

## PrestiPro
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio) |
|------|------|------------|----------------------------------------------|
| GesFin.PrestiPro.Contact.Frontend | [http://192.168.1.162:4200](http://192.168.1.162:4200) | [http://192.168.1.106:4200](http://192.168.1.106:4200) | IIS - repository: GesFin.PrestiPro.Contact.Frontend |
| GesFin.PrestiPro.Integration.Api | [http://192.168.1.162:1919](http://192.168.1.162:1919) | [http://192.168.1.103:1919](http://192.168.1.103:1919) | repository: GesFin.Integration.PrestiPro |
| GesFin.Integration.PrestiPro.Client | 192.168.1.162 | 192.168.1.103 | repository: GesFin.Integration.PrestiPro |
| GesFin.PrestiPro.Contact.Backend | [http://192.168.1.162:1920](http://192.168.1.162:1920) | [http://192.168.1.103:1920](http://192.168.1.103:1920) | repository: GesFin.PrestiPro.Contact.Backend |

## Gesfin2 (repository: Gesfin2)
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio) |
|------|------|------------|----------------------------------------------|
| Gesfin2.Web | [http://192.168.1.147](http://192.168.1.147) | [http://192.168.1.137](http://192.168.1.137) |  |
| Gesfin2.Services | [http://192.168.1.147:8080](http://192.168.1.147:8080) | [http://192.168.1.137:8080](http://192.168.1.137:8080) |  |

## Softeco (repository: GesFin.Integration.Softeco)
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio) |
|------|------|------------|----------------------------------------------|
| GesFin.Integration.Softeco.Bridge | 192.168.1.162 | 192.168.1.158 |  |
| GesFin.Integration.Softeco.Cache | 192.168.1.162 | 192.168.1.158 |  |
| GesFin.Integration.Softeco.Api | [http://192.168.1.162:3030](http://192.168.1.162:3030) | [http://192.168.1.158:3030](http://192.168.1.158:3030) | IIS |

## Marketing (repository: GesFin.Marketing)
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio) |
|------|------|------------|----------------------------------------------|
| GesFin.Marketing.Integration | 192.168.1.162 | 192.168.1.158 |  |
| GesFin.Marketing.Web | [http://192.168.1.162:4000](http://192.168.1.162:4000) | [http://192.168.1.158:4000](http://192.168.1.158:4000) | IIS |

## Sales
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio) |
|------|------|------------|----------------------------------------------|
| GesFin.SalesManagement.Backend.Api | [http://192.168.1.162:8003](http://192.168.1.162:8003) | [http://192.168.1.158:8003](http://192.168.1.158:8003) | repository: GesFin.SalesManagement.Backend |
| GesFin.SalesManagement.Frontend | [http://192.168.1.162:3013](http://192.168.1.162:3013) | [http://192.168.1.158:3013](http://192.168.1.158:3013) | IIS, repository: GesFin.SalesManagement.Frontend |
| GesFin.SalesManagement.Backend.Integration | 192.168.1.162 | 192.168.1.158 | repository: GesFin.SalesManagement.Backend |

## Portale BVS (repository: GesFin.Bank.Bvs) --- **portale DISMESSO ad aprile 2022**
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio) |
|------|------|------------|----------------------------------------------|
| Gesfin.Bank.Bvs | [http://192.168.1.178:3000](http://192.168.1.178:3000) | [http://192.168.1.146:3000](http://192.168.1.146:3000) | IIS |

## Portale BPM (repository: GesFin.Bank.Bpm) --- **portale DISMESSO ad aprile 2022 (compresa rimozione lato rabbitmq)**
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio) |
|------|------|------------|----------------------------------------------|
| Gesfin.Bank.Bpm | [http://192.168.1.178:8080](http://192.168.1.178:8080) | [https://sviluppo.bpmnsa.it](https://sviluppo.bpmnsa.it), (192.168.1.146) | IIS |
| Gesfin.Banks.BPM.Integration | 192.168.1.178 | 192.168.1.146 |  |

## Altro
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio) |
|------|------|------------|----------------------------------------------|
| GesFin.DocumentBuilder.Api | [http://192.168.1.162:9010](http://192.168.1.162:9010) | [http://192.168.1.158:9010](http://192.168.1.158:9010) | repository: GesFin.DocumentBuilder.Api |
| GesFin.Settings.Api | [http://192.168.1.178:9000](http://192.168.1.178:9000) | [http://192.168.1.106:9001](http://192.168.1.106:9001) | repository: GesFin.Api |
| GesFin.Business.Api | [http://192.168.1.178:9001](http://192.168.1.178:9001) | [http://192.168.1.106:9001](http://192.168.1.106:9001) | repository: GesFin.Api |
| Gesfin-Email-Api | [http://192.168.1.182:9003](http://192.168.1.182:9003) | [http://192.168.1.103:9003](http://192.168.1.103:9003) | repository: GesFin.Email |
| Gesfin-Backoffice-Frontend | [http://192.168.1.182:3000](http://192.168.1.182:3000) | [http://192.168.1.103:3000](http://192.168.1.103:3000) | Applicativo ufficio analisi - repository: GesFin.BackOffice.Frontend |
| GesFin.Consultants.Server | 192.168.1.162 | 192.168.1.158 | Servizio windows - repository: GesFin.Consultants **NOTA** a maggio 2020 abbiamo dovuto rimuovere un progetto da Octopus, poichè è stata "rivalutata" la nostra licenza e il numero massimo di progetti gestibili è 5, mentre noi ne avevamo sei. Abbiamo deciso di "sacrificare" il progetto "Gesfin.Consultants", in quanto è un progetto su cui interveniamo raramente. Quindi ricordarsi che per effettuare deploy di modifiche a questo repo è necessario intervenire manualmente! |
| Chiron | 192.168.1.111 | 192.168.117 |  |
| Eris | 192.168.1.111 | 192.168.117 |  |
| Anaconda.Frontend | [Test PEF (192.168.1.111)](https://test.anaconda.nsa.local/) - [Demo PEF Ingenii (192.168.1.117)](https://demo-pef-ingenii.nsaservizi.com/) | [https://report.nsaservizi.com/](https://report.nsaservizi.com/) |  |
| Anaconda.Backend | 192.168.1.111 | Non ancora presente in ambiente di produzione |  |
| Jupiter |  |  |  |
| Hayabusa |  |  | Gestisce l'integrazione con il servizio Ermes di Sefin per il recupero dei dati di **Centrale Rischi** |
| Neptune | [http://test.neptune.nsa.local](http://test.neptune.nsa.local) | [http://neptune.nsa.local](http://neptune.nsa.local) (192.168.1.92) | repository: neptune - swagger: /swagger/index.html |
| KingCobra.Frontend | [http://test.kingcobra.nsa.local/](http://test.kingcobra.nsa.local/) |  |  |
| KingCobra.Backend | 192.168.1.111 |  |  |
| Taipan (Portale 25K) | [https://test.taipan.nsa.local/](https://test.taipan.nsa.local/) (192.168.1.111) | [https://bvs.nsaservizi.com/](https://bvs.nsaservizi.com/) (192.168.1.117) |  |
| Runny.Server |  | [http://192.168.1.137:10016](http://192.168.1.137:10016) | IIS |
| GesFin.Professionisti (in uso?) | [http://192.168.1.162:9000](http://192.168.1.162:9000) |  | IIS |
| Gesfin.CloudDocs (in uso?) | [http://192.168.1.178:8080](http://192.168.1.178:8080) |  | IIS |
| Gesfin.Launcher (in uso?) | [http://192.168.1.178:1000](http://192.168.1.178:1000) |  | IIS |
| Gesfin-Security (in uso?) | 192.168.1.182 |  |  |
| RobinHood.Flows (in uso?) | 192.168.1.178 |  |  |
| GesDoc (in uso?) | [http://192.168.1.162:10016](http://192.168.1.162:10016) | 192.168.1.158 | IIS |
| GesDoc.Service (in uso ?) | 192.168.1.162 | 192.168.1.158 |  |
| Catalina | [http://test.catalina.nsa.local](http://test.catalina.nsa.local) | [http://catalina.nsa.local](http://catalina.nsa.local) | Il progetto gestisce l'anagrafica delle finalità e la configurazione delle finalità pre-delibera, post-delibera e contratto associate ad un fascicolo. |
| Orion | https://test.orion.nsa.local (192.168.1.111) | [https://orion.nsa.local](https://orion.nsa.local) (192.168.1.117) |  |
| Turtle | https://test.turtle.nsa.local (192.168.1.111) | |  |

## GesfinTECH
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio) |
|------|------|------------|----------------------------------------------|
| Boa.Frontend | [https://test.boa.nsa.local](https://test.boa.nsa.local) (192.168.1.111) [demo.gesfintech.com](https://demo.gesfintech.com/) (192.168.1.117) | [https://clienti.nsaservizi.com](https://clienti.nsaservizi.com) [https://lavalsabbina.gesfintech.com](https://lavalsabbina.gesfintech.com) [https://popso.nsaservizi.gesfintech.com](https://popso.nsaservizi.gesfintech.com) [ https://bancodesio.gesfintech.com](https://bancodesio.gesfintech.com)    (192.168.1.117) | Lo stesso container docker di frontend viene utilizzato sia per il portale clienti sia per i portali banca. Il servizio `boa_frontend` è relativo al portale _clienti_, il servizio `boa-bvs_frontend` è relativo al portale _lavalsabbina_, il servizio `boa-popsondrio_frontend` è relativo al portale _pop sondrio_ ed il servizio `boa-desio_frontend` al portale di Banco Desio. In ambiente di produzione sono presenti quattro stack: `boa` per i _clienti_, `boa-bvs` per _lavalsabbina_, `boa-popsondrio` per _popsondrio_,  `boa-desio` per _banco desio_ e `boa-demo` per la versione demo di GesfinTECH banche. In ambiente di test è presente solo lo stack `boa`. |
| Boa.Backend | 192.168.1.111 | 192.168.117 | Lo stesso container docker di backend viene utilizzato sia per il portale clienti sia per i portali banca. Il servizio `boa_backend` è relativo al portale _clienti_, il servizio `boa-bvs_backend` è relativo al portale _lavalsabbina_, il servizio `boa-popsondrio_backend` è relativo al portale _pop sondrio_ ed il servizio `boa-desio_backend` è relativo al portale _desio). In ambiente di produzione sono presenti quattro stack: `boa` per i _clienti_, `boa-bvs` per _lavalsabbina_, `boa-popsondrio` per _pop sondrio, `boa-desio` per _banco desio_ e `boa-demo` per la versione demo di GesfinTECH banche (non prevede sincronizzazioni in ingresso per garantire la presenza di soli dati "anonimi" e punta a db, rabbit e altri applicativi di test..è deployata sul server di produzione, perchè deve essere esposta all'esterno). In ambiente di test è presente solo lo stack `boa`. |

## Ammissibilità
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio) |
|------|------|------------|----------------------------------------------|
| Corralsnake.Api | [http://192.168.1.182:8005](http://192.168.1.182:8005) | [http://192.168.1.103:8005](http://192.168.1.103:8005) |  |
| Greensnake | 192.168.1.182 | 192.168.1.103 |  |
| Rattlesnake.Backend | [http://192.168.1.182:8004](http://192.168.1.182:8004) | [http://192.168.1.103:8004](http://192.168.1.103:8004) |  |
| Rattlesnake.Frontend | [http://192.168.1.182:8006](http://192.168.1.182:8006) | [http://192.168.1.103:8006](http://192.168.1.103:8006) |  |

## Gesfin 3 ([Bos.IO](https://github.com/CodicePlastico/Bos.IO))
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio) |
|------|------|------------|----------------------------------------------|
| Bos.IO.Host.Service.Caronte | 192.168.1.162 | 192.168.1.158 |  |
| Bos.IO.Host.Service.Denormalizer | 192.168.1.162 | 192.168.1.158 |  |
| Bos.IO.Host.Service.LongProcessRunner | 192.168.1.162 | 192.168.1.158 |  |
| Bos.IO.Host.Service.ProcessRunner | 192.168.1.162 | 192.168.1.158 |  |
| Bos.Io.Host.IIS | [http://192.168.1.162:8080](http://192.168.1.162:8080) | 192.168.1.158 |  |
| Bos.Io.Host.Web | [http://192.168.1.162:80](http://192.168.1.162) | 192.168.1.158 |  |

## Nuovo applicativo consulenti
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio) |
|------|------|------------|----------------------------------------------|
| Caiman (frontend + backend) | [https://test.caiman.nsa.local](https://test.caiman.nsa.local) | [https://consulenti.nsaservizi.com](https://consulenti.nsaservizi.com) |  |

## Altri servizi
| Nome | Test | Produzione | Altro (Percorso, Coda Rabbit, Deploy, Avvio) |
|------|------|------------|----------------------------------------------|
| Moon | [http://test.moon.nsa.local](http://test.moon.nsa.local) | [http://moon.nsa.local](http://moon.nsa.local) | vedi swagger per documentazione |
| Vega | [http://test.vega.nsa.local](http://test.vega.nsa.local) | [http://vega.nsa.local](http://vega.nsa.local) | vedi swagger per documentazione |
| Mercury | [http://test.mercury.nsa.local](http://test.mercury.nsa.local) | [http://mercury.nsa.local](http://mercury.nsa.local) | vedi swagger per documentazione |
| Pioneer | [http://test.pioneer.nsa.local](http://test.pioneer.nsa.local) | [http://pioneer.nsa.local](http://pioneer.nsa.local) | vedi swagger per documentazione |
| Arcturus | [http://test.arcturus.nsa.local](http://test.arcturus.nsa.local) | [http://arcturus.nsa.local](http://arcturus.nsa.local) | vedi swagger per documentazione |
| Deneb | [http://test.deneb.nsa.local](http://test.deneb.nsa.local) | [http://deneb.nsa.local](http://deneb.nsa.local) | vedi swagger per documentazione |
| Cassiopea | [http://test.cassiopea.nsa.local](http://test.cassiopea.nsa.local) | [http://cassiopea.nsa.local](http://cassiopea.nsa.local) | vedi swagger per documentazione (solo via http) |

