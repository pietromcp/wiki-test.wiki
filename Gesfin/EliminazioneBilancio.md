-- bisogna recuperare il BalanceHeaderId da eliminare e assegnare il valore alla variabile @BalanceHeaderId

```
begin transaction

DECLARE @BalanceHeaderId VARCHAR(100)
SET @BalanceHeaderId = 'XXX'

delete from  dbo.BalanceRatingIndexResults where BalanceHeaderId = @BalanceHeaderId
delete from List.ComputeRatings where BalanceId = @BalanceHeaderId
delete from  BalanceItems where BalanceHeaderId = @BalanceHeaderId
delete from BalanceHeaders where Id = @BalanceHeaderId

rollback transaction
```

** ATTENZIONE **
Quando verrà deployato il ticket 3720 bisognerà aggiornare questo bigino aggiungendo anche anche questa query:
```
delete from ControlloManualeCriticitaBilanci where BalanceHeaderId = @BalanceHeaderId
```