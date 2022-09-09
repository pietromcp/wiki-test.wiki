# Perché avvio automatico
Le seguenti applicazioni sono avviate automaticamente:

# Service
`Service.exe` è un'applicazione console che permette di installare le applicazioni NSA come **operazioni pianificate** (vedi [`Task Scheduler di Windows`](https://docs.microsoft.com/en-us/dynamics365/business-central/dev-itpro/developer/devenv-task-scheduler)) in modo che vengano riavviate automaticamente quando:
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
All'interno della sottodirectory `Services` si trova un file di configurazione XML per ogni applicazione NSA.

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

Come si vede, il file contiene i seguenti attributi:
- `ExecutablePath` è il percorso assoluto al file eseguibile dell'applicazione NSA;
- `ExecutableArguments` sono gli eventuali argomenti da passare all'eseguibile;
- `RunAsUser` è il nome dell'utente Windows con cui lanciare l'eseguibile. La password verrà richiesta da riga di comando quando si installa il servizio (vedi sezione "SottoComandi");
- `RunElevated` un valore `true` indica che l'applicazione deve essere avviata con privilegi elevati;
- `ForeKillIfNecessary` un valore `true` indica che l'applicazione deve essere arrestata forzatamente nel caso in cui non risponda al segnale di termine;
- `DependsOn` è il nome di un altra applicazione da cui dipende (cioè il nome di un altro file XML, eccetto l'estensione .xml). Se viene impostato, l'applicazione verrà avviata solo quando l'altra applicazione è in esecuzione. Questo permette di avviare le applicazioni NSA con un ordine preciso;
- `LogFolder` è il percorso assoluto al file di configurazione in cui verrà scritto l'output console dell'applicazione NSA. Se lasciato vuoto, non verrà prodotto alcun log;
- `LogFileRetentionInDays` indica il numero di giorni trascorsi i quali un file di log verrà eliminato. I file di log vengono ruotati giornalmente.

![image](https://user-images.githubusercontent.com/97305465/189289381-7fc37fce-e0bf-47f0-829a-45f0255a0cc5.png)

