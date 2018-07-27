**Flusso di massima dal mapping del territorio in Gesfin3 al calcolo assegnazioni  in Gesfin1**

## Mapping territorio ##
Nell'applicativo Gesfin3 (raggiungibile attualmente in test sul 192.168.1.162 e in prod al 192.168.1.158) gli operatori addetti di NSA hanno la possibilità di **mappare il territorio**. Cosa vuol dire? Vuol dire definire una serie di **associazioni** tra banche (rappresentata da una specifica filiale) e comuni. Alcune regole:
 - ogni comune può essere associato ad una o più banche (tramite l'associazione ad una filiale per ogni banca)
 - ogni banca può avere zero o una associazione verso un comune (tramite una filiale della banca)

Le banche/aree/filiali sono censite in Gesfin3 (che quindi è l'owner di queste entità) e poi dati vengono propagati (tramite il progetto di Gesfin3 Caronte, che si sottoscrive ad eventi in Gesfin3 e va ad eseguire delle SP di Gesfin1, che hanno lo schema `Gesfin3`) in Gesfin1, nelle classiche tabelle dbo.Banks/BankAreas/BankSubsidiaries e in tre tabelle aggiuntive (non era infatti possibile all'epoca aggiungere colonne alle tre dbo.XXX in quanto sotto sync framework) denominate Manually.Banche/Aree/Filiali (la chiave per collegare i record di una all'altra è il codice banca/area/filiale; infatti in gesfin3 l'identificativo **univoco** di una banca/area/filiale è il suo codice (_id nelle collection mongo); l'id numerico è solo lato Gesfin1), che contengono altri dati tipici di Gesfin3 (ex. Corporate, SogliaCorporate, Attiva).

Il mapping del territorio eseguito in Gesfin3 viene propagato in Gesfin1 (sempre tramite Caronte) nella tabella `dbo.BankMap`. Essa contiene l'id del comune (vedi tabella `dbo.Cities` per tutti i valori), l'id (gesfin1) della filiale retail associata al comune e l'**eventuale** id (gesfin1) della filiale corporate associata al comune. 

**Breve parentesi sul concetto di filiali retail e corporate** (che tornerà utile nel calcolo assegnazioni)
Alcune banche hanno il concetto di filiali corporate. Tali filiali sono delle "filiali logiche", spesso non ubicate in un indirizzo fisico specifico, che hanno lo scopo di gestire aziende con fatturati molto alti. In particolare ogni banca che ha la gestione corporate definisce una "soglia" di fatturato che serve per discriminare le aziende che verranno legate ad una filiale retail da quelle che verranno legate alla filiale corporate, sulla base del loro fatturato.
Ai fini del mapping territorio, la **prima regola elencata prima viene estesa con questa logica**:
 - ogni comune può essere associato ad una o più banche (tramite l'associazione ad una filiale retail per ogni banca e ad una eventuale filiale corporate per ogni banca)
Lato Gesfin1, l'informazione se una banca ha o meno la gestione corporate è rappresentata dalla colonna "Corporate", che assume il valore:
 - `0` per indicare che la banca **non** ha la gestione corporate
 - un numero maggiore di uno per indicare che la banca **ha** la gestione corporate e in particolare tale numero rappresenta la soglia di fatturato per quella banca

## Calcolo assegnazioni aziende ##
A partire dal mapping del territorio (quindi dal set di associazioni comuni/banche), si vanno a definire le **assegnazioni** (cioè i legami tra aziende e banche).
 - Dove vengono salvate queste assegnazioni? Nella tabella di gesfin1 `dbo.AssignedBanks`. 
 - Quali sono le informazioni più importanti di questa tabella? CompanyId, BankId, BankSubsidiaryId, AutorizzazioneBanca/TipoCliente, AssegnazioneManuale




