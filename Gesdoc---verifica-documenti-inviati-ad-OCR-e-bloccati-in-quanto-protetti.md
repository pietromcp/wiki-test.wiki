Da luglio 2021 è stato introdotto un flusso di estrazione metadati da alcune tipologie di documenti caricati dal portale gesfinTech, a cura di un servizio di OCR (Abbyy) gestito da Fabio Pulina; l'estrazione automatica (o semi-automatica) dei metadati alleggerisce il lavoro prettamente manuale e soggetto ad errori degli operatori di Gesdoc.

Il progetto che si occupa di gestire l'integrazione con il servizio di OCR Abbyy è GesFin.Integration.Softeco (che è nato come progetto proxy verso altri fornitori, tra cui principalmente Algowatt (ex Softeco)). 

Capita ogni tanto che i documenti caricati dal cliente, che il nostro servizio deposita in una folder condivisa con Abbyy per una sua successiva elaborzione, risultino protetti e pertanto Abbyy non è in grado di procedere con l'elaborazione (i documenti pertanto vengono spostati automticamente da Abbyy in un cartella dedicata di "eccezioni"). Pulina sta valutando con NSA una strategia per essere notificato quando avvengono questi episodi, in modo da intervenire manualmente togliendo la protezione dai documenti e "ri-attivando" l'elaborazione.

Un'ultima nota: per alcune tipologie (3 su 4) configurte per questo flusso OCR, l'estrazione dei metadati, a meno di scarsa leggibilità del documento, avviene tutta in modo automatico; per una tipologia (Documento di identità) e per i casi in cui le altre tipologie documento sono poco leggibili, Abbyy fa visualizzare ad alcuni operatori di Gesdoc, in una UI ad hoc, l'elenco dei documenti da verificare "manualmente". Gli operatori man mano scorrono questi documenti e popolano "mnualmente" i metadati (sfruttando alcune funzionalità di seleziona-incolla per accelerare questo processo).

Nel frattempo, come possiamo sapere se avvengono questi episodi, per far intervenire Fabio?

1) Nsa può aprire una richiesta di assistenza segnalando che un documento che si trova in stato di "da scansionare" (che indica, per i documenti provenienti da gesfin tech, che siamo in attesa di una validazione del documento), che appartiene ad una delle tipologie che vengono inviate a flusso OCR, non risulta nella console di verifica di Abbyy

2) Possiamo effettuare noi alcune query "di diagnostica":

- db `softeco`, tabella `dpa.documents`, filtro `{Done: false}`: identifichiamo tutti i documenti che non sono stati elaborati da OCR
- non considieriamo quelli della giornata odierna (perchè potrebbero essere ancora da verificare a cura degli operatori)
- quelli precedenti verifichiamo se esiste un record nella seguente tabella: server sql `prodabbyysql.nsa.local` credenziali prod `DataReader_CP` e `CastelMella!21_9`, query `select * from AllBatchView where Name = 'XXXXXXXXX'`; (per ambiente di test il db si trova in 192.168.1.177\SQLEXPRESS, con credenziali `DataReader_CP` `CastelMella!21_4`)
- se non esiste un record vuol dire che Abbyy non è riuscito a processare il documento (aprirlo) per poter continuare elaborzione; si tratta quindi di documenti da segnalare

In entrambi i casi, una volta identificati gli id dei documenti, mandiamo una mail a Fabio Pulina chiedendo se può verificare i documenti XXX. Una volta che Fabio risponde, verificare che il documento sia presente nella tabella SQL e avvisare NSA (nel caso di assistenze).

Su alcuni documenti Fabio non è stato in grado di intervenire (riporto tra parentesi la motivazione riportata da Fabio):
- 60f99579d52ff81d94fcdb37 (corrotto)
- 61d5beddd52ff71c401d7a39 (corrotto)
- 61ea8ba7d52ff718f4809e95 (corrotto)
- 6231f131d52ff714bc7d2175 (Corrotto)
- 6239eefbd52ff7165c2d213c (troppe protezioni)
- 62723fe8d52ff82918d3453c (corrotto, segnalato da fabio nella mail in data 16/6)
- 631614d2d52ff716e8a5210b - DocIdentita *******File corrotto*******segnalato da fabio nella mail in data 23/9
- 6319baaad52ff715c05ad113 - DM10 *******File corrotto*******segnalato da fabio nella mail in data 23/9
- 6319ba9ad52ff715c05ad06e - DM10 *******File corrotto*******segnalato da fabio nella mail in data 23/9
- 6321a7e9d52ff7294c96d0c5 - DM10 *******File corrotto*******segnalato da fabio nella mail in data 23/9
- 6310dfb5d52ff71af87278fd - DocIdentita *******File corrotto*******segnalato da fabio nella mail in data 23/9
- 6329f4cdd52ff803dcbf3775 - RicDepositoModUnico *******File corrotto*******segnalato da fabio nella mail in data 23/9
- 6329f534d52ff803dcbf37ab - RicDepositoModUnico *******File corrotto*******segnalato da fabio nella mail in data 23/9
- 632ad362d52ff803dcc08ff2 - DocIdentita *******File corrotto*******segnalato da fabio nella mail in data 23/9

__TODO: dal 20/04 il flusso OCR è stato esteso anche ai documenti inviati tramite flusso email e flusso scansioni, il flusso è leggermente differente a livello di interazione in gesdoc, lato progetto IntegrationSofteco è stata aggiunta la Source nel documento, per discernere il canale di arrivo; aggiornare la wiki spiegando le differenze; inoltre è stato introdotto anche il flusso consulenti__