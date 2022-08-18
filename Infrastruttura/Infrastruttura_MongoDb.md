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

# Replica-Set
Di seguito le informazioni di infrastruttura relative ai quattro replica-set attualmente in uso.
Ciascun paragrafo riporta come titolo l'id del replica-set, così come configurato tramite `rs.initiate(...)` o `rs.reconfig(...)` ed ottenibile tramite `rs.config()` o `rs.status()`, ed il nome del nodo sul quale gira il relativo nodo *PRIMARY*.

## 27100 - PRODMONGO01
- nodo *PRIMARY*: 192.168.1.133
- nodo *SECONDARY*: 192.168.1.91
- nodo *ARBITER*: 192.168.1.132

## 27300 - PRODMONGO02
- nodo *PRIMARY*: 192.168.1.132
- nodo *SECONDARY*: 192.168.1.133
- nodo *ARBITER*: 192.168.1.91

## 27200 - PRODMONGO03
- nodo *PRIMARY*: 192.168.1.91
- nodo *SECONDARY*: 192.168.1.132
- nodo *ARBITER*: 192.168.1.133

## everest - PRODMONGO04
- nodo *PRIMARY*: 192.168.1.119
- nodo *SECONDARY*: 192.168.1.121
- nodo *ARBITER*: 192.168.1.119