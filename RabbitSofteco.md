Shovel (dinamici) dalle nostre code di produzione ai loro server di produzione

```
Name					Virtual Host		Source												                Destination
softeco-balances		softeco				amqp://softeco_prod@/softeco	GesfinBalancesQueue  (queue)		amqp://GESFINUSER:caruuanasa@40.114.242.7	GesfinBalancesQueue (exchange)
softeco-companies		softeco 			amqp://softeco_prod@/softeco	GesfinCompaniesQueue (queue)		amqp://GESFINUSER:caruuanasa@40.114.242.7	GesfinCompaniesQueue (exchange)
```


