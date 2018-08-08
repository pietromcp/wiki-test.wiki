# Modulo e-mail - _How-to_
Il modulo mette a disposizione api (rest) per:

1. Inviare un'email
2. Creare un _template_
3. Costruire un'e-mail utilizzando uno dei template
4. Ricercare e-mail archiviate

**Attenzione** 
Sebbene sia possibile inviare un'e-mail tramite una semplice richiesta da Postman oppure da un file javascript, il modulo delle e-mail è stato pensato per essere utilzzato da un controller C#. 
Per esempio in GesFin la classe `IEmailApiService` offre tutti i metodi per poter utilizzare il modulo nel modo corretto.

## 1) Inviare un'e-mail
La classe sopra citata per inviare un'e-mail compone una richiesta `POST` e la invia alla risorsa `emails` con header `Content-Type:application/json` e payload del tipo:

```json
{
    "account": "Admincp",
    "attachments": [
        "$URL_ALLEGATO1",
        "$URL_ALLEGATO2"
    ],
    "body": {
        "content": "$TESTO_BODY$",
        "type": "text"
    },
    "cc": [
        "mail@codiceplastico.com"
    ],
    "ccn": [
        "mail@codiceplastico.com"
    ],
    "deliveryDate": "2018-08-08T14:11:12.0653582+02:00",
    "from": "mail@codiceplastico.com",
    "params": [
        {
            "key": "Context",
            "value": "ControlloRespinte"
        },
        {
            "key": "Template",
            "value": "ControlloRespintePositivo"
        },
        {
            "key": "IdFascicolo",
            "value": "63c02eef-022c-4690-8dc5-a87a0107a871"
        }
    ],
    "subject": "$TESTO_SUBJECT$",
    "to": [
        "mail@codiceplastico.com"
    ]
}
```

N.B.
 
 - Va **sempre specificato** l'`account` che sta richiedendo l'invio della mail
 - `to`, `cc` e `ccn` sono degli array
 - il `body` può essere di tipo _text_ oppure _html_
 - i `params` sono essenziali se si vuole rendere la mail "ricercabile". 
       
   - **ATTENZIONE:** va **sempre specificato** il `Context`, che rappresenta il "contesto" applicativo dal quale si sta inviando l'e-mail
   - `Template` rappresenta il template utilizzato per generare la mail in questione
   - gli altri parametri specificati dipendono dal contesto, es. IdFascicolo (_al fine di non lasciare i parametri troppo "liberi", la classe `IEmailApiService` utilizza delle Enum che censiscono tutti i parametri possibili_)

 - Per includere degli **allegati** nell'e-mail bisogna specificare un _url_ dal quale sia possibile scaricare l'allegato (deve essere un url "cliccabile", ossia che se aperto nel browser faccia partire il download dell'allegato)

La richiesta restituisce lo status 201 ("created") e nel content l'id dell'email creata.

## 2) Creazione di un template
La creazione di un template avviene lanciando tramite Postman una richiesta `PUT` alla risorsa `templates/$NOME_TEMPLATE$`.
Il nome del template deve essere **univoco**.
L'header deve contenere `Content-Type:application/json` e il payload sarà del tipo:

```json
{
    "body": "Buongiorno,\nabbiamo analizzato la pratica in oggetto, respinta dalla banca.\nDi seguito i dettagli:\n\nBanca: #banca#\nCliente Banca: #clienteBanca#\nImporto:  #importoRichiesto#\nDurata: #durata#\nEsito controllo: POSITIVO\n\n#note#\n\nQualora ci fosse interesse a ripresentarla su un'altra banca, attendiamo quanto richiesto per approfondire la valutazione.\n\nGrazie.\nBuon lavoro",
    "from": "analisi@grupponsa.it",
    "subject": "Pratica respinta - CONTROLLO positivo- #ragioneSociale# - #codiceFiscale#"
}
```
Nel template va specificato tutto ciò che sarà "fisso" per ogni mail inviata. Oltre a body e subject possono essere specificati, ad esempio, il `from` o i `cc`.
Nel body e nel subject possono essere inseriti dei placeholder (delimitati da _#_).
Per andare a capo bisogna utilizzare il carattere _\n_.

## 3) Utilizzare  un template
Per utilizzare un template precedentemente inserito basta inviare una richiesta `POST` alla risorsa `templates/$NOME_TEMPLATE$/draft` (all'interno di un controller C#)
Nel payload della richiesta (ovviamente con header `Content-Type:application/json`) vanno specificati i valori dei placeholder contenuti nel template. _Sarà il modulo e-mail a sostituire i placeholder con i valori forniti_.
Esempio di body:

```json
{
    "parameters": [
        {
            "key": "placeholder1",
            "value": "value1"
        },
        {
            "key": "placeholder2",
            "value": "value2"
        }
    ]
}
```
La risposta conterrà un oggetto che contiene tutti i campi già specificati nel template (es. `from`, `body` e `subject`). L'oggetto può essere opportunamente modificato o "completato" aggiungendo, ad esempio, il `to` o gli allegati e l'`account`, in modo da poter inviare l'e-mail tramite l'api vista al punto 1.

N.B. _Quando viene richiesto un template viene solo generata una "bozza" che non viene memorizzata da nessuna parte e non viene inviata alcuna e-mail. L'utente può modificare a piacimento **qualsiasi** campo di questa bozza e poi inviarlo con l'api vista al punto 1. Per questo al momento dell'invio è sempre opportuno specificare il template utilizzato per costruire l'e-mail_.

## 4) Ricercare e-mail archiviate

Per ricercare le email-inviate basta effettuare una richiesta `GET` alla risorsa `emails` specificando nell'url tutti i parametri utili alla ricerca.
Ad esempio in Gesfin i `ContextParameter` possibili ad oggi sono:  `Context`, `Template`, `IdFascicolo`, `AppointmentMailId`.

Esempio:
Il link `{{emails_url}}/emails?Context=ControlloRespinte&Template=ControlloRespintePositivo&IdFascicolo=64cb2134-56e6-4975-ac8f-a87000c0d20b` restituirà tutte le email del contesto _ControlloRespinte_ che sono state utilizzate creando il template _ControlloRespintePositivo_ e che sono relative al fascicolo con l'id specificato.
Verrà restituito un array di oggetti rappresentanti le email del tipo:

```json
[
    {
        "to": [
            "mail@codiceplastico.com"
        ],
        "cc": [],
        "ccn": [],
        "attachments": [],
        "status": "sent",
        "requestDate": "2018-08-08T13:20:56.479Z",
        "params": [
            {
                "key": "context",
                "value": "controllorespinte"
            },
            {
                "key": "template",
                "value": "controllorespintepositivo"
            },
            {
                "key": "idfascicolo",
                "value": "64cb2134-56e6-4975-ac8f-a87000c0d20b"
            }
        ],
        "_id": "5aeafc2c7c3a670de09ea366",
        "from": "analisi@grupponsa.it",
        "subject": "Pratica respinta - CONTROLLO POSITIVO - ...",
        "body": "Buongiorno,...",
        "account": "Admincp",
        "__v": 0
        "sentDate": "2018-07-30T07:10:44.007Z"
    }
]
```
Lo `status` dell'e-mail può essere _scheduled_, _sent_ oppure _error_.
Quando l'email è stata inviata viene inviata anche la `sentDate`.


## 5) E-mail appuntamento
TODO estendere bigino per risorsa emails/appointments

# Nota sui servizi attivi e sull'utilizzo di postman
Il modulo è attualmente attivo su tre server diversi:

 - AZURE: http://52.166.125.2:8080
 - TEST: http://192.168.1.182:9003
 - PRODUZIONE: http://192.168.1.146:9003

In allegato si trova la collection di Postman contenente esempi di tutte le api fornite dal servizio.
Nell'url delle richieste non è direttamente specificato l'url ma la variabile `{{emails_uri}}`, che acquista valori differenti a seconda dell'**environment** impostato (_nell'allegato si trovano anche i tre environment, associati ciascuno a uno dei servizi attivi, che è possibile importare in Postman_). In questo modo è possibile utilizzare le stesse richieste senza dover ogni volta cambiare l'ip o moltiplicarle.

[GesFin.Email.Postman.zip](/projects/nsa/notebook/raw/Attachments/GesFin.Email.Postman.zip) 