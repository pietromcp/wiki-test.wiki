**Marketing -> G1**

```
    {marketingToGesfin1_integration,
      [{sources, [{broker,"amqp://guest@/marketing"}, {declarations, [{'queue.declare', [{queue, <<"gesfin1.integration.shovel">>}, durable]}]}]},
       {destinations, [{broker, "amqp://guest@/gesfin1"}, {declarations, [{'exchange.declare', [{exchange, <<"integration">>}, {type, <<"fanout">>}, durable]}]}]},
       {queue, <<"gesfin1.integration.shovel">>},
       {ack_mode, on_confirm},
       {publish_properties, [{delivery_mode, 2}]},
	   {publish_fields, [{exchange, <<"integration">>}]},
       {reconnect_delay, 5}
      ]},
```

**G1 -> Marketing**

```
	{gesfin1ToMarketing_integration,
      [{sources, [{broker,"amqp://guest@/gesfin1"}, {declarations, [{'queue.declare', [{queue, <<"marketing.integration.shovel">>}, durable]}]}]},
       {destinations, [{broker, "amqp://marketing:marketing_test@192.168.1.174/marketing"}, {declarations, [{'exchange.declare', [{exchange, <<"integration">>}, {type, <<"fanout">>}, durable]}]}]},
       {queue, <<"marketing.integration.shovel">>},
       {ack_mode, on_confirm},
       {publish_properties, [{delivery_mode, 2}]},
	   {publish_fields, [{exchange, <<"integration">>}]},
       {reconnect_delay, 5}
      ]},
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
       ]},
```

**GesDoc -> G1**

```
    {gesfinFullToGesfin1_integration,
      [{sources, [{broker,"amqp://guest@/gesfin.full"}, {declarations, [{'queue.declare', [{queue, <<"gesfin1.integration.shovel">>}, durable]}]}]},
       {destinations, [{broker, "amqp://guest@/gesfin1"}, {declarations, [{'exchange.declare', [{exchange, <<"integration">>}, {type, <<"fanout">>}, durable]}]}]},
       {queue, <<"gesfin1.integration.shovel">>},
       {ack_mode, on_confirm},
       {publish_properties, [{delivery_mode, 2}]},
	   {publish_fields, [{exchange, <<"integration">>}]},
       {reconnect_delay, 5}
      ]}
      
```

**G1 -> GesDoc**

```
  {gesfin1ToGesfinFull_integration,
      [{sources, [{broker,"amqp://guest@/gesfin1"}, {declarations, [{'queue.declare', [{queue, <<"gesfinFull.integration.shovel">>}, durable]}]}]},
       {destinations, [{broker, "amqp://guest@/gesfin.full"}, {declarations, [{'exchange.declare', [{exchange, <<"integration">>}, {type, <<"fanout">>}, durable]}]}]},
       {queue, <<"gesfinFull.integration.shovel">>},
       {ack_mode, on_confirm},
       {publish_properties, [{delivery_mode, 2}]},
	   {publish_fields, [{exchange, <<"integration">>}]},
       {reconnect_delay, 5}
      ]},

 {gesfin1ToGesfinFull_integrationMetadata,
      [{sources, [{broker,"amqp://guest@/gesfin1"}, {declarations, [{'queue.declare', [{queue, <<"gesfinFull.integrationMetadata.shovel">>}, durable]}]}]},
       {destinations, [{broker, "amqp://guest@/gesfin.full"}, {declarations, [{'exchange.declare', [{exchange, <<"integration.metadata">>}, {type, <<"fanout">>}, durable]}]}]},
       {queue, <<"gesfinFull.integrationMetadata.shovel">>},
       {ack_mode, on_confirm},
       {publish_properties, [{delivery_mode, 2}]},
	   {publish_fields, [{exchange, <<"integration.metadata">>}]},
       {reconnect_delay, 5}
      ]}
  
```

**G1 -> Softeco**

```
{gesfin1ToSofteco_bridge,
      [{sources, [{broker,"amqp://guest@/gesfin1"}, {declarations, [{'queue.declare', [{queue, <<"softeco.bridge.shovel">>}, durable]}]}]},
       {destinations, [{broker, "amqp://softeco_test:softeco_test@192.168.1.174/softeco"}, {declarations, [{'exchange.declare', [{exchange, <<"bridge">>}, {type, <<"fanout">>}, durable]}]}]},
      {queue, <<"softeco.bridge.shovel">>},
       {ack_mode, on_confirm},
       {publish_properties, [{delivery_mode, 2}]},
       {publish_fields, [{exchange, <<"bridge">>}]},
       {reconnect_delay, 5}
      ]},

	{gesfin1ToSofteco_cache,
      [{sources, [{broker,"amqp://guest@/gesfin1"}, {declarations, [{'queue.declare', [{queue, <<"softeco.cache.shovel">>}, durable]}]}]},
       {destinations, [{broker, "amqp://softeco_test:softeco_test@192.168.1.174/softeco"}, {declarations, [{'exchange.declare', [{exchange, <<"cache">>}, {type, <<"fanout">>}, durable]}]}]},
       {queue, <<"softeco.cache.shovel">>},
       {ack_mode, on_confirm},
       {publish_properties, [{delivery_mode, 2}]},
       {publish_fields, [{exchange, <<"cache">>}]},
       {reconnect_delay, 5}
      ]}
```