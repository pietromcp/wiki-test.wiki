In data 24/09/2020 è stato dismesso l'acceso esterno alla rete Nsa del portale BVS.       
Il portale (sia di produzione sia di test) è ancora raggiunbile dalla rete interna ([qui i link](https://gitlab.com/codiceplastico/NsaGroup/backlog-nsa/-/wikis/Elenco-applicativi))

Gli step eseguiti sono stati:

- disattivazione utenze banca di accesso al portale (db `bvs` cancellazione documenti da collection Mongo `utenti`)

- RABBIT 192.168.1.158 - VH gesfin1      
    - cancellazione binding di tutti i messaggi (`GesFin.ChangeTracking.Global.Messages:ICompanyFileExtensionRowModified_v1`, `GesFin.ChangeTracking.Global.Messages:ICompanyFileRowModified_v1`, `GesFin.ChangeTracking.Global.Messages:IListReportBancheRowModified_v1`) della coda `bankBVS.integration.shovel`
    - eliminazione coda `bankBVS.integration.shovel`    
    -  cancellazione shovel `gesfin1ToBankBVS_integration`  
```
{gesfin1ToBankBVS_integration,
      [{sources, [{broker,"amqp://guest@/gesfin1"}, {declarations, [{'queue.declare', [{queue, <<"bankBVS.integration.shovel">>}, durable]}]}]},
       {destinations, [{broker, "amqp://bvs:bvs_prod@192.168.1.104/bank.BVS"}, {declarations, [{'exchange.declare', [{exchange, <<"integration">>}, {type, <<"fanout">>}, durable]}]}]},
       {queue, <<"bankBVS.integration.shovel">>},
       {ack_mode, on_confirm},
       {publish_properties, [{delivery_mode, 2}]},
       {publish_fields, [{exchange, <<"integration">>}]},
       {reconnect_delay, 5}
      ]}
```    

- RABBIT 192.168.1.104       
     - eliminazione virtual host `bank.BVS` 
     - cancellazione utente `bvs`

- eliminazione servizio `GesFin.Banks.BVS.Integration` (VM .146) 

- cancellazione configurazione IIS per binding indirizzo https://sviluppo.bvsnsa.it 

- configurazione IIS per binding su nuovo indirizzo http

- cancellazione BVS dalle banche abilitate al portale (migration 878 - db robinhood)