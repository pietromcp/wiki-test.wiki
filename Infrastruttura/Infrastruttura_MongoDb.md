La presente pagina è stata rivista contestualmente all'inserimento delle informazioni relative ai backup dei replica-set.

**I contenuti precedentemente presenti in essa, che mostravano le informazioni sulla topologia dei replic-set aggregandole per server anziché per replic-set, sono disponibili nella sezione *[Vecchia documentazione](#Vecchia-documentazione)***

# Replica-Set
Di seguito le informazioni di infrastruttura relative ai quattro replica-set attualmente in uso.
Ciascun paragrafo riporta come titolo l'id del replica-set, così come configurato tramite `rs.initiate(...)` o `rs.reconfig(...)` ed ottenibile tramite `rs.config()` o `rs.status()`, ed il nome del nodo sul quale gira il relativo nodo *PRIMARY*.

## 27100 - PRODMONGO01
- nodo *PRIMARY*: 192.168.1.133:27100
- nodo *SECONDARY*: 192.168.1.91:27100
- nodo *ARBITER*: 192.168.1.132:27101

## 27300 - PRODMONGO02
- nodo *PRIMARY*: 192.168.1.132:27300
- nodo *SECONDARY*: 192.168.1.133:27300
- nodo *ARBITER*: 192.168.1.91:27301

## 27200 - PRODMONGO03
- nodo *PRIMARY*: 192.168.1.91:27200
- nodo *SECONDARY*: 192.168.1.132:27200
- nodo *ARBITER*: 192.168.1.133:27201

## everest - PRODMONGO04
- nodo *PRIMARY*: 192.168.1.119:27017
- nodo *SECONDARY*: 192.168.1.121:27017
- nodo *ARBITER*: 192.168.1.119:27018

# Backup
Gli script utilizzati per il backup sono versionati in un [repository](https://github.com/CodicePlastico/mongodb-backup) dedicato.
La sincronizzazione degli script verso i server sui cui la loro esecuzione è schedulata avviene, al momento, tramite esecuzione manuale, sui server in questione, del comando `git pull` nella directory in cui gli script sono collocati.

La tabella di seguito riporta, per ciascun replica-set
- il nodo sul quale girano gli script
- la directory nella quale gli script sono collocati e nella quale lanciare `git pull` per aggiornarli
- la cadenza con la quale è schedulata l'esecuzione dei backup (*snapshot* e *delta*)

| Replica-Set | Nodo (secondario) su cui sono schedulati i job di backup | Directory script di backup      | Schedulazione *snapshot* | Schedulazione  *delta*       |
|-------------|----------------------------------------------------------|---------------------------------|--------------------------|------------------------------|
| PRODMONGO01 | 192.168.1.91                                             | F:\tools\scripts\mongodb-backup | giornaliera, 23:00 *     | oraria dalle 8:10 alle 20:10 *|
| PRODMONGO02 | 192.168.1.133                                            | f:\tools\scripts\mongodb-backup | giornaliera, 23:30       | oraria dalle 8:20 alle 20:20 |
| PRODMONGO03 | 192.168.1.132                                            | f:\tools\scripts\mongodb-backup | giornaliera, 21:15       | oraria dalle 7:50 alle 19:50 |
| PRODMONGO04 | 192.168.1.121                                            | d:\tools\scripts\mongodb-backup | giornaliera, 22:30       | oraria dalle 8:34 alle 20:34 |

## Log
I job di backup scrivono log nel file `${SCRIPT_DIR}\logs\mongodb-${REPLICA_SET}-backup.log`, dove `${REPLICA_SET}` è il valore presente nella prima colonna della tabella precedente e `${SCRIPT_DIR}` il valore presente nella terza.

Tali log sono conservati per (al momento) cinque giorni: la rotazione dei log è effettuata da un job schedulato alle 06:30 su ciascuno dei server, la cui configurazione (sotto forma di parametro - il secondo - passato allo script `rotate-mongodb-backup-logs.bat`) permette di configurare il numero di giorni di *retention* (al momento, come già detto, impostata a cinque su tutti i server).

I file di log dei giorni precedenti a quello corrente sono conservati nella stessa directory `${SCRIPT_DIR}\logs` in cui si trova il file di log corrente. L'esecuzione dello script di *log rotation* comporta
- il rename del file `${SCRIPT_DIR}\logs\mongodb-${REPLICA_SET}-backup.log` in `${SCRIPT_DIR}\logs\mongodb-${REPLICA_SET}-backup-yyyymmdd-${N}.log`, dove `${N}` è il minimo numero intero (partendo da 0) che determina un nome di file non in uso
- la rimozione di tutti i file `${SCRIPT_DIR}\logs\mongodb-${REPLICA_SET}-backup-??????dd-${N}.log` dove `?` è un carattere qualunque, `${N}` un intero qualunque e `dd` è tale per cui `giorno corrente - numero di giorni di retention >= dd`.

## Aggiornamento degli script
Come già indicato, l'aggiornamento degli script di backup sui server è possibile mediante l'esecuzione di `git pull` nella directory opportuna. L'accesso al [repository](https://github.com/CodicePlastico/mongodb-backup) contenente gli script è configurato garantendo l'accesso, in sola lettura, alle chiavi collocate in `c:\Users\admincp\.ssh` sui server.

Le chiavi sono disponibili in allegato e la password di "sblocco" è - per tutte - `M0ngoB4ckup!;`.

|Replica-Set|Chiavi SSH|
|-----------|----------|
|PRODMONGO01|[PRODMONGO01.tar.gz](https://github.com/CodicePlastico/backlog-nsa/files/9374405/PRODMONGO01.tar.gz)|
|PRODMONGO02|[PRODMONGO02.tar.gz](https://github.com/CodicePlastico/backlog-nsa/files/9374264/PRODMONGO02.tar.gz)|
|PRODMONGO03|[PRODMONGO03.tar.gz](https://github.com/CodicePlastico/backlog-nsa/files/9374265/PRODMONGO03.tar.gz)|
|PRODMONGO04|[PRODMONGO04.tar.gz](https://github.com/CodicePlastico/backlog-nsa/files/9374266/PRODMONGO04.tar.gz)|

# Vecchia documentazione
Server 192.168.1.132 (PRODMONGO02):

 - 27300: **primario**
 - 27200: secondario
 - 27101: arbitro

Server 192.168.1.133 (PRODMONGO01):

 - 27300: secondario
 - 27201: arbitro 
 - 27100: **primario**

Server 192.168.1.91 (PRODMONGO03):

 - 27301: arbitro 
 - 27200: **primario**
 - 27100: secondario 
