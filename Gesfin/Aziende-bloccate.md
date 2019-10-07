# Contesto
In Gesfin è possibile "bloccare" le aziende in modo che non compaiano nelle liste call e che quindi non vengano contattate dal call center.

La stored procedure `PrepareDataToReadModel` si occupa di escludere dalla tabella `AziendeContattabili` tutte le aziende che sono state "bloccate" per vari motivi.
La versione attuale di `PrepareDataToReadModel` esegue le query qui riportate:
```sql

-- Rimozione aziende espressamente dichiarate "Non contattabili" (ticket 3150)
DELETE FROM #ComputedData WHERE CompanyId IN (SELECT CompanyId FROM dbo.AziendeNonContattabili) AND DossierCount = 0

-- Rimozione aziende espressamente dichiarate "Non contattabili" per Ufficio Legale (ticket 4304)
DELETE FROM #ComputedData WHERE CompanyId IN (SELECT CompanyId FROM dbo.AziendeNonContattabiliUfficioLegale)

-- Rimozione aziende con negatività AIDA (issue 4404)
DELETE FROM #ComputedData WHERE CompanyId IN (SELECT CompanyId FROM dbo.CompaniesNegativita where Blocked = 1)

```
Le aziende "non contattabili" si trovano quindi in tre tabelle diverse.

## Aziende non contattabili
La tabella `AziendeNonContattabili` contiene le aziende bloccate tramite _inserimento manuale_ da parte di CodicePlastico su espressa richiesta di NSA. Solitamente NSA fornisce un elenco di aziende da bloccare. Vedi tutorial più avanti.
Questa tabella non è modificabile dagli utenti, ma viene usata in sola lettura.
Le "motivazioni" del blocco sono censite nella tabella `MotivazioniBloccoAziendeContattabili`.

## Aziende non contattabili per ufficio legale
La tabella `AziendeNonContattabiliUfficioLegale` contiene le aziende bloccate per "criticità legale". Le operazioni di inserimento/eliminazione per questa tabella vengono fatte dagli utenti di Gesfin tramite UI (possibilità di bloccare una singola azienda o effettuare un blocco massivo in sezione _Ufficio legale_ > _Aziende bloccate_.

## Aziende bloccate per negatività AIDA
La tabella `CompaniesNegativita` contiene le aziende bloccate per presenza di "negatività". L'inserimento in questa tabella avviene tramite le importazioni AIDA e la tabella non è modificabile tramite UI.  
N.B. A differenza delle altre tabelle, non è la _presenza_ dell'azienda nella tabella a determinarne il blocco, ma un apposito flag.


# Blocco aziende non contattabili
Segue un esempio di codice SQL utilizzato per sbloccare/bloccare più aziende in base a un file fornito da NSA (issue #4453)
```sql
--TODO
```