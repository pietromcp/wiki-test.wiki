L'attivazione del fascicolo Gesfin2 può ritornare, come risultato, `con errori`.
A tale proposito, è stato creato, sul progetto Gesfin2, il branch `attivazione-fascicolo-anche-se-errori-creazione-immagine`.

Una volta fatto checkout del branch, va modificato il web.config del progetto Gesfin2.Services commentando le stringhe di connessione dei db locali e decommentando quelle dei db di produzione.
Si fa quindi partire in debug il progetto Gesfin2.Services e si fa una chiamata REST (es. con Postman) al servizio AttivaFascicolo di FascicoloService.svc.

Un esempio di chiamata al servizio è contenuta nel seguente file:
[Gesfin2.postman_collection](uploads/12514328d4986f7840eb53a7dc9721cf/Gesfin2.postman_collection)