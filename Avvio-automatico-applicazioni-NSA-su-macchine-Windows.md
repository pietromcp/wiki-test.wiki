Come soluzione alla [issue di tech #112](https://github.com/CodicePlastico/tech/issues/112) è stata realizzata un'applicazione console `Service.exe`, il cui codice sorgente è disponibile nel repository [ServiceTaskScheduler](https://github.com/CodicePlastico/ServiceTaskScheduler) di CodicePlastico.

![image](https://user-images.githubusercontent.com/97305465/189349060-e2cec3fa-5f8e-46e8-b9ec-9134473f09c8.png)


# Service.exe
`Service.exe` è un'applicazione console che permette di installare le applicazioni NSA come **operazioni pianificate** (vedi [Task Scheduler di Windows](https://docs.microsoft.com/en-us/dynamics365/business-central/dev-itpro/developer/devenv-task-scheduler)) in modo che vengano riavviate automaticamente quando:
 - terminano inavvertitamente a causa di un crash;
 - la macchina in cui sono ospitate viene riavviata per manutenzione. L'applicazione partirà al riavvio della macchina, quindi non è necessario fare il login al desktop con un utente Windows;

Inoltre, `Service.exe` permette di arrestare/riavviare le applicazioni NSA manualmente tramite riga di comando. Utile quando deve essere rilasciata una nuova versione. Ogni eventuale riavvio, manuale o automatico, viene notificato su Slack nei canali `nsa-alert-test` e `nsa-alert-prod`.

![image](https://user-images.githubusercontent.com/97305465/189287391-fdcfe49b-e449-4b6d-8d4f-07848384c60b.png)

Infine, `Service.exe` si occupa di salvare l'output console delle applicazioni NSA su file log e di ruotarlo giornalmente.

## Percorsi
L'applicazione `Service.exe` si trova nei seguenti questi percorsi sulle macchine Windows.

| Macchina | Ambiente | Directory in cui si trova Service |
| -- | -- | -- |
| 192.168.1.162 (TEST-WIN-NODE02) | Test | E:\services\Service |
| 192.168.1.178 (SRVGF1-TEST) | Test | E:\Services\Service |

Nelle suddette directory abbiamo:
- La sottodirectory `Log` in cui si trovano i file di log delle varie applicazioni NSA;
- La sottodirectory `Services` in cui si trovano le configurazioni delle varie applicazioni NSA avviate automaticamente;
- Il file `Service.exe` eseguibile da riga di comando;
- Il file `Service.exe.config` che contiene i seguenti parametri di configurazione:
   - `ServiceFolder` è il nome della cartella del Task Scheduler in cui vengono create le operazioni pianificate;
   - `RestartDelay` è il tempo di attesa prima di riavvio in caso di crash dell'applicazione NSA (default 5 secondi);
   - `HistoryInDays` indica quanti eventi mostrare nell'output del sottocomando `history` (vedi sezione "Sottocomandi");
   - `MutexPrefix` è il prefisso da usare per il nome del [mutex globale](https://docs.microsoft.com/en-us/dotnet/api/system.threading.mutex?view=net-6.0) che impedisce l'avviarsi di molteplici istanze dell'applicazione;
   - `SlackWebhook` è l'URL al quale inviare i messaggi slack di  


## Configurazione delle applicazioni NSA
All'interno della sottodirectory `Services` si trova un file di configurazione XML per ogni applicazione NSA. Creare il file XML è il primo passo affinché un'applicazione possa essere avviata automaticamente da `Service.exe`.

![image](https://user-images.githubusercontent.com/97305465/189288231-8c47976f-497f-4ced-8198-e08a71fba0b9.png)

Il nome di ogni file XML (eccetto l'estensione .xml) viene usato come nome dell'operazione pianificata.
Ecco il contenuto di uno dei file XML:
```
<?xml version="1.0" encoding="utf-8" ?>
<Service
	ExecutablePath="E:\Services\CodicePlastico.RobinHood.ApiService\CodicePlastico.RobinHood.ApiService.exe"
	ExecutableArguments=""
	RunAsUser="admincp"
	RunElevated="true"
	ForceKillIfNecessary="true"
	DependsOn=""
	LogFolder="E:\Services\Service\Logs\CodicePlastico.RobinHood.ApiService\log.txt"
	LogFileRetentionInDays="7" />
```

Il file contiene i seguenti attributi configurabili:
- `ExecutablePath` è il percorso assoluto al file eseguibile dell'applicazione NSA;
- `ExecutableArguments` sono gli eventuali argomenti da passare all'eseguibile;
- `RunAsUser` è il nome dell'utente Windows con cui lanciare l'eseguibile. La password verrà richiesta da riga di comando quando si installa il servizio (vedi sezione "SottoComandi");
- `RunElevated` un valore `true` indica che l'applicazione deve essere avviata con privilegi elevati;
- `ForeKillIfNecessary` un valore `true` indica che l'applicazione deve essere arrestata forzatamente nel caso in cui non risponda al segnale di termine;
- `DependsOn` è il nome di un altra applicazione da cui dipende (cioè il nome di un altro file XML, eccetto l'estensione .xml). Se viene impostato, l'applicazione verrà avviata solo quando l'altra applicazione è in esecuzione. Questo permette di avviare le applicazioni NSA con un ordine preciso;
- `LogFolder` è il percorso assoluto al file di configurazione in cui verrà scritto l'output console dell'applicazione NSA. Se lasciato vuoto, non verrà prodotto alcun log;
- `LogFileRetentionInDays` indica il numero di giorni trascorsi i quali un file di log verrà eliminato. I file di log vengono ruotati giornalmente.

![image](https://user-images.githubusercontent.com/97305465/189289511-4af423f5-d548-46a8-b548-27df5fbbe8f5.png)

## Sottocomandi di Service.exe

Lanciando `Service.exe` (o semplicemente Service) da un *prompt dei comandi* (non PowerShell), si vedrà il seguente output, che elenca i sottocomandi disponibili.
```
E:\Services\Service>Service
USAGE

Service  status                 Prints the status of all services
         status <ServiceName>   Prints the status of a specific service
         install <ServiceName>  Installs or updates the definition of a service
         remove <ServiceName>   Removes a service
         start <ServiceName>    Starts a service if not already started
         restart <ServiceName>  Restarts a service, stopping it first if it was already running
         stop <ServiceName>     Stops a service if not already stopped
         enable <ServiceName>   Enables a service so it will run at startup
         disable <ServiceName>  Disable a service so it won't run at startup
         history <ServiceName>  Prints the last 7 days of events for this service
         tail <ServiceName>     Prints the tail of the service log
```

Per i comandi che accettano un `ServiceName` deve essere fornito il nome dell'applicazione, cioè il nome del file XML (esclusa l'estensione .xml), cioè ad esempio:
```
Service status CodicePlastico.RobinHood.ApiService
```
Per semplicità, può essere indica solo una porzione del nome dell'applicazione, purché non vi sia ambiguità tra i nomi. Ad esempio:
```
Service status ApiService
```
o anche
```
Service status ApiSer
```



## Visualizzare lo status delle applicazioni
Uno dei sottocomandi più utili è `status` perché elenca lo stato attuale di tutte le applicazioni configurate come file XML nella sottodirectory `Services`.
```
E:\Services\Service>service status
┌─────────────┬───────────────────────────────────────────────────────────────┐
│ STATUS      │ SERVICE NAME                                                  │
├─────────────┼───────────────────────────────────────────────────────────────┤
│ running     │ CodicePlastico.RobinHood.ACL                                  │
│ running     │ CodicePlastico.RobinHood.ApiService                           │
│ missing     │ CodicePlastico.RobinHood.EvolutionRunner                      │
│ missing     │ CodicePlastico.RobinHood.G2Activations                        │
│ missing     │ CodicePlastico.RobinHood.Integration                          │
│ missing     │ CodicePlastico.RobinHood.WorkflowRunner                       │
│ missing     │ GesFin.Business.Api                                           │
│ missing     │ GesFin.Settings.Api                                           │
└─────────────┴───────────────────────────────────────────────────────────────┘
```
Lo stato delle applicazioni può essere uno dei seguenti:
- Se è stata già installata come operazione pianificata:
  - `stopped` non è in esecuzione ma verrà eseguita al riavvio della macchina;
  - `running` è in esecuzione e verrà eseguita anche al riavvio della macchina;
  - `disabled` è stata disabilitata e non verrà eseguita al riavvio della macchina;
- Altrimenti:
  - `missing` indica che non è stata ancora installata come operazione pianificata;
  - `error` indica che il file di configurazione XML non è valido o punta a un eseguibile inesistente.

Il sottocomando `status` accetta anche il nome di un'applicazione, nel caso si voglia visualizzare solo il suo stato specifico.
```
E:\Services\Service>Service status CodicePlastico.RobinHood.ApiService
Service CodicePlastico.RobinHood.ApiService is running.
```

## Installare un'applicazione
Installare un'applicazione è il primo passo da compiere affinché venga eseguita automaticamente. Consiste nel creare un'operazione pianificata a partire dalla configurazione del file XML che si trova nella sottodirectory `Services`.
Per farlo, aprire un prompt dei comandi **con privilegi di amministratore** ed eseguire il sottocomando `install`.
```
E:\Services\Service>Service install ApiService
Installed. Service CodicePlastico.RobinHood.ApiService is stopped.
```
A seguito dell'installazione, viene indicato che l'applicazione è ferma e che sarà necessario avviarla con il sottocomando `start`.

Se si modifca il file XML dopo aver installato l'applicazione, sarà necessario rieseguire il sottocomando `install`.
- Arrestare l'applicazione con `Service stop Nome`;
- Reinstallarla con `Service install Nome`.

## Avviare o arrestare un'applicazione (es. in caso si debba fare un rilascio)

Quando va fatto il rilascio di una nuova versione di un'applicazione, occorre innanzitutto arrestare un'applicazione, così che i suoi file siano sovrascrivibili. Perciò, per prima cosa, assicurarsi che l'applicazione sia arrestata con il sottocomando `stop`.
Aprire un prompt dei comandi (non sono necessari i privilegi di amministrazione) e digitare:
```
Service stop Nome
```
Poi eseguire il rilascio sovrascrivendo i file dell'applicazione in questione e infine riavviarla.
```
Service start Nome
```
Nel caso in cui si voglia semplicemente riavviare un'applicazione in esecuzione ma che non sta rispondendo, lo si può fare con un singolo comando:
```
Service restart Nome
```

## Disabilitare e riabilitare un'applicazione
Se si vuole evitare che un'applicazione venga avviata al riavvio della macchina:
- Arrestarla con `Service stop Nome`;
- Disabilitarla con `Service disable Nome`.

In seguito, se si vuole che venga riavviata al riavvio della macchina:
- Riabilitarla con `Service enable Nome`;
- Avviarla con `Service start Nome`.

## Rimuovere un'applicazione

Nel caso in cui un'applicazione venga dismessa:
- Arrestarla con `Service stop ApiService`;
- Rimuoverla dalle operazioni pianificate con `Service remove ApiService`;
- Eliminare il suo file XML di configurazione (o rinominarlo in .xml.old) dalla sottodirectory `Services` del percorso in cui si trova `Service.exe`;

## Visualizzare i log dell'applicazione
I log sono salvati nella sottodirectory `Logs` del percorso in cui si trova `Service.exe`. Tuttavia, è anche possibile visualizzare l'output prodotto in tempo reale dall'applicazione usando il sottocomando `tail`:
```
Service tail Nome
```
Nel caso in cui l'applicazione producesse molto output, è anche possibile filtrarlo usando il comando di Windows [findstr](https://docs.microsoft.com/en-us/windows-server/administration/windows-commands/findstr).
```
Service tail Nome | findstr Err
```

## Visualizzare lo storico degli avvii e degli arresti dell'applicazione
Con il sottocomando `history` è possibile visualizzare gli eventi recenti che riguardando l'operazione pianificata, come riavii o errori nell'esecuzione:

```
Service history Nome
```
Il numero di eventi visualizzati è regolato dall'impostazione `HistoryInDays` che si trova nel file `Service.exe.config`.

Gli stessi eventi sono anche visualizzabili dalla UI del [Task Scheduler di Windows](https://docs.microsoft.com/en-us/dynamics365/business-central/dev-itpro/developer/devenv-task-scheduler), entrando nei dettagli dell'operazione pianificata.

<img width="468" alt="image" src="https://user-images.githubusercontent.com/97305465/189336828-ceec65d9-1a01-4772-ba34-94d0488d3273.png">
