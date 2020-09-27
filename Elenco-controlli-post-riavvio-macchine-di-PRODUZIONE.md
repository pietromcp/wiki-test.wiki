Periodicamente Scarabelli esegue la manutenzione dei server. Al termine delle operazioni ci invia una mail. In seguito a questa mail sono necessari dei controlli da parte nostra per verificare che gli applicativi siano ripartiti.      
In particolare è necessario controllare che: 
- rispondano le istanze MongoDB sulle macchine
    - 192.168.1.91:27200
    - 192.168.1.132
    - 192.168.1.133
- 103: vedi file sul desktop
- 106: vedi file sul desktop
- 146: vedi file sul desktop
- 145: check sql
- 158: vedi file sul desktop + controllare che i servizi di gesdoc a riavvio automatico siano partiti
- 175: controllare servizio email di gesdoc che sia ripartito automaticamente (GesFin.Documentation.Integration.EMail) + far ripartire a mano Services/GeFin.Documentation.DocumentProcessing
controllare nuovi applicativi docker su macchina 117
- al termine avvisare Massimo