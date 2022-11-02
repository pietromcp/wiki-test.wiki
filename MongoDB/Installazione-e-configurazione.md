**Versione 4.2.6**

*Installazione*

*  scaricare il [pacchetto di installazione](https://fastdl.mongodb.org/win32/mongodb-win32-x86_64-2012plus-4.2.6-signed.msi)
*  posizionarsi nella directory `Downloads` (o nella directory destinazione del download precedente)
*  eseguire il comando: `msiexec.exe /l*v mdbinstall.log  /qb /i mongodb-win32-x86_64-2012plus-4.2.6-signed.msi INSTALLLOCATION="C:\Program Files\MongoDB\4.2.6" SHOULD_INSTALL_COMPASS="0" ADDLOCAL="ServerNoService,Client,Router,MonitoringTools,ImportExportTools,MiscellaneousTools"` da un prompt con privilegi amministrativi
*  aggiungere `C:\Program Files\MongoDB\4.2.6\bin` alla variabile d'ambiente `PATH`

*Configurazione generale*

*  creare, se non gia' presente, la directory `mongodb` sul disco `D`
*  creare una directory con il nome `default` nel caso in cui verra' configurata l'istanza standard (standalone o ReplicaSet) del server o `arbiter` in caso in cui si stia configurando un'istanza di un arbitro di un ReplicaSet
*  all'interno della directory appena creata creare due uteriori directory: `data` e `log`

*Configurazione istanza standalone (test)*

* creare un documento `mongod.config` nella directory _root_ dell'istanza con il seguent contenuto

```
systemLog:
   destination: file
   path: D:\mongodb\default\log\mongod.log
storage:
   dbPath: D:\mongodb\default\data
   directoryPerDB: true
net:
   bindIpAll: true
   port: 27017
processManagement:
   windowsService:
      serviceName: MongoDB
      displayName: MongoDB
      description: MongoDB server
```

*Configurazione istanza ReplicaSet (prod)*

* creare un documento `mongod.config` nella directory _root_ dell'istanza (`default` o `arbiter`) configurando opportunamente i parametri:
  *  systemLog/path (`D:\mongodb\default\log\mongod.log` per istanza `default` o `D:\mongodb\arbiter\log\mongod.log` per istanza `arbiter`)
  *  storage/dbPath (`D:\mongodb\default\data` per istanza `default` o `D:\mongodb\arbiter\data` per istanza `arbiter`)
  *  net/port (`27017` per istanza `default` o `27018` per istanza `arbiter`)
  *  replication/replSetName
  *  processManagement/windowsService (`MongoDB` per istanza `default` o `MongoDB-arb` per istanza `arbiter`)

```
systemLog:
   destination: file
   path: D:\mongodb\default\log\mongod.log
storage:
   dbPath: D:\mongodb\default\data
   directoryPerDB: true
net:
   bindIpAll: true
   port: 27017
replication:
   replSetName: everest
processManagement:
   windowsService:
      serviceName: MongoDB
      displayName: MongoDB
      description: MongoDB server
```

Una volta configurato il file `mongod.config` eseguire il comando: 
*  `mongod --config D:\mongod\default\mongod.config --install` e successivamente `net start MongoDB` per  installare e configurare l'istanza di `default`
*  `mongod --config D:\mongod\arbiter\mongod.config --install` e successivamente `net start MongoDB-arb` per  installare e configurare l'istanza `arbiter`

Una volta avviati i tre servizi:
*  due su una VM (`default` e `arbiter`)
*  uno su un'altra VM (`default`)

procedere all'inizializzazione della replica come descritto [qui](https://docs.mongodb.com/manual/tutorial/deploy-replica-set/), impostando la `priority` del nodo con che contiene sia `default` sia `arbiter` in modo che venga selezionato come `PRIMARY`.

NOTA: aprire le opportune porte (`27017` e `27018` o solamente `27017`) sul firewall per abilitare la comunicazione tra le VM


