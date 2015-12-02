A volte ci viene chiesto di eliminare un bilancio. Per farlo, e' sufficiente rimuovere i relativi elementi dalle tabelle 'BalanceHeaders' e 'BalanceItems'.

Per esempio:

DELETE FROM BalanceItems WHERE BalanceHeaderId='0e3a8321-791e-422a-8f00-a47a00fb77f0'
DELETE FROM BalanceHeaders WHERE Id='0e3a8321-791e-422a-8f00-a47a00fb77f0'

adottando, ovviamente, tutte le cautele e facendo tutti i controlli dovuti al caso.

------------------------------------------------

02/12/2015: Le due query sopra indicate non sono sufficienti. La query che utilizzo io (Vale) è la seguente:

begin transaction A1

DECLARE @BalanceHeaderId VARCHAR(100)
SET @BalanceHeaderId = 'ACA3A191-331B-4D9B-94F4-A30800F3C8C6'

delete from  dbo.BalanceRatingIndexResults where BalanceHeaderId = @BalanceHeaderId
delete from List.ComputeRatings where BalanceId = @BalanceHeaderId
delete from  BalanceItems where BalanceHeaderId = @BalanceHeaderId
delete from BalanceHeaders where Id = @BalanceHeaderId

rollback transaction A1