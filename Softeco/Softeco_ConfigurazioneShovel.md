Shovel (dinamici) dalle nostre code di produzione ai loro server di pre/produzione (ultimo aggiornamento avvenuto contestualmente alla issue https://github.com/CodicePlastico/backlog-nsa/issues/5815); 


| VH         | Nome shovel               | Sorgente (VH)             | Sorgente (coda)           | Destinazione (VH)                                                 | Destinazione (exchange)|
|------------|---------------------------|---------------------------|---------------------------|-------------------------------------------------------------------|------------------------|
| softeco	 | softeco-aladocuments-prod | amqp://softeco@/softeco	 | Prod_AlaDocuments (queue) | amqp://ALArabbitMQ:codiceplastico2%402%40@192.168.1.88/ALAhost	 | ALAex_prod (exchange)  |  
| softeco	 | softeco-balances-preprod-vip1 | amqp://softeco@/softeco	 | PreProd_Balances_VIP1 (queue) | amqp://cp_vip:codicepl%40stico2022@192.168.1.66/vip	 | vip_dev_balance (exchange) |  
| softeco	 | softeco-balances-preprod-vip2 | amqp://softeco@/softeco	 | PreProd_Balances_VIP2 (queue) | amqp://VIP2rabbitMQ:VIP2rabbitMQ@192.168.1.108/VIP2host	 | VIP2_exch (exchange) |  
| softeco	 | softeco-balances-vip1 | amqp://softeco@/softeco	 | Prod_Balances_VIP1 (queue) | amqp://cp_vip:codicepl%40stico2022@192.168.1.66/vip	 | exchange | vip_internal_balance (exchange) |  
| softeco	 | softeco-balances-vip2 | amqp://softeco@/softeco	 | Prod_Balances_VIP2 (queue) | amqp://VIP2rabbitMQ:VIP2rabbitMQ%40@192.168.1.151/VIP2host	 | VIP2_exch (exchange) |  
| softeco	 | softeco-companies-preprod-vip1 | amqp://softeco@/softeco	 | PreProd_Companies_VIP1 (queue) | amqp://cp_vip:codicepl%40stico2022@192.168.1.66/vip	 | vip_dev_company (exchange) |  
| softeco	 | softeco-companies-vip1 | amqp://softeco@/softeco	 | Prod_Companies_VIP1 (queue) | amqp://cp_vip:codicepl%40stico2022@192.168.1.66/vip	 | vip_internal_company (exchange) |  
| softeco	 | softeco-documents-preprod-vip1 | amqp://softeco@/softeco	 | PreProd_Documents_VIP1 (queue) | amqp://cp_vip:codicepl%40stico2022@192.168.1.66/vip	 | vip_dev_document (exchange) |  
| softeco	 | softeco-documents-vip1 | amqp://softeco@/softeco	 | Prod_Documents_VIP1 (queue) | amqp://cp_vip:codicepl%40stico2022@192.168.1.66/vip	 | vip_internal_document (exchange) |  
| softeco	 | softeco-policies-preprod-vip1 | amqp://softeco@/softeco	 | PreProd_Policies_VIP1 (queue) | amqp://cp_vip:codicepl%40stico2022@192.168.1.66/vip	 | vip_dev_policy (exchange) |  
| softeco	 | softeco-policies-vip1 | amqp://softeco@/softeco	 | Prod_Policies_VIP1 (queue) | amqp://cp_vip:codicepl%40stico2022@192.168.1.66/vip	 | vip_internal_policy  (exchange) |