NSA utilizza la stored procedure `dbo.EstrazioneContabilita` sul db dei report (server 192.168.1.131 o SRVGF1.nsa.local) per estrarre un file excel che poi importa in un tool di terze parti.

Attualmente il file viene creato direttamente dalla stored procedure tramite l'utility BCP con opzione `-c`, che imposta l'encoding del file a Western - Windows 1252. Questo è l'unico encoding al momento supportato dal tool di terze parti. 

Il file creato tramite BCP risulta "corrotto" in certe condizioni particolari (sequenze particolari di caratteri nei dati) che fanno sì che aprendolo con blocco note risulti scritto in caratteri cinesi.

Come soluzione temporanea abbiamo creato un eseguibile che esporta i dati: all'occorrenza lo utilizziamo per fornire ad NSA l'estrazione quando non è autonoma nell'ottenerla. Vedi [questo commento](https://gitlab.com/codiceplastico/NsaGroup/tech/-/issues/57#note_311100034) nella issue di tech https://gitlab.com/codiceplastico/NsaGroup/tech/-/issues/57