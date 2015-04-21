A volte ci viene chiesto di eliminare un bilancio. Per farlo, e' sufficiente rimuovere i relativi elementi dalle tabelle 'BalanceHeaders' e 'BalanceItems'.

Per esempio:

DELETE FROM BalanceItems WHERE BalanceHeaderId='0e3a8321-791e-422a-8f00-a47a00fb77f0'
DELETE FROM BalanceHeaders WHERE Id='0e3a8321-791e-422a-8f00-a47a00fb77f0'

adottando, ovviamente, tutte le cautele e facendo tutti i controlli dovuti al caso.