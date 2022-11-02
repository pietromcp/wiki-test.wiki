Se un fascicolo e' stato attivato dal gesdoc erroneamente, per riportarlo nella configurazione precedente all'attivazione si devono seguire i seguenti step:

*Eliminare le immagini caricate per i documenti di quel fascicolo.*
Recuperare gli id dei documenti (o dei draft) caricati su quel fascicolo.
Nell'array Images recuperare gli id dei file. Per ciascun id andare nella collection **default.chunks** e recuperare tutti i chunk relativi a quel file:

```
db['default.chunks'].find({'files_id':'ID IMMAGINE'})
```
Eliminare tutti i risultati ottenuti con la query.
Eliminare poi il file con quell'id dalla collection **default.files**. Il file può essere recuperato con questa query :

```
db['default.files'].find({_id:'ID IMMAGINE'})
```

----------

*Eliminare placeholder/draft/documents*
 Le etichette, i draft e i documenti mantengono sempre lo stesso id, quindi con l'id di una delle entità si riescono a filtrare anche i dati nelle altre collection.
 Nello specifico:
    * l'id del documento e' il guid che compare al termine dell'url nella pagina di inserimento metadati di gesdoc
    * l'id del draft (il draft viene creato in contemporanea alla creazione del placeholder) e' il guid che compare nella pagina di dettaglio della verifica scansioni

SE QUALCHE DOCUMENTO ERA GIÀ STATO IMPOSTATO COME COMPLETO: bisogna andare a ripulire i dati sincronizzati da gesfin ed eliminare il documento dalla CompanyFileOtherAttachments (per i dettagli vedere bigino inserito qui: [riaperturadocumenti](Gesdoc_riaperturadocumenti))


----------


*Eliminare controlli incrociati*
Dalla collection controlliIncrociati eliminare tutti i controlli incrociati generati per quel fascicolo.
I controlli incrociati possono essere filtrati in questo modo:

```
db.controlliIncrociati.find({'Path':'CODICE FISCALE/ID FASCICOLO'})
```


----------


*Se lo stato fascicolo deve essere portato ad uno stato precedente alla raccolta documenti, si devono eliminare i record creati in sql per quel fascicolo dalla documents e dalla documentsExtension*

```
select * from documents d
left join document documentsextension de on d.id = de.id
where d.companyfileid = 'ID FASCICOLO'

begin transaction
delete from documents
where companyfileid = 'ID FASCICOLO'

delete from DocumentsExtension
where id = 'ID DOCUMENTS'
commit transaction
```


----------


*Aggiornare stato fascicolo gesfin secondo le indicazioni di NSA (chiedere a NSA quale stato ripristinare per il fascicolo)*

```
update companyfiles
set appointmentstate = xxxxx where id = 'ID FASCICOLO'
```


----------


*Dalla pagina di dettaglio fascicolo (o con update su sql) di gesfin ripristinare i valori dei dati impostati da gesdoc.*
 Tipicamente i campi potrebbero essere:
Data arrivo busta
Data contratto
Data approvazione bilancio
Tipologia operazione
Modalita’ presentazione
Prodotto
Pratica presentata sui bilanci


----------


*Cancellare fascicolo attivo*
Eliminare dalla collection mongo fascicoliAttivi il record relativo al fascicolo.
