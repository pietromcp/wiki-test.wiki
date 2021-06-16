### Repository
gesfin.documentation 

### Progetto
GesFin.Documentation.DocumentProcessing.Host

### Cosa fa
Converte un file pdf in un array di immagini, sfruttando la libreria Aspose

### Cosa mette a disposizione
- un'api di POST al quale passare l'id dello stream PDF (ottenuto tramite FsStreamController del progetto GesFin.Documentation) e che ritorna l'url (di GET) da chiamare per farsi ritornare la risposta
- un'api di GET (corrispondente all'url ritornato dalla post) che prende in ingresso un tokenId e ritorna una response tra cui anche l'array degli id stream delle singole immagini e un'indicazione se il processo si è o meno concluso

### Cosa fa in breve
- ha a disposizione una folder di appoggio
- scarica documento pdf e lo salva in una subfolder denominata con id dello stream
- estrae le immagini e le salva nella medesima subfolder
- fa upload di queste immagini tramite FsStreamController del progeto GesFin.Documentation e restituisce gli id streams delle singole immagini

### Problema
Attualmente le subfolders contenenti il pdf e le singole immagini non vengono eliminate, perchè potrebbero essere accedute anche negli istanti successivi dalla creazione --> la folder di appoggio ha raggiunto dimensioni enormi

### Possibile soluzione
Automatizzare l'auto eliminazione delle folder dopo un certo lasso temporale

### Nel frattempo
È stato creato sul server 175 (ove risiede sia il processo che la folder di appoggio) un job settimanale che va ad eseguire il seguenti script powershell, che va ad eliminare tutte le subfolders più vecchie di 100 giorni:

`Get-Childitem "E:\services\GeFin.Documentation.DocumentProcessing\LocalStorage" | Where {$_.CreationTime -lt (get-date).adddays(-100)} | Remove-Item -Recurse`

La definizione di tale script (invocato dal job) è presente all'interno del file `E:\services\Gesfin.Documentation.DocumentProcessing.CleanLocalStorage\clean_local_storage.ps1`