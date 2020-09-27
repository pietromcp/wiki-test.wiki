Periodicamente Scarabelli esegue la manutenzione dei server. Al termine delle operazioni ci invia una mail. In seguito a questa mail sono necessari dei controlli da parte nostra per verificare che gli applicativi siano ripartiti.      
In particolare è necessario controllare che: 
- rispondano le istanze MongoDB sulle macchine
    - 192.168.1.91:27200
    - 192.168.1.132
    - 192.168.1.133

- 192.168.1.103: 
    - lanciare **NELL'ORDINE** _come amministratore_ i seguenti "servizi" con _avvio manuale_:  
        - D:\services\GesFin.PrestiPro.Contact.Backend\GesFin.PrestiPro.Contact.Backend.exe
        - D:\services\GesFin.Integration.PrestiPro.Client\GesFin.Integration.PrestiPro.Client.exe
        - D:\services\GesFin.Integration.PrestiPro.Api\GesFin.PrestiPro.Integration.Api.exe  GesFin.PrestiPro.Integration.Api 

    - Aprire una cmd come amministratore e verificare se i servizi eseguiti da pm2 sono in esecuzione con il seguente comando:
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


- 106: vedi file sul desktop
- 146: vedi file sul desktop
- 145: check sql
- 158: vedi file sul desktop + controllare che i servizi di gesdoc a riavvio automatico siano partiti
- 175: controllare servizio email di gesdoc che sia ripartito automaticamente (GesFin.Documentation.Integration.EMail) + far ripartire a mano Services/GeFin.Documentation.DocumentProcessing
controllare nuovi applicativi docker su macchina 117
- al termine avvisare Massimo