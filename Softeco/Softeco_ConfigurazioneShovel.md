Shovel (dinamici) dalle nostre code di produzione ai loro server di produzione

```
Name					Virtual Host		Source												                Destination
softeco-balances		softeco				amqp://softeco@/softeco	Prod_Balances  (queue)		amqp://GESFINUSER:caruuanasa@104.40.209.73	GesfinBalancesQueue (exchange)
softeco-companies		softeco 			amqp://softeco@/softeco	Prod_Companies (queue)		amqp://GESFINUSER:caruuanasa@104.40.209.73	GesfinCompaniesQueue (exchange)
```

Shovel (dinamici) dalle nostre code di produzione ai loro server di pre-produzione

```
Name					        Virtual Host		Source												                Destination
softeco-balances-preprod		softeco				amqp://softeco@/softeco	PreProd_Balances  (queue)		amqp://GESFINUSER:caruuanasa@13.80.67.179	GesfinBalancesQueue (exchange)
softeco-companies-preprod		softeco 			amqp://softeco@/softeco	PreProd_Companies (queue)		amqp://GESFINUSER:caruuanasa@13.80.67.179	GesfinCompaniesQueue (exchange)
```