Il flusso di prevalutazione (o prereport) è gestito dall'ufficio report di NSA e consiste nell'invio di informazioni minimali ai responsabili della banca di competenza del fascicolo circa l'azienda.   
Queste informazioni anticipano quanto verrà dettagliato ed inviato successivamente tramite report e servono per poter gestire il primo contatto tra azienda e banca. La gestione della prevalutazione, infatti, non esclude l'attività di generazione del report banca.
 
La comunicazione con la banca avviene tramite mail, il cui contenuto esprime:
*  dati anagrafici azienda (ragione sociale, codice fiscale, locazione sede);
*  dati sul finanziamento oggetto della richiesta (importo, spread e valore della garanzia)
*  riferimenti contatti azienda

A tale mail vengono allegati i *bilanci* e la *visura* a disposizione di NSA (più documenti accessori per specifiche banche, ad esempio *richiesta CR* per BVS). 

La prevalutazione è attiva solo per alcune banche e comprende solo alcune casistiche di combinazione azienda - fascicolo.
Gli operatori dell'ufficio report possono anche scegliere di non gestire la prevalutazione (secondo regole interne NSA e non note al sistema) per alcuni fascicoli che rispettano le regole definite a livello generale. 

Vengono coinvolti nella prevalutazione i fascicoli che soddisfano i seguenti vincoli:

*  legati alle banche BVS, BPM, BPS, DesioBrianza, bpsangelo e CREVAL (quest'ultima ad oggi, 22/11/2018, solo in ambiente di test)																
*  con prodotto Finanziamento o Linee a breve;
*  con consulente diverso da system;
*  con data contratto impostata;
*  di tipo Pratica senza stato pratica definito;
*  senza stato avanzamento banca;
*  con report non gestito;
*  senza presa in carico dell'operatore report;
*  relativi a società di capitali;
*  non esclusi dalla prevalutazione da parte di un operatore o con prevalutazione non ancora gestita

Dall'applicativo Gesfin la gestione della prevalutazione è consentita dalla voce di menù `Pre-valutazione report` disponibile nella categoria `Fascicoli` (es. link applicativo di test http://192.168.1.178/evo/PreValutazioneReport).

L'impostazione della data di prevalutazione per i fascicoli di BPM e BVS può portare (se sviluppatore configurato per il fascicolo) anche all'attivazione della pratica per i portali banca.



