# Creazione e configurazione nuovo utente in ambiente di TEST

## Creazione nuovo utente
1. Accedere all'indirizzo https://test.boa.nsa.local/ (ambiente di test della piattaforma). Potrebbe comparire un messaggio per cui il sito non è sicuro: è una segnalazione legata al solo ambiente di test che non ha impatto sull'utilizzo di produzione. Cliccare sul bottone "Avanzate" e scegliere di proseguire.

2. Selezionare il link _ISCRIVERSI ADESSO_ per accedere alla pagina di registrazione       
    ![image](uploads/fca6e91a3bd11542b9d5417be4f4c170/image.png)

3. Inserire l'indirizzo email con cui ci si vuole registrare e che verrà utilizzato per gli accessi successivi. 

4. Cliccare sul pulsante "Inviare il codice di verifica"
    ![image](uploads/75119e324d4984d44b4d9c98efc0aaa5/image.png)

5. Verificare nella casella di posta di aver ricevuto una mail con il codice necessario per proseguire la registrazione.

6. Copiare il codice nel campo "Codice di verifica".

7. Cliccare il pulsante "Verifica Codice".
    ![image](uploads/c244193552ffec31fc3a164e7cda2266/image.png)

8. Proseguire con l'inserimento dei dati richiesti e cliccare il pulsante "Crea" per accedere alla piattaforma.

## Configurazione utente
Per completare la configurazione dell'utente accedere al DB Mongo _boa_ (_192.168.1.147:27300_) associato all'ambiente GesfinTec di TEST ed aprire la collezione _userConfigurations_.     
Perchè l'utente possa accedere alla piattaforma GesfinTec è necessario valorizzare le proprietà _LinkedResources_ e _Role_ del documento associato alla mail con cui è stata effettuata la registrazione.           
 Il ruolo e le Linked Resources possono essere impostate per 
- utenza cliente     
- utenza banca  
- utenza consulente     
  
in base allo scenario che si vorrà testare.       
Un esempio di Json per un utenza cliente è il seguente:        

```
{
    "_id" : "83de79da-f862-4ac6-bd7b-dd9b6b1ef640",
    "Value" : {
        "Email" : "gianni.bossini@codiceplastico.com",
        "LinkedResources" : [ 
            {
                "Type" : "Company",
                "Value" : "05539290964"
            }
        ],
        "Role" : "Customer"
    },
    "IsActive" : true,
    "Version" : 37,
    "CreatedAt" : {
        "Value" : NumberLong(1572453586481),
        "Description" : "10/30/2019 4:39:46 PM +00:00"
    },
    "UpdatedAt" : {
        "Value" : NumberLong(1607685256969),
        "Description" : "12/11/2020 11:14:16 +00:00"
    }
}
```
