**Flusso di massima dal mapping del territorio in Gesfin3 al calcolo assegnazioni  in Gesfin1**

## Mapping territorio ##
Nell'applicativo Gesfin3 (raggiungibile attualmente in test sul 192.168.1.162 e in prod al 192.168.1.158) gli operatori addetti di NSA hanno la possibilità di **mappare il territorio**. Cosa vuol dire? Vuol dire definire una serie di **associazioni** tra banche (rappresentata da una specifica filiale) e comuni. Alcune regole:
 - ogni comune può essere associato ad una o più banche (tramite l'associazione ad una filiale per ogni banca)
 - ogni banca può avere zero o una associazione verso un comune (tramite una filiale della banca)

Le banche/aree/filiali sono censite in Gesfin3 (che quindi è l'owner di queste entità).

