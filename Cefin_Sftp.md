L'interfacciamento con i servizi Cefin e Sefin prevede l'invio di determinati file ai rispettivi server SFTP. Nel caso sia necessario accedere a tali server SFTP per verifiche manuali, si possono usare due modalità.

## 1. Accesso con FileZilla (Cefin e Sefin)
È disponibile sul server 192.168.1.115 (PRODSQL03) il client FileZilla, in cui è stato configurato l'accesso (denominato "MOL", in uniformità a come era stato definito sul server 192.168.1.131, ora dismesso) che viene utilizzato per effettuare velocemente le verifiche sugli SFTP con cui ci interfacciamo, ovvero Cefin e Sefin.

Il certificato utilizzato per la connessione si trova sul medesimo server, nella folder `D:\Services\CertificatoFtp`

## Accesso da riga di comando (Cefin)
Sul server 192.168.1.111 (TESTMASTER01.nsa.local), nella directory `~/sftp` (cioè `/home/codiceplastico/sftp`) è presente lo script bash `connect` che stabilirà una connessione al server SFTP di Cefin. Segue un esempio:
```
cd sftp
./connect
```

