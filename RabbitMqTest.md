**Marketing -> G1**

```
{mktgtog1,
      [{sources, [{broker,"amqp://guest@/marketing"},
					     {declarations, [
                     {'queue.declare', [{queue, <<"marketing.shovel">>}, durable]},
                     {'exchange.declare', [{exchange, <<"GesFin.Marketing.Messages:ICampaignModified_v1">>}, {type, <<"fanout">>}, durable]},
                     {'exchange.declare', [{exchange, <<"GesFin.Marketing.Web.Messages:CampaignModified">>}, {type, <<"fanout">>}, durable]},
                     {'exchange.bind', [{source, <<"GesFin.Marketing.Web.Messages:CampaignModified">>}, {destination, <<"GesFin.Marketing.Messages:ICampaignModified_v1">>}]},
                     {'queue.bind', [{exchange, <<"GesFin.Marketing.Messages:ICampaignModified_v1">>}, {queue, <<"marketing.shovel">>}]}
                  ]}]},
       {destinations, [{broker, "amqp://guest@/gesfin1"},
                     {declarations, [ 
                        {'exchange.declare', [{exchange, <<"GesFin.Marketing.Messages:ICampaignModified_v1">>}, {type, <<"fanout">>}, durable]}
                  ]}]},
       {queue, <<"marketing.shovel">>},
       {ack_mode, on_confirm},
       {publish_properties, [{delivery_mode, 2}]},
       {publish_fields, [{exchange, <<"GesFin.Marketing.Messages:ICampaignModified_v1">>}]},
       {reconnect_delay, 5}
      ]}
```

**GesDoc -> Kofax**

```
{gesdoctokofax,
         [{sources, [{broker,"amqp://guest@/gesfin.full"},
                       {declarations, [
                        {'queue.declare', [{queue, <<"kofax.shovel">>}, durable]},
                        {'exchange.declare', [{exchange, <<"GesFin.Consumers:ActivateKofaxProcessCommand">>}, {type, <<"fanout">>}, durable]},
                        {'queue.bind', [{exchange, <<"GesFin.Consumers:ActivateKofaxProcessCommand">>}, {queue, <<"kofax.shovel">>}]}
                     ]}]},
          {destinations, [{broker, "amqp://guest@/gesfin3"},
                        {declarations, [
                        {'queue.declare', [{queue, <<"metadata">>}, durable]}, 
                        {'exchange.declare', [{exchange, <<"GesFin.Consumers:ActivateKofaxProcessCommand">>}, {type, <<"fanout">>}, durable]},
                        {'queue.bind', [{exchange, <<"GesFin.Consumers:ActivateKofaxProcessCommand">>}, {queue, <<"metadata">>}]}
                     ]}]},
          {queue, <<"kofax.shovel">>},
          {ack_mode, on_confirm},
          {publish_properties, [{delivery_mode, 2}]},
          {publish_fields, [{exchange, <<"GesFin.Consumers:ActivateKofaxProcessCommand">>}]},
          {reconnect_delay, 5}
       ]}
```

**GesDoc -> G1**

```
{gesdoctog1_IDocumentModified,
      [{sources, [{broker,"amqp://guest@/gesfin.full"},
                         {declarations, [
                    {'queue.declare', [{queue, <<"gesfin.full.shovel">>}, durable]},
                    {'exchange.declare', [{exchange, <<"GesFin.Integration.Messages:IDocumentModified_v1">>}, {type, <<"fanout">>}, durable]},
                    {'queue.bind', [{exchange, <<"GesFin.Integration.Messages:IDocumentModified_v1">>}, {queue, <<"gesfin.full.shovel">>}]}
                 ]}]},
      {destinations, [{broker, "amqp://guest@/gesfin1"},
                  {declarations, [
                   {'queue.declare', [{queue, <<"integration">>}, durable]}, 
                   {'exchange.declare', [{exchange, <<"GesFin.Integration.Messages:IDocumentModified_v1">>}, {type, <<"fanout">>}, durable]},
                   {'queue.bind', [{exchange, <<"GesFin.Integration.Messages:IDocumentModified_v1">>}, {queue, <<"integration">>}]}
                 ]}]},
      {queue, <<"gesfin.full.shovel">>},
      {ack_mode, on_confirm},
      {publish_properties, [{delivery_mode, 2}]},
      {publish_fields, [{exchange, <<"GesFin.Integration.Messages:IDocumentModified_v1">>}]},
      {reconnect_delay, 5}
     ]},

{gesdoctog1_IActiveDossierModified,
     [{sources, [{broker,"amqp://guest@/gesfin.full"},
                   {declarations, [
                    {'queue.declare', [{queue, <<"gesfin.full.shovel">>}, durable]},
                    {'exchange.declare', [{exchange, <<"GesFin.Integration.Messages:IActiveDossierModified_v1">>}, {type, <<"fanout">>}, durable]},
                    {'queue.bind', [{exchange, <<"GesFin.Integration.Messages:IActiveDossierModified_v1">>}, {queue, <<"gesfin.full.shovel">>}]}
                 ]}]},
      {destinations, [{broker, "amqp://guest@/gesfin1"},
                    {declarations, [
                    {'queue.declare', [{queue, <<"integration">>}, durable]}, 
                    {'exchange.declare', [{exchange, <<"GesFin.Integration.Messages:IActiveDossierModified_v1">>}, {type, <<"fanout">>}, durable]},
                    {'queue.bind', [{exchange, <<"GesFin.Integration.Messages:IActiveDossierModified_v1">>}, {queue, <<"integration">>}]}
                 ]}]},
      {queue, <<"gesfin.full.shovel">>},
      {ack_mode, on_confirm},
      {publish_properties, [{delivery_mode, 2}]},
      {publish_fields, [{exchange, <<"GesFin.Integration.Messages:IActiveDossierModified_v1">>}]},
      {reconnect_delay, 5}
     ]},

     {gesdoctog1_IDraftModified,
      [{sources, [{broker,"amqp://guest@/gesfin.full"},
                         {declarations, [
                    {'queue.declare', [{queue, <<"gesfin.full.shovel">>}, durable]},
                    {'exchange.declare', [{exchange, <<"GesFin.Integration.Messages:IDraftModified_v1">>}, {type, <<"fanout">>}, durable]},
                    {'queue.bind', [{exchange, <<"GesFin.Integration.Messages:IDraftModified_v1">>}, {queue, <<"gesfin.full.shovel">>}]}
                 ]}]},
      {destinations, [{broker, "amqp://guest@/gesfin1"},
                  {declarations, [
                   {'queue.declare', [{queue, <<"integration">>}, durable]}, 
                   {'exchange.declare', [{exchange, <<"GesFin.Integration.Messages:IDraftModified_v1">>}, {type, <<"fanout">>}, durable]},
                   {'queue.bind', [{exchange, <<"GesFin.Integration.Messages:IDraftModified_v1">>}, {queue, <<"integration">>}]}
                 ]}]},
      {queue, <<"gesfin.full.shovel">>},
      {ack_mode, on_confirm},
      {publish_properties, [{delivery_mode, 2}]},
      {publish_fields, [{exchange, <<"GesFin.Integration.Messages:IDraftModified_v1">>}]},
      {reconnect_delay, 5}
     ]},
      
```

**ACL -> GesDoc**

```
 {g1togesdoc_IBankModified,
      [{sources, [{broker,"amqp://guest@/gesfin1"},
                    {declarations, [
                     {'queue.declare', [{queue, <<"gesfin1.shovel">>}, durable]},
                     {'exchange.declare', [{exchange, <<"CodicePlastico.RobinHood.ACL.Messages:IBankModified_v1">>}, {type, <<"fanout">>}, durable]},
                     {'queue.bind', [{exchange, <<"CodicePlastico.RobinHood.ACL.Messages:IBankModified_v1">>}, {queue, <<"gesfin1.shovel">>}]}
                  ]}]},
       {destinations, [{broker, "amqp://guest@/gesfin.full"},
                     {declarations, [
         {'queue.declare', [{queue, <<"gesdoc.integration">>}, durable]}, 
                        {'exchange.declare', [{exchange, <<"CodicePlastico.RobinHood.ACL.Messages:IBankModified_v1">>}, {type, <<"fanout">>}, durable]},
         {'queue.bind', [{exchange, <<"CodicePlastico.RobinHood.ACL.Messages:IBankModified_v1">>}, {queue, <<"gesdoc.integration">>}]}
                  ]}]},
       {queue, <<"gesfin1.shovel">>},
       {ack_mode, on_confirm},
       {publish_properties, [{delivery_mode, 2}]},
       {publish_fields, [{exchange, <<"CodicePlastico.RobinHood.ACL.Messages:IBankModified_v1">>}]},
       {reconnect_delay, 5}
      ]},

      {g1togesdoc_IBankSubsidiaryModified,
      [{sources, [{broker,"amqp://guest@/gesfin1"},
                    {declarations, [
                     {'queue.declare', [{queue, <<"gesfin1.shovel">>}, durable]},
                     {'exchange.declare', [{exchange, <<"CodicePlastico.RobinHood.ACL.Messages:IBankSubsidiaryModified_v1">>}, {type, <<"fanout">>}, durable]},
                     {'queue.bind', [{exchange, <<"CodicePlastico.RobinHood.ACL.Messages:IBankSubsidiaryModified_v1">>}, {queue, <<"gesfin1.shovel">>}]}
                  ]}]},
       {destinations, [{broker, "amqp://guest@/gesfin.full"},
                     {declarations, [
         {'queue.declare', [{queue, <<"gesdoc.integration">>}, durable]}, 
                        {'exchange.declare', [{exchange, <<"CodicePlastico.RobinHood.ACL.Messages:IBankSubsidiaryModified_v1">>}, {type, <<"fanout">>}, durable]},
         {'queue.bind', [{exchange, <<"CodicePlastico.RobinHood.ACL.Messages:IBankSubsidiaryModified_v1">>}, {queue, <<"gesdoc.integration">>}]}
                  ]}]},
       {queue, <<"gesfin1.shovel">>},
       {ack_mode, on_confirm},
       {publish_properties, [{delivery_mode, 2}]},
       {publish_fields, [{exchange, <<"CodicePlastico.RobinHood.ACL.Messages:IBankSubsidiaryModified_v1">>}]},
       {reconnect_delay, 5}
      ]},

      {g1togesdoc_ICompanyFileModified,
      [{sources, [{broker,"amqp://guest@/gesfin1"},
                    {declarations, [
                     {'queue.declare', [{queue, <<"gesfin1.shovel">>}, durable]},
                     {'exchange.declare', [{exchange, <<"CodicePlastico.RobinHood.ACL.Messages:ICompanyFileModified_v1">>}, {type, <<"fanout">>}, durable]},
                     {'queue.bind', [{exchange, <<"CodicePlastico.RobinHood.ACL.Messages:ICompanyFileModified_v1">>}, {queue, <<"gesfin1.shovel">>}]}
                  ]}]},
       {destinations, [{broker, "amqp://guest@/gesfin.full"},
                     {declarations, [
         {'queue.declare', [{queue, <<"gesdoc.integration">>}, durable]}, 
                        {'exchange.declare', [{exchange, <<"CodicePlastico.RobinHood.ACL.Messages:ICompanyFileModified_v1">>}, {type, <<"fanout">>}, durable]},
         {'queue.bind', [{exchange, <<"CodicePlastico.RobinHood.ACL.Messages:ICompanyFileModified_v1">>}, {queue, <<"gesdoc.integration">>}]}
                  ]}]},
       {queue, <<"gesfin1.shovel">>},
       {ack_mode, on_confirm},
       {publish_properties, [{delivery_mode, 2}]},
       {publish_fields, [{exchange, <<"CodicePlastico.RobinHood.ACL.Messages:ICompanyFileModified_v1">>}]},
       {reconnect_delay, 5}
      ]}
```