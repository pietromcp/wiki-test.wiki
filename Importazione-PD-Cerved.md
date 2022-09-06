# IMPORTANTE: questa wiki potrebbe presentare errori

### 1 - File xls
Eliminare dal file xls tutte le righe che non hanno uno tra pdi e dsc_cgs.

Bisogna appuntarsi il numero di righe rimosse.

Va poi esportato il file in .csv ed eliminati i ';' rimasti nel  file e la riga di intestazione.

## 2 - Caricare il file xls sul server di test
Il file va caricato sul server 176 nella cartella 
```
D:\ImportazioneCervedProbabilityOfDefault
```
Vanno storicizzati i vecchi file e va copiato il nuovo file con il nominaivo 
con il nome rinominato
```
cervedProbabilityOfDefaultFile.csv
```

## 3 - Eseguire la procedura 
La procedura da eseguire é ImportCompaniesCervedProbabilityOfDefault, se non diversamente specificato va eseguita come:
```
EXEC ImportCompaniesCervedProbabilityOfDefault @Year = anno corrente
```

## 4 - Eseguire la stessa procedura in produzione

## 5 - Inviare la mail per informare dell'avvenuta importazione in produzione

La mail va scritta a: m.zanaglio e 
ed in cc a gesfin
Ogetti: Importazione PD/CGS cerved
Mail: Buongiorno Marco,  
Abbiamo importato in produzione i valori PD/CGS aggiornati dal file allegato alla issue [#6009](https://github.com/CodicePlastico/backlog-nsa/issues/6009) come richiesto.

Sono state ignorate 152 righe perché sprovviste del valore PD/CGS.

Cordiali Saluti.