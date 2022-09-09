# Perché avvio automatico
Le seguenti applicazioni sono avviate automaticamente:

# Service
`Service.exe` è un'applicazione console che permette di installare le applicazioni Windows dell'ecosistema NSA come **operazioni pianificate** (vedi [`Task Scheduler`](https://docs.microsoft.com/en-us/dynamics365/business-central/dev-itpro/developer/devenv-task-scheduler)) in modo che vengano riavviate automaticamente quando Windows viene riavviato. Inoltre, permette di arrestare/riavviare le applicazioni Windows tramite riga di comando, utile quando è necessario fare il rilascio di una nuova versione.
Inoltre, `Service.exe` scrive su file di log l'output console di tali applicazioni e ruota tali file giornalmente.

L'applicazione 

| Macchina | Ambiente | Directory in cui si trova Service |
| -- | -- | -- |
| 192.168.1.162 (TEST-WIN-NODE02) | Test | E:\services\Service |
| 192.168.1.78 (TEST-WIN-NODE02) | Ambiente | Directory in cui si trova Service |