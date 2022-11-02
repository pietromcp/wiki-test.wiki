Come soluzione alla [issue di tech #112](https://github.com/CodicePlastico/tech/issues/112) è stata realizzata un'applicazione console `App.exe`, il cui codice sorgente è disponibile nel repository [ApplicationStarter](https://github.com/CodicePlastico/ApplicationStarter) di CodicePlastico.

![image](https://user-images.githubusercontent.com/97305465/189589888-172b30b1-1012-416a-9495-7101214e6c62.png)

# App.exe
`App.exe` è un'applicazione console che permette di installare le applicazioni NSA come **operazioni pianificate** (vedi [Task Scheduler di Windows](https://docs.microsoft.com/en-us/dynamics365/business-central/dev-itpro/developer/devenv-task-scheduler)) in modo che vengano riavviate automaticamente quando:
 - terminano inavvertitamente a causa di un crash;
 - la macchina in cui sono ospitate viene riavviata per manutenzione. L'applicazione partirà al riavvio della macchina, quindi non è necessario fare il login al desktop con un utente Windows.

Inoltre, `App.exe` permette di arrestare/riavviare le applicazioni NSA manualmente tramite riga di comando, in caso ci sia una nuova versione da rilasciare. Ogni eventuale riavvio, manuale o automatico, viene notificato su Slack nei canali `nsa-alert-test` e `nsa-alert-prod`.

![image](https://user-images.githubusercontent.com/97305465/189717173-ebef3aa9-60c3-48c7-9bab-d80c49b57dc1.png)

Infine, `App.exe` si occupa di salvare l'output console delle applicazioni NSA su file log e di ruotarlo giornalmente.

## Percorsi
L'applicazione `App.exe` si trova nei seguenti questi percorsi sulle macchine Windows.

| Macchina | Ambiente | Directory in cui si trova Service |
| -- | -- | -- |
| 192.168.1.162 (TEST-WIN-NODE02) | Test | E:\services\ApplicationStarter |
| 192.168.1.178 (SRVGF1-TEST) | Test | E:\Services\ApplicationStarter |

Nelle suddette directory abbiamo:
- La sottodirectory `Log` in cui si trovano i file di log delle varie applicazioni NSA;
- La sottodirectory `Apps` in cui si trovano le configurazioni delle varie applicazioni NSA avviate automaticamente;
- Il file `App.exe` eseguibile da riga di comando;
- Il file `App.exe.config` che contiene i seguenti parametri di configurazione:
   - `TaskSchedulerFolder` è il nome della cartella del Task Scheduler in cui vengono create le operazioni pianificate;
   - `RestartDelay` è il tempo di attesa prima di riavvio in caso di crash dell'applicazione NSA (default 5 secondi);
   - `HistoryInDays` indica quanti eventi mostrare nell'output del sottocomando `history` (vedi sezione "Sottocomandi");
   - `MutexPrefix` è il prefisso da usare per il nome del [mutex globale](https://docs.microsoft.com/en-us/dotnet/api/system.threading.mutex?view=net-6.0) che impedisce l'avviarsi di molteplici istanze dell'applicazione;
   - `SlackWebhook` è l'URL al quale inviare i messaggi di notifica.

## Configurazione delle applicazioni NSA
All'interno della sottodirectory `Apps` si trova un file di configurazione XML per ogni applicazione NSA. Creare il file XML è il primo passo affinché un'applicazione possa essere avviata automaticamente da `App.exe`.

![image](https://user-images.githubusercontent.com/97305465/189588775-1ef59b48-8a4d-48ae-9b06-e872d8bfcc14.png)

Il nome di ogni file XML (eccetto l'estensione .xml) viene usato come nome dell'operazione pianificata.
Ecco il contenuto di uno dei file XML:
```
<?xml version="1.0" encoding="utf-8" ?>
<Service
	ExecutablePath="E:\Services\CodicePlastico.RobinHood.ApiService\CodicePlastico.RobinHood.ApiApp.exe"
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

![image](https://user-images.githubusercontent.com/97305465/189717983-331a8b1c-3fed-4b38-afc3-5f9a1941a8f9.png)

## Sottocomandi di App.exe

Lanciando `App.exe` (o semplicemente `App`) da un *prompt dei comandi*, si vedrà il seguente output, che elenca i sottocomandi disponibili.
```
E:\Services\ApplicationStarter>App
USAGE:

App status             Prints the status of all apps
    status <AppName>   Prints the status of a specific app
    install <AppName>  Installs or updates an app in the task scheduler
    remove <AppName>   Removes an app from the task scheduler
    start <AppName>    Starts an app if not already started
    restart <AppName>  Restarts an app, stopping it first if it was already started
    stop <AppName>     Stops an app if not already stopped
    enable <AppName>   Enables an app so it will start at Windows boot
    disable <AppName>  Disables an app so it won't start at Windows boot
    history <AppName>  Prints the last 7 days of events for this app
    tail <AppName>     Prints the tail of the app log

<AppName> can be a case-insensitive substring matching one app name only.
```

Per i sottocomandi che accettano un `AppName` deve essere fornito il nome dell'applicazione, cioè il nome del file XML (esclusa l'estensione .xml), ad esempio:
```
App status CodicePlastico.RobinHood.ApiService
```
Per semplicità, può essere indicata solo una porzione del nome dell'applicazione, purché non vi sia ambiguità tra i nomi. Ad esempio:
```
App status ApiService
```
o anche
```
App status ApiSer
```

## Visualizzare lo status delle applicazioni
Uno dei sottocomandi più utili è `status` perché elenca lo stato attuale di tutte le applicazioni configurate come file XML nella sottodirectory `Apps`.
```
E:\Services\ApplicationStarter>App status
┌─────────────┬───────────────────────────────────────────────────────────────┐
│ STATUS      │ APP NAME                                                      │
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
E:\Services\ApplicationStarter>App status CodicePlastico.RobinHood.ApiService
Service CodicePlastico.RobinHood.ApiService is running.
```

## Installare un'applicazione
Installare un'applicazione è necessario affinché venga eseguita automaticamente. Consiste nel creare un'operazione pianificata a partire dalla configurazione del file XML che si trova nella sottodirectory `Apps`.
Per farlo, aprire un prompt dei comandi **con privilegi di amministratore** ed eseguire il sottocomando `install`.
```
E:\Services\ApplicationStarter>App install ApiService
Installed. Service CodicePlastico.RobinHood.ApiService is stopped.
```
A seguito dell'installazione, viene indicato che l'applicazione è ferma e che sarà necessario avviarla con il sottocomando `start`.

Se si modifca il file XML dopo aver installato l'applicazione, sarà necessario rieseguire il sottocomando `install`.
- Arrestare l'applicazione con `App stop Nome`;
- Reinstallarla con `App install Nome`.

## Avviare o arrestare un'applicazione (es. in caso si debba fare un rilascio)

Quando va fatto il rilascio di una nuova versione di un'applicazione, occorre innanzitutto arrestare un'applicazione, così che i suoi file siano sovrascrivibili. Perciò, per prima cosa, assicurarsi che l'applicazione sia arrestata con il sottocomando `stop`.
Aprire un prompt dei comandi (non sono necessari i privilegi di amministrazione) e digitare:
```
App stop NomeApp
```
Poi eseguire il rilascio sovrascrivendo i file dell'applicazione in questione e infine riavviarla.
```
App start NomeApp
```
Nel caso in cui si voglia semplicemente riavviare un'applicazione in esecuzione ma che non sta rispondendo, lo si può fare con un singolo comando:
```
App restart NomeApp
```

## Disabilitare e riabilitare un'applicazione
Se si vuole evitare che un'applicazione venga avviata al riavvio della macchina:
- Arrestarla con `App stop NomeApp`;
- Disabilitarla con `App disable NomeApp`.

In seguito, se si vuole che venga riavviata al riavvio della macchina:
- Riabilitarla con `App enable NomeApp`;
- Avviarla con `App start NomeApp`.

## Rimuovere un'applicazione

Nel caso in cui un'applicazione venga dismessa:
- Arrestarla con `App stop NomeApp`;
- Rimuoverla dalle operazioni pianificate con `App remove NomeApp`;
- Eliminare il suo file XML di configurazione (o rinominarlo in .xml.old) dalla sottodirectory `Apps` del percorso in cui si trova `App.exe`;

## Visualizzare i log dell'applicazione
I log sono salvati nella sottodirectory `Logs` del percorso in cui si trova `App.exe`. Tuttavia, è anche possibile visualizzare l'output prodotto in tempo reale dall'applicazione usando il sottocomando `tail`:
```
App tail NomeApp
```
Nel caso in cui l'applicazione producesse molto output, è anche possibile filtrarlo usando il comando di Windows [findstr](https://docs.microsoft.com/en-us/windows-server/administration/windows-commands/findstr).
```
App tail NomeApp | findstr Err
```

## Visualizzare lo storico degli avvii e degli arresti dell'applicazione
Con il sottocomando `history` è possibile visualizzare gli eventi recenti che riguardando l'operazione pianificata, come riavii o errori nell'esecuzione:

```
App history NomeApp
```
Il numero di eventi visualizzati è regolato dall'impostazione `HistoryInDays` che si trova nel file `App.exe.config`.

Gli stessi eventi sono anche visualizzabili dalla UI del [Task Scheduler di Windows](https://docs.microsoft.com/en-us/dynamics365/business-central/dev-itpro/developer/devenv-task-scheduler), entrando nei dettagli dell'operazione pianificata. Le operazioni pianificate si trovano in una sottocartella indicata dal parametro di configurazione `TaskSchedulerFolder` nel file `App.exe.config`.

<img width="468" alt="image" src="https://user-images.githubusercontent.com/97305465/189336828-ceec65d9-1a01-4772-ba34-94d0488d3273.png">

## Aggiornamento di App.exe
Nel caso in cui si voglia aggiornare l'applicazione `App.exe` in sé, bisognerà arrestare tutte le applicazioni, aggiornare il file `App.exe`, e riavviare tutti i servizi.

L'eseguibile lo si può ottenere come artefatto entrando in una _Run_ dalla sezione `Actions` del repository `ApplicationStarter`.

<img width="688" alt="image" src="https://user-images.githubusercontent.com/97305465/189589299-8e477c1d-98ce-4f81-b618-6d519e1a0726.png">
