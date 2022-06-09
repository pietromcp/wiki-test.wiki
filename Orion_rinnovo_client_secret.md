Di seguito i passi per rinnovare il client secret che l'applicazione Orion (registrata in Azure Active Directory) utilizza per comunicare in modo sicuro con Azure Active Directory; tale client secret, infatti, possiede una scadenza.

1. Collegarsi al portale `portal.azure.com` e accedere con la propria mail di dominio XXX@grupponsa.it
2. Dalla barra di menu, ricercare il servizio `Azure Active Directory`

![image](https://user-images.githubusercontent.com/1290477/172838037-0184e8ef-0b89-4dd4-9c62-b63dc2834621.png)

3. Identificare nel menu laterale la voce `App registrations` (o `Registrazioni app` a seconda della lingua) e cliccarla

![image](https://user-images.githubusercontent.com/1290477/172838204-7464a587-8359-41a7-b1bf-594f62feed94.png)

4. Nella tab `Tutte le applicazioni`, identificare la nostra applicazione `Orion`. Cliccare su di essa

![image](https://user-images.githubusercontent.com/1290477/172838319-c7e41bfe-f37d-43a5-adb8-c187b890c0fc.png)

5. Identificare nel menu laterale la voce `Certificati e segreti` e cliccarla

![image](https://user-images.githubusercontent.com/1290477/172838469-bc2541fd-f2d9-4fbd-94fb-fc1ceb6e99ff.png)

6. Nella tab `segreti client` sono elencati tutti i secret definiti

![image](https://user-images.githubusercontent.com/1290477/172838548-9e6f3549-7ea4-49ac-823f-66ff35083e01.png)

Nota: è possibile avere anche più di un secret client valido alla data odierna.

7. Creare un nuovo secret client, tramite l'opzione di `+ nuovo segreto client`, andando a specificare la descrizione (per convenzione `orion-api-YYYYMMDD`) e la scadenza (per convenzione 6 mesi)

_inserire screenshot; ad oggi il mio account non ha i permessi per poterlo creare_

8. al termine della creazione, il sistema mostrerà in chiaro il valore del secret client, che dobbiamo provvedere a copiarci subito da qualche parte, perchè il sistema non lo mostrerà più completo in chiaro, ma solo i primi caratteri

9. modificare, nel repository git del progetto Orion, i file docker test.docker-compose.yaml e prod.docker-compose.yaml, andando ad aggiornare, per *entrambi* la chiave `GRAPH_API_CLIENT_SECRET` con il valore che abbiamo copiato al punto 8. Nota: i puntamenti alle graphapi e i secret client per la comunicazione sicura con Azure AD sono i medesimi per ambiente di test e produzione

10. rilasciare applicativo Orion sia in test (verificare che un appuntamento si crei correttamente sul calendario outlook) 

11. rilasciare applicativo Orion in produzione

12. rimuovere il secret client in scadenza tramite l'icona del cestino presente accanto alla definizione del secret client