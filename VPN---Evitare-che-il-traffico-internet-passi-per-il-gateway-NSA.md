# Premessa
Entrando in VPN di NSA, le connessioni di rete transiteranno per il loro gateway (192.168.2.100) come primo hop. Lo si evince eseguendo il comando `tracert` verso un sito qualsiasi, ad esempio `tracert www.google.com`.
```
Traccia instradamento verso www.google.com [142.251.209.4]
su un massimo di 30 punti di passaggio:

  1    44 ms    48 ms    54 ms  192.168.2.100  <-- gateway di NSA
  2    ...      ...      ...
```

Questo può comportare dei problemi:
- La latenza durante la navigazione internet aumenta;
- La navigazione verso alcuni siti è bloccata a causa di policy aziendali di NSA;
- Al momento dell'ingresso in VPN, tutte le connessioni attive vengono resettate. Una call Slack già in corso, ad esempio, viene interrotta.

# Causa
Nonappena si entra in VPN, Windows aggiunge alla tabella di routing una regola _catch-all_ (mask 0.0.0.0) che è responsabile dell'instradamento verso il gateway di NSA. Lo si può verificare lanciando il comando `route print`. In questo esempio è la seconda in elenco, cioè quella legata all'interfaccia `192.168.2.107`.
```
[omissis]

IPv4 Tabella route
===========================================================================
Route attive:
     Indirizzo rete             Mask          Gateway     Interfaccia Metrica
          0.0.0.0          0.0.0.0    192.168.1.254      192.168.1.7   4482    <--- Verso il mio gateway
          0.0.0.0          0.0.0.0         On-link     192.168.2.107     36    <--- Verso gateway di NSA
```

Avendo un valore molto basso di `Metrica` (in questo caso 36) avrà la priorità su altre route preesistenti.
La soluzione quindi consiste nel fare in modo che Windows non aggiunga questa route all'atto dell'entrata in VPN.

# Soluzione
1\. Da Windows, aprire le connessioni di rete.

<img src="https://user-images.githubusercontent.com/97305465/179713977-3bb805e7-dd1f-46b9-aa1e-6039d99db3a8.png" width="400">

2\. Fare tasto destro, Proprietà sulla connessione VPN a NSA.

<img src="https://user-images.githubusercontent.com/97305465/179714270-3c95b398-0fb5-41e1-9d43-bb70d297c35a.png" width="400">

3\. Cliccare Rete, Protocollo Internet versione 4 (TCP/IP), Proprietà

<img src="https://user-images.githubusercontent.com/97305465/179723344-289b4782-e983-4ef2-b9a9-1f1c8bb11bb7.png" width="400">

4\. Cliccare Avanzate... e togliere la spunta da _Usa gateway predefinito sulla rete remota_. Premere OK per confermare.

<img src="https://user-images.githubusercontent.com/97305465/179723656-787076a1-1381-480c-a8cf-a504518ccc29.png" width="400">

6\. Disconnettersi e ricollegarsi alla VPN, poi lanciare di nuovo il comando `route print` per verificare che la regola sia sparita.

```
[omissis]

IPv4 Tabella route
===========================================================================
Route attive:
     Indirizzo rete             Mask          Gateway     Interfaccia Metrica
          0.0.0.0          0.0.0.0    192.168.1.254      192.168.1.7   4482    <--- Resta solo la regola di default verso il mio gateway
```

7\. A questo punto, però, le macchine di NSA non saranno più raggiungibili. Quindi è necessario aggiungere a mano le regole di routing per ripristinare il traffico verso i server NSA. Per prima cosa, eseguire di nuovo `route print` mentre si è connessi alla VPN e prestare attenzione alla prima parte dell'output, in cui sono elencate le varie interfacce e annotare l'id della VPN NSA. In questo caso è il valore `45`.
```
===========================================================================
Elenco interfacce
 17...f0 2f 74 1c 58 7c ......Hyper-V Virtual Ethernet Adapter #2
 45...........................NSA
  1...........................Software Loopback Interface 1
 ...
===========================================================================
```

8\. Aprire il prompt dei comandi con privilegi di amministratore ed eseguire i seguenti comandi per aggiungere le regole verso le sottoreti in cui sono presenti i server di NSA. **Importante** sostituire l'id dell'interfaccia con quello ottenuto al punto precedente. In questo esempio è `45` e si trova in fondo a ciascun comando (if significa interface).
```
route -p add 172.16.0.0 mask 255.240.0.0 0.0.0.0 if 45
route -p add 192.168.1.0 mask 255.255.255.0 0.0.0.0 if 45
route -p add 192.168.201.0 mask 255.255.255.0 0.0.0.0 if 45
route -p add 192.168.254.0 mask 255.255.255.0 0.0.0.0 if 45
route -p add 192.168.168.0 mask 255.255.255.0 0.0.0.0 if 45
```
Eseguire questi comandi creerà le regole nella tabella tabella di routing. È possibile verificare la loro presenza rieseguendo di nuovo `route print` e cercandole nel suo output.

> Il parametro `-p` rende la regola persistente, cioè risulterà presente anche dopo un riavvio del PC. Se si preferisce fare delle prove, allora si può omettere il parametro `-p` e le regole aggiunte in questo modo scompariranno dopo un riavvio.

Potrebbe essere necessario aggiungere ulteriori regole, ad esempio quando NSA rende disponibile un nuovo server in una sottorete diversa oppure quando ci si integra con servizi di terze parti che attuano ip-filtering e perciò si aspettano connessioni provenienti dalla rete locale NSA (vedi il caso dell'integrazione con Panda).

Nel caso si avessero dei ripensamenti e si volessero eliminare le regole aggiunte sopra, eseguire i comandi:
```
route delete 172.16.0.0 mask 255.240.0.0 0.0.0.0
route delete 192.168.1.0 mask 255.255.255.0 0.0.0.0
route delete 192.168.201.0 mask 255.255.255.0 0.0.0.0
route delete 192.168.254.0 mask 255.255.255.0 0.0.0.0
route delete 192.168.168.0 mask 255.255.255.0 0.0.0.0
```

# Verifica
Per verificare che tutto funzioni correttamente:

1\. eseguire di nuovo il comando `tracert www.google.com` e verificare che il primo hop sia il proprio gateway
```
Traccia instradamento verso www.google.com [142.250.203.100]
su un massimo di 30 punti di passaggio:

  1    <1 ms    <1 ms    <1 ms  192.168.1.254  <-- Mio gateway
```

2\. aprire nel browser una qualsiasi delle applicazioni NSA e verificare che si veda correttamente. Inoltre, provare a collegarsi al db RobinHood da Sql Server Management Studio o a uno dei DB Mongo.