-- bisogna recuperare il BalanceHeaderId da eliminare e assegnare il valore alla variabile @BalanceHeaderId

begin transaction

DECLARE @BalanceHeaderId VARCHAR(100)
SET @BalanceHeaderId = 'ACA3A191-331B-4D9B-94F4-A30800F3C8C6'

delete from  dbo.BalanceRatingIndexResults where BalanceHeaderId = @BalanceHeaderId
delete from List.ComputeRatings where BalanceId = @BalanceHeaderId
delete from  BalanceItems where BalanceHeaderId = @BalanceHeaderId
delete from BalanceHeaders where Id = @BalanceHeaderId

rollback transaction