I dati presentati nella sezione Dati Contratto della pagina di dettaglio fascicolo vengono automaticamente aggiornati quando in Gesdoc si verifica uno dei seguenti eventi:
*  quando viene chiusa la raccolta dei metadati per un documento di tipo Contratto NSA: 
    *  i valori inseriti nei metadati Importo, Durata, Preammortamento e Spread vengono automaticamente inseriti nei corrispondenti valori della sezione Dati Contratto. 
    *  se al metadato Tasso Fisso è stato assegnato il valore *SI*, al campo Parametro di riferimento della sezione Dati Contratto viene assegnato il valore *Tasso fisso*.
*  quando viene chiusa la raccolta dei metadati per un documento di tipo Allegato 4: 
    *  il valore del metadato Finalità operazione viene inserito nel campo Finalità della sezione Dati Contratto. 

Quando i parametri della sezione Dati Contratto vengono modificati manualmente dalla pagina di dettaglio del fascicolo, vengono aggiornati automaticamente con i medesimi valori inseriti anche i seguenti campi della sezione CARATTERISTICHE OPERAZIONE -> OPERAZIONE PRESENTATA A BANCA /MCC (colonna di sinistra):
*  Importo richiesto
*  Durata (mesi)
*  Finalità in domanda MCC
*  Spread
*  Preammortamento
*  Parametro di riferimento

I campi della sezione CARATTERISTICHE OPERAZIONE -> OPERAZIONE PRESENTATA A BANCA /MCC (colonna di sinistra) sopra indicati vengono anch'essi aggiornati da Gesdoc come di seguito indicato.
*  Importo richiesto: quando viene validato il controllo incrociato del metadato Importo viene aggiornato con il valore selezionato dall'utente.
*  Durata (mesi):  quando viene validato il controllo incrociato del metadato Durata viene aggiornato con il valore selezionato dall'utente.
*  Finalità in domanda MCC: quando viene chiusa la raccolta dei metadati per un documento di tipo Allegato 4 viene aggiornato con il valore del metadato Finalità.
*  Parametro di riferimento: quando viene chiusa la raccolta dei metadati per un documento di tipo Contratto NSA, viene aggiornato con il valore *Tasso fisso* se al metadato Tasso Fisso è stato assegnato il valore *SI*
*  Spread: quando viene chiusa la raccolta dei metadati per un documento di tipo Contratto NSA, viene aggiornato con il valore del metadato Spread
*  Preammortamento: quando viene chiusa la raccolta dei metadati per un documento di tipo Contratto NSA, viene aggiornato con il valore del metadato Preammortamento