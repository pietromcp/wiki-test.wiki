Periodicamente Scarabelli esegue la manutenzione dei server. Al termine delle operazioni ci invia una mail. In seguito a questa mail sono necessari dei controlli da parte nostra per verificare che gli applicativi siano ripartiti.      
In particolare è necessario: 
- controllare che rispondano le istanze MongoDB sulle macchine
    - 192.168.1.91:27200
    - 192.168.1.132:27300
    - 192.168.1.133:27100

- controllare che rispondano le istanze SQL Server sulle macchine
    - 192.168.1.145 (Robinhood)

- accedere in desktop remoto al server **192.168.1.103** e: 
    - lanciare **NELL'ORDINE** _come amministratore_ i seguenti "applicativi "servizi" con _avvio manuale_:  
        - D:\services\GesFin.PrestiPro.Contact.Backend\GesFin.PrestiPro.Contact.Backend.exe
        - D:\services\GesFin.Integration.PrestiPro.Client\GesFin.Integration.PrestiPro.Client.exe
        - D:\services\GesFin.Integration.PrestiPro.Api\GesFin.PrestiPro.Integration.Api.exe  GesFin.PrestiPro.Integration.Api 

    - aprire una cmd come amministratore e verificare se i servizi eseguiti da pm2 sono in esecuzione con il seguente comando:
        - pm2 list     

      se nessun servizio risulta online, eseguire il seguente comando per attivarli:
        - pm2 resurrect        

      se tutto viene eseguito correttamente, risultano attivi:
        - Backoffice.Frontend
        - Email
        - Rattlesnake.Frontend

    - verificare che siano attivi i seguenti servizi con _avvio automatico_:
        - Corralsnake.Api
        - Greensnake
        - Rattlesnake.Backend


- accedere in desktop remoto al server **192.168.1.106** e: 
    - lanciare _come amministratore_ i seguenti "servizi" con _avvio manuale_:  
        - D:\services\CodicePlastico.RobinHood.ApiService\CodicePlastico.RobinHood.ApiService.exe
        - D:\services\GesFin.Settings.Api\GesFin.Settings.Api.exe
        - D:\services\GesFin.Business.Api\GesFin.Business.Api.exe
    - lanciare _senza i privilegi di amministratore_ il seguente "servizio" con _avvio manuale_:  
        - D:\services\RobinHood.Server\CodicePlastico.RobinHood.WorkflowRunner.exe

- accedere in desktop remoto al server **192.168.1.146** e: 
    - lanciare i seguenti "servizi" con _avvio manuale_:  
        - D:\Services\CodicePlastico.RobinHood.ACL\CodicePlastico.RobinHood.ACL.exe
        - D:\Services\Gesfin.Banks.BPM.Integration\GesfinBank.Integration.Runner.exe
        - D:\Services\RobinHood.Evolution\CodicePlastico.RobinHood.EvolutionRunner
        - D:\Services\RobinHood.Integration\CodicePlastico.RobinHood.Integration.exe

- accedere in desktop remoto al server **192.168.1.158** e: 
    - lanciare _come amministratore_ i seguenti "servizi" con _avvio manuale_:  
        - E:\services\GeFin.Documentation.DocumentProcessing\GesFin.Documentation.DocumentProcessing.Host.exe
        - E:\services\GesFin.DocumentBuilder.Api\GesFin.DocumentBuilder.Api.exe
    - lanciare _senza i privilegi di amministratore_ i seguenti "servizi" con _avvio manuale_:  
        - E:\services\Gesdoc.Scanner\GesFin.Documentation.Scanner.exe
        - E:\services\Gesdoc.Scanner.ScanGesdoc2\GesFin.Documentation.Scanner.exe
        - E:\services\Gesdoc.Scanner.ScanGesdoc3\GesFin.Documentation.Scanner.exe
        - E:\services\GesFin.SalesManagement.Backend.Integration\GesFin.SalesManagement.Backend.Integration.exe
    - verificare che siano attivi i seguenti servizi con _avvio automatico_:
        - Bos.IO.Host.Service.Caronte
        - Bos.IO.Host.Service.Denormalizers
        - Bos.IO.Host.Service.LongProcessRunner
        - Bos.IO.Host.Service.ProcessRunner
        - GesFin.Consultants.Server
        - GesFin.Documentation.CervedGateway
        - GesFin.Documentation.Integration
        - GesFin.Documentation.Integration.EMail
        - GesFin.Integration.Softeco.Bridge
        - GesFin.Integration.Softeco.Cache
        - GesFin.Marketing.Integration
        - GesFin.SalesManagement.Backend.Api
    - verificare che  servizi di GesDoc a riavvio automatico siano partiti
- accedere in desktop remoto al server **192.168.1.175** e: 
    - verificare che sia attivo il seguente servizio con _avvio automatico_:
        - GesFin.Documentation.Integration.EMail
    
    - lanciare _come amministratore_ i seguenti "servizi" con _avvio manuale_:  
        - E:/Services/GesFin.Documentation.DocumentProcessing.Host.exe

- accedere in SSH al server **192.168.1.117** (ssh codiceplastico@192.168.1.117, password molto simile allo username con un paio di maiuscole di più)
- al termine avvisare Massimo