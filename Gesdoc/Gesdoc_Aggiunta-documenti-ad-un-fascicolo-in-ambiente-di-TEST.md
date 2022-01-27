[_TOC_](_TOC_)

## Caricamento mediante invio del documento via email

Il modo più semplice per caricare un documento in test è:
- mandare una mail a `documentazione-test@grupponsa.it` con allegato il documento da caricare
- attendere qualche minuto
- accedere alla sezione di Gesdoc _VERIFICA EMAIL_
- troverete la vostra email
- cliccate sulla mail
- a destra troverete il vostro allegato
- cliccate
- vedrete anteprima sulla sinistra
- a destra inserite il nome dell'azienda e selezionate il fascicolo desiderato
- selezionate tipologia documento
- cliccate nell'anteprima la freccia di >> --> vi si abiliteranno i pulsanti di CONFORME/ NON CONFORME
- cliccate su CONFORME e poi CONFERMA
- se andate nel vostro fascicolo troverete il documento in stato SCANSIONE OK       

I documenti possono arrivare via email agli operatori, che li inoltrano a quell'indirizzo (ce ne è uno anche per produzione).

## Caricamento del documento tramite scansione

I documenti arrivano cartacei, allora dalla sezione di carica documenti gli operatori generano un'etichetta, la attaccano sul documento, mettono documento nella stampante, fanno scansione, il nostro programmino _gesdoc.scanner_ sta in ascolto su una cartella, e reperisce i documenti e in base all'etichetta li lega correttamente ai fascicoli e poi gli operatori dalla verifica scansione fanno diventare questi draft dei documenti; l'iter elettronico è molto più veloce e meno macchinoso; ad ogni modo se servisse una volta fare anche quello "scanner" in locale o in test vi faccio vedere come si fa!  

(...Sezione da completare...)     

## Possibili scenari

### Aggiornamento delle statistiche del fascicolo

Durante gli sviluppi della card backlog-nsa#5001, avevamo la necessità di verificare che un fascicolo con esito check analisi _negativo_, privo di gestore, non venisse visualizzato nella tabella della sezione _Report_.       
Per escludere il fascicolo, oltre a impostare l'esito negativo nella sezione _Check_ di Gesfin2, avevamo la necessità di verificare che il fascicolo non venisse escluso per quest'altra condizione presente nella query:
`&& (x.DocumentiDaVerificareTotale > 0 || x.DocumentiMetadatiInseriti > 0 || x.DocumentiVerificatiGestioneEsternaAttiviRaccoltaDoc > 0));`.      
