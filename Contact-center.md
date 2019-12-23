Gli applicativi al servizio del contact center sono:
 * [GesFin.Marketing](https://gitlab.com/codiceplastico/NsaGroup/mktg)
 * sezione _Calls_ di [RobinHood](https://gitlab.com/codiceplastico/NsaGroup/robinhood)

Il contact center contatta le aziende a partire dalle _liste call_.  
Le "liste" di aziende da chiamare vengono create in vari modi e vengono assegnate a uno o più operatori da un utente con ruolo `contactcentermanager`.
Ogni operatore accede alle sole liste a lui assegnate tramite la sezione _Calls_ > _Programma della giornata_.  

# Gestione liste call
Una "lista" di aziende da contattare può essere creata a partire da:
 * una campagna bancaria (o "finanziaria")
 * una campagna assicurativa
 * un filtro call

## Campagne marketing
Le "campagne" bancarie/assicurative vengono create dall'ufficio marketing con l'applicativo GesFin.Marketing e sono solitamente specifiche per un particolare prodotto finanziario/assicurativo e/o una determinata banca.  
Ogni campagna è indirizzata a un insieme di aziende creato "ad hoc" (le aziende possono essere inserite singolarmente o tramite caricamento di un file excel).  
Quando una campagna viene "assegnata" al contact center tramite l'applicativo GesFin.Marketing, viene "sincronizzata" in Gesfin (tabella di testata `Marketing.Campaigns` con relativa `Marketing.CampaignCompanies`, tabella di testata `Marketing.CampaginsAssic`).

### Dalla campagna alla lista call
Le campagne hanno una data di inizio e una data di fine: non c'è un "evento" che "inizia" o "termina" una campagna, ma in ogni istante è possibile sapere se la campagna è "aperta" o "chiusa" a seconda della data attuale.  
Non è detto che un'azienda inserita in una campagna compaia nella lista call creata a partire dalla campagna, l'azienda potrebbe essere stata "esclusa" ("disattivata") manualmente dalla campagna (tramite GesFin.Marketing).

Ogni volta che viene modificata una campagna o viene disattivata un'azienda in una campagna, la modifica viene intercettata da RobinHood.Integration (vedi consumer dei messaggi `GesFin.Marketing.Messages.ICampaignModified_v1` e `GesFin.Marketing.Messages.IInsuranceCampaignModified_v1`) che aggiorna le liste.  
Le liste contengono solo le aziende "attive", anche se sono "non contattabili".  

Ad ogni campagna bancaria di `Marketing.Campaigns` corrisponde un elenco di aziende in `Marketing.CampaignCompanies`, ognuna delle quali può essere attiva o disattiva (flag `Marketing.CampaignCompanies.IsDisabled`). Ad ogni campagna corrisponde:    
 * una lista in `List.MarketingListHeaders`, 
 * che contiene N aziende specificate in `List.MarketingListItems`. 

Gli elementi di `List.MarkeringListItems` contengono solo le aziende attive.  

Analogamente, ad ogni campagna assicurativa di `Marketing.CampaignsAssic` corrisponde:
 * una lista in `List.MarketingAssicListHeaders`, 
 * che contiene N aziende specificate in `List.MarketingAssicListItems`.

`List.MarketingAssicListItems` contiene solo le aziende attive. Per consultare le aziende disattivate per una campagna assicurativa è necessario verificare sul mongodb di GesFin.Marketing.

## Filtri call
L'utente con ruolo "callcentermanager" può, tramite la sezione _Calls_ > _Gestione filtri_, definire delle liste "custom", che filtrano le aziende secondo vari parametri/criteri (ad es. per banca, comune, fatturato, numero dipendenti, etc.).  
I "filtri" creati sono salvati nella tabella `dbo.CustomFilters`. Nella colonna `Query` è salvato l'XML contenente i vari "parametri" con cui viene creato il filtro. 

Per individuare le aziende che rispecchiano i parametri inseriti nel filtro, il filtro deve essere "applicato". 
Quando un filtro viene modificato, viene applicato in modo "asincrono" tramite RobinHood.Workflow, che va ri-calcolare la lista delle aziende associata a quel filtro.
Ad ogni filtro vengono associati:
 * una "custom list" (tabella `List.CustomLists`),
 * una lista di aziende (tabella `List.CustomListItems`).

Le aziende entrano in List.CustomListItems solo se sono _contattabili_ (cioè se stanno nella tabella `dbo.AziendeContattabili`);

Tra i vari Agent di RobinHood.Workflow, ve n'è uno che _ogni mattina_ ri-applica _tutti_ i filtri.  
Se un'azienda diventa non contattabile nel corso della giornata, il giorno dopo non comparirà più in alcuna lista custom.

# Assegnazione liste call
L'utente con ruolo "callcentermanager" può assegnare le liste agli operatori tramite le sezioni:
 * _Calls_ > _Liste campagne bancarie_
 * _Calls_ > _Liste campagne assicurative_
 * _Calls_ > _Gestione filtri_

Ognuna di queste pagine contiene un elenco di liste, delle quali si può aprire un dettaglio che mostra l'elenco delle aziende contenute nella lista.

# Utilizzo liste call
Ogni operatore, nel proprio _Programma della giornata_, vede:
 * Link alla pagina delle _Recall assicurative globali_,
 * Link alla pagina delle _Recall bancarie globali_,
 * Link alle liste delle campagne bancarie a lui assegnate,
 * Link alle liste delle campagne assicurative a lui assegnate,
 * Link alle liste legate ai filtri call a lui assegnati.

Per ogni lista dei tre tipi è possibile cliccare su _Azioni_ > _Elenco recall_.  
Le pagine _Recall assicurative globali_ e _Recall bancarie globali_ contengono tutte le recall indistintamente.

## N.B.
Gli elementi della colonna _Nome lista_ della pagina _Programma della giornata_ puntano a pagine di dettaglio che hanno rotte diverse a seconda del tipo di lista.
In totale, quindi, ci sono molte pagine _diverse_ (anche se molto simili) per gestire:
 - dettaglio di una lista legata a una campagna finanziaria 
 - elenco recall di una campagna finanziaria
 - dettaglio di una lista legata a una campagna assicurativa
 - elenco recall di una campagna assicurativa
 - dettaglio di una lista legata ad un filtro call
 - elenco recall di un filtro call

Per ogni pagina di dettaglio ci sono pagine diverse per operatori e per "callcentermanager".
