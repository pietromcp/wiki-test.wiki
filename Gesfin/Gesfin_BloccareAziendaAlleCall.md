**Richiesta**: bloccare esplicitamente un'azienda alle call

**Contesto**: è presente una tabella denominata `AziendeNonContattabili`, una sorta di black list in cui manualmente NSA ci fa inserire dei nominativi che non vogliono vengano contattati dal contact center. Per ogni nominativo bloccato viene specificata anche la motivazione del blocco. Successivamente, nella SP.PrepareDataToReadModel che va a calcolare il calderone delle `AziendeContattabili` (che poi vengono inserite nell'omonima tabella), su cui vengono eseguiti i filtri di Claudia del contact center, tra le varie scremature vengono ovviamente scremate anche le aziende non contattabili.

**Procedimento**:
- recuperare l'azienda in questione (tipicamente da taxCode che ci riferiscono) `select * from COmpanies where TaxCode = 'XXX'`
- recuperare l'id della motivazione del blocco tra l'elenco delle possibili motivazioni `select * from MotivazioniBloccoAziendeContattabili` (nota: al momento l'unica motivazione attivabile è la 6 : "Problemi su compagine societaria")
- verificare che la motivazione indicata sia abilitata (proprietà `Enabled`), altrimenti notificare nell'assistenza che la motivazione fornita non è più abiliata
- se la motivazione è abilitata, eseguire la seguente query `insert into AziendeNonContattabili(CompanyId, IdMotivazioneBlocco, DataBlocco) values (companyId, idMotivazioneBlocco, getdate())`
- Nota: per ogni azienda è possibile impostare al massimo un blocco