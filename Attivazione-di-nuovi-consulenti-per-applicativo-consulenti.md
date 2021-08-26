## Dati necessari
 - id consulente 
 - email consulente
 - account gmail del consulente (deve essere già stato configurato da NSA)

## Istruzioni
**1 - Generare il token per il GoogleCalendar**  
Vedi wiki:  
[[Gesfin/TokenGoogleCalendar]]

**2 - Configurare il nuovo consulente su Gesdoc (per generazione offerta fuori sede)**  
 - collegarsi al database `gesfin` di produzione (che è il database del progetto Gesdoc - Raccolta documenti)
 - aggiungere nuovo record alla collection `consulenti`, impostando:
   * `_id` (uguale a quello impostato sul db sql), 
   * `Nominativo` (concatenare cognome e nome), 
   * `Email` (impostare la mail di nsa, non la mail del calendario google), 
   * `Societa` (impostare NSA)

**3 - Abilitare il consulente per il nuovo applicativo consulenti**  
Nel db mongo `caiman` del nuovo applicativo consulenti inserire un nuovo documento nella collection `users`.  
Query utile per generare il json:
```sql
DECLARE 
	@Email varchar(255)
	, @ConsultantId int

SET @Email = '{Email}'
SET @ConsultantId = 123

DECLARE @MyDate nvarchar(max)
SET @MyDate =
	(      
		SELECT 
			  datediff(second, '1970-01-01T00:00:00.000', sysdatetime()) AS [Value]
			, CAST(sysdatetime() AS varchar(36)) AS [Description]
		FOR JSON PATH, WITHOUT_ARRAY_WRAPPER
    )

declare @json varchar(max)
set @json = (
SELECT 
      Id AS _id
    , CAST(1 AS BIT) AS IsActive
    , 1 AS [Version]
    , (
        SELECT JSON_QUERY(@MyDate)
     ) AS CreatedAt
    , (
        SELECT JSON_QUERY(@MyDate)
     )  AS UpdatedAt
    , JSON_QUERY 
      (
        (
            SELECT 
				C.Email AS Email
				,C.ConsultantId AS ConsultantId
            FOR JSON PATH , WITHOUT_ARRAY_WRAPPER, INCLUDE_NULL_VALUES
        )
      ) AS [Value]
FROM
(
  SELECT NEWID() as Id, @Email as Email, @ConsultantId as ConsultantId
) C
ORDER BY
    Id
FOR JSON AUTO, WITHOUT_ARRAY_WRAPPER
)

SELECT @json
```

-------

# Vecchie istruzioni 
Utilizzate per attivare un nuovo consulente nel vecchio applicativo desktop (littlejohn)

**1 - generare un'istanza di "parametri sync framework", configurati a partire dal "template sync framework" `consultant_data`, affinché il consulente possa sincronizzare dal proprio applicativo**  
 - Repository `LittleJohn`
 - Aprire la solution `LittleJohn.sln`
 - Aprire il progetto `CodicePlastico.LittleJohn.DbInit`
 - Aggiornare il file "consulenti.txt" con gli id/account (separati da punti e virgola) dei consulenti da attivare. Se più di uno, porli uno sotto l'altro.
 - Aggiornare la stringa connessione nell'app.config affinchè punti al db sql di **produzione**
 - Eseguire il progetto `CodicePlastico.LittleJohn.DbInit` (NB: è corretto che molte parti siano commentate. Eseguire le poche righe scommentate raggiungibili dal main). Questa operazione andrà a creare una nuova riga nella tabella del db sql di produzione `Sync.scope_parameters`