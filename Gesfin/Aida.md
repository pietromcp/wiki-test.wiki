 1. Collegarsi al server 192.168.1.145
 2. Tramite Explorer, collegarsi a 192.168.1.251 e andare al percorso /aidaFtp/flussoAida/'nomeMese'
 3. Copiare i seguenti file in D:/RobinhoodServer/Data (cancellando quelli vecchi):
  - anagrafica.csv
  - bilancio.csv
  - esponenti.csv
  - ownershipEntities.csv
  - ownershipLinks.csv
 4. Rinominare i file nel seguente modo:
  - anagrafica --> C_SQL.csv
  - bilancio --> B_SQL.csv
  - esponenti --> ESP_SQL.csv
  - ownershipEntities --> E_SQL.csv
  - ownershipLinks --> L_SQL.csv
 5. Eseguire la stored procedure "BulkImportTask"
  - Questa SP potrebbe metterci un po'. Se si vuole, e' possibile eseguirla "a pezzi", ovvero eseguire separatamente le SP chiamate al suo interno.

Dopo aver completato l'importazione Aida, e' necessario eseguire la geolocalizzazione.