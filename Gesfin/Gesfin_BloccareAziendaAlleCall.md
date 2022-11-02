## Richiesta
Bloccare esplicitamente un'azienda alle call

## Contesto
È presente una tabella denominata `AziendeNonContattabili`, una sorta di black list in cui manualmente NSA ci fa inserire dei nominativi che non vogliono vengano contattati dal contact center. Per ogni nominativo bloccato viene specificata anche la motivazione del blocco. Successivamente, nella SP.PrepareDataToReadModel che va a calcolare il calderone delle `AziendeContattabili` (che poi vengono inserite nell'omonima tabella), su cui vengono eseguiti i filtri di Claudia del contact center, tra le varie scremature vengono ovviamente scremate anche le aziende non contattabili.

## Procedimento
- recuperare l'azienda in questione (tipicamente da taxCode che ci riferiscono) 
```sql
select * from Companies where TaxCode = 'XXX'
```
- recuperare l'id della motivazione del blocco (da ora in poi `YYY`) tra l'elenco delle possibili motivazioni, verificando che la motivazione indicata sia abilitata (proprietà `Enabled`), altrimenti notificare nell'assistenza che la motivazione fornita non è più abilitata
```sql
SELECT * FROM MotivazioniBloccoAziendeContattabili WHERE [Enabled] = 1
```
- se la motivazione è abilitata, eseguire la seguente query 
```sql 
BEGIN TRANSACTION

DECLARE @TaxCode VARCHAR(20);
DECLARE @IdMotivazioneBlocco INT;

SET @TaxCode = 'XXX';
SET @IdMotivazioneBlocco = YYY;

INSERT INTO AziendeNonContattabili
(
	CompanyId
	, IdMotivazioneBlocco
	, DataBlocco
) 
VALUES
(
	(SELECT Id FROM Companies WHERE TaxCode = @TaxCode)
	, @IdMotivazioneBlocco
	, Getdate()
)
-- Cambiare in COMMIT
ROLLBACK TRANSACTION
```
- Nota: per ogni azienda è possibile impostare al massimo un blocco