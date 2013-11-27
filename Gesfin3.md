**PROD**
192.168.1.132:27200  → Mongo  
192.168.1.158   (porta 8080) IIS 
         "             (porta 80) Web
         "              scan

**TEST**
192.168.1.147:27200  → Mongo  (Mongo gira come servizio chiamato "Gesfin3". Sullo stesso server gira anche mongod di G2)
192.168.1.162   (porta 8080) IIS 
         "             (porta 80) Web
         "              scan


Marco Zanaglio: 339/1665178