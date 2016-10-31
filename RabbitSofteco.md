Shovel (dinamici) dalle nostre code di produzione ai loro server di produzione

```
Name					Virtual Host		Source												                Destination
softeco-balances		softeco				amqp://softeco_prod@/softeco	GesfinBalancesQueue  (queue)		amqp://GESFINUSER:caruuanasa@40.114.242.7	GesfinBalancesQueue (exchange)
softeco-companies		softeco 			amqp://softeco_prod@/softeco	GesfinCompaniesQueue (queue)		amqp://GESFINUSER:caruuanasa@40.114.242.7	GesfinCompaniesQueue (exchange)
```

Shovel (dinamici) dalle nostre code di produzione ai loro server di pre-produzione

```
Name					        Virtual Host		Source												                Destination
softeco-balances-preprod		softeco				amqp://softeco_prod@/softeco	GesfinBalancesQueue  (queue)		amqp://GESFINUSER:caruuanasa@13.80.67.179	GesfinBalancesQueue (exchange)
softeco-companies-preprod		softeco 			amqp://softeco_prod@/softeco	GesfinCompaniesQueue (queue)		amqp://GESFINUSER:caruuanasa@13.80.67.179	GesfinCompaniesQueue (exchange)
```