**NOTA: questa attività non dovrebbe più essere richiesta perché abbiamo implementato la possibilità di eliminare un bilancio da UI **

-- bisogna recuperare il BalanceHeaderId da eliminare e assegnare il valore alla variabile @BalanceHeaderId

```
begin transaction

DECLARE @BalanceHeaderId VARCHAR(100)
SET @BalanceHeaderId = 'XXX'

delete from  dbo.BalanceRatingIndexResults where BalanceHeaderId = @BalanceHeaderId
delete from List.ComputeRatings where BalanceId = @BalanceHeaderId
delete from  BalanceItems where BalanceHeaderId = @BalanceHeaderId
delete from BalanceHeaders where Id = @BalanceHeaderId
delete from ControlloManualeCriticitaBilanci where BalanceHeaderId = @BalanceHeaderId

rollback transaction
```