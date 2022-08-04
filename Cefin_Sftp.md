L'interfacciamento con i servizi Cefin e Sefin prevede l'invio di determinati file ai rispettivi server SFTP. Nel caso sia necessario accedere a tali server SFTP per verifiche manuali, si possono usare due modalità.

## 1. Accesso con FileZilla (Cefin e Sefin)
È disponibile sul server 192.168.1.115 (PRODSQL03) il client FileZilla, in cui è stato configurato l'accesso. Nel suo Site Manager sono presenti due configurazioni:
 * **MOL** per accesso a Cefin. La chiave privata usata per l'accesso si trova sul medesimo server, nella cartella `D:\Services\CertificatoFtp`;
 * **SEFIN - CR** per accesso a Sefin. L'accesso avviene con password.

## 2. Accesso da riga di comando (solo Cefin)
Sul server 192.168.1.111 (TESTMASTER01.nsa.local), nella directory `~/sftp` (cioè `/home/codiceplastico/sftp`) è presente lo script bash `connect` che stabilirà una connessione al server SFTP di Cefin. Segue un esempio:
```
cd sftp
./connect
```

