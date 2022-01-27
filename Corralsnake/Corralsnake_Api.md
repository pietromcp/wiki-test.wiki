#GET

L'api di get per ottenere il risultato completo dell'ammissibilità risponde alla seguente rotta:   
`http://{host}/api/v2/mcc-rule/results/{companyId}`

L'api è esposta da Corralsnake, che è deployato ai seguenti ip:
- TEST -> 192.168.1.182:8005
- PROD -> 192.168.1.103:8005

Il json ritornato da tale Api segue questa struttura:

```
{  
   "id":"114CF946-DE40-414F-BF57-D99E34689BF7",
   "lastUpdateDate":"2019-04-05T23:24:39.1442499+00:00",
   "score":"2",
   "segment":"2",
   "probabilityOfDefault":0.33,
   "accepted":true,
   "financialResult":{  
      "score":-4.4557362432073369,
      "class":"F2",
      "segment":2,
      "percentageGuarantee":60,
      "otherDetails":{  
         "cause":"",
         "message":null
      }
   },
   "crif":{  
      "score":0,
      "class":"UN",
      "details":{  
         "cause":"ValueMissing",
         "message":"Dato di Input=CB12 non trovato o nullo."
      }
   },
   "cerved":{  
      "score":0,
      "class":"UN",
      "details":{  
         "cause":"ValueMissing",
         "message":"Dato di Input=CB32 non trovato o nullo."
      }
   },
   "risk":{  
      "score":0,
      "class":"UN",
      "details":{  
         "cause":"ValueMissing",
         "message":"Dato di Input=CR01 non trovato o nullo."
      }
   },
   "trend":{  
      "score":0,
      "class":"UN",
      "details":{  
         "cause":"RatingsNull",
         "message":"I rating dei sottomoduli sono tutti unrated."
      }
   },
   "version":9
}
```
Le proprietà contenute nel Json rappresentano:  
*  *id*: id azienda,
*  *lastUpdateDate*: data di ultimo ricalcolo dell'ammissibilità,
*  *score*: classe finale (può assumere valori da 1 a 11 + UN),
*  *segment*: fascia finale (può assumere valori da 1 a 5 + UN),
*  *probabilityOfDefault*: percentuale di inadempimento finale,
*  *accepted*: booleano indicante se ammissibile/non ammissibile,
*  *financialResult*: contiene le proprietà relative all'esito del modulo finanziario (legato ai dati di bilancio) dell'ammissibilità
      *  *score*: valore numerico indicante lo score calcolato tramite i dati di bilancio,
      *  *class*: classe del modulo finanziario (può assumere valori da F1 a F11 + UN),
      *  *segment*: fascia del modulo finanziario (può assumere valori da 1 a 5),
      *  *percentageGuarantee*: percentuale di garanzia del modulo finanziario (è legata alla fascia di appartenenza),
      *  *otherDetails*: racchiude le note descrittive/errori in caso di impossibilità di calcolo esito modulo finanziario
         *  *cause*: motivazione di errore
         *  *message*: ulteriore nota
*  *crif*: contiene le proprietà relative all'esito del modulo andamentale in riferimento ai dati ricevuti da Crif  
      *  *score*
      *  *class*
      *  *details*  
         *  *cause*
         *  *message*
*  *cerved*: contiene le proprietà relative all'esito del modulo andamentale in riferimento ai dati ricevuti da Cerved
      *  *score*
      *  *class*
      *  *details*:  
         *  *cause*:
         *  *message*
*  *risk*: contiene le proprietà relative all'esito del modulo andamentale in riferimento ai dati raccolti dalla Centrale rischi
      *  *score*
      *  *class*
      *  *details*:  
         *  *cause*
         *  *message*
*  *trend*: contiene le proprietà relative all'esito complessivo del modulo andamentale
      *  *score*
      *  *class*,
      *  *details*:  
         *  *cause*
         *  *message*
*  *version*: indica la versione del risultato (ad ogni nuovo ricalcolo la versione aumenta di 1)

L'api ritorna 404 se per l'azienda non è disponibile l'esito del calcolo ammissibilità.