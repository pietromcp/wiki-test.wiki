NB: i due branch sotto elencati sono stati rebasati in data 5/5/2021. Se si effettuano nuove modifiche a Gesfin2 che impattano sull'attivazione, ricordarsi di rebasare questi due branch!

### Primo scenario: attivazione Gesfin2 va in errore per struttura società troppo grande

Ultimamente capita spesso che l'attivazione dei fascicoli Gesfin2 vada in errore a causa dell'elevato numero di aziende collegate  (partecipate/partecipanti) alla richiedente. Ciò che manda in errore la creazione del fascicolo è la creazione dell'immagine del grafico iniziale. Anche se questo passaggio non andasse in errore, il grafico sarebbe in ogni caso talmente grande da essere ingestibile.

In questi casi andiamo ad attivare _manualmente_ il fascicolo, facendo in modo che nella struttura dell'azienda resti solo l'azienda stessa. Saranno poi gli operatori di NSA ad aggiungere al grafico le aziende di interesse.

Per attivare manualmente il fascicolo Gesfin2 è necessario aprire in locale la solution **Gesfin2.Full** ed avviare il progetto **CodicePlastico.Gesfin2.Services**.

A tale scopo è stato creato il branch `attivazioneConGraficoLight` (creato da vale e pushato in data 4 dicembre e che sostituisce il vecchio branch di Ale Maffi denominato ~~`attivazione-fascicolo-anche-se-errori-creazione-immagine`~~), in cui sono state commentate alcune parti del metodo 
```csharp
private void GeneraStrutturaAzienda(FascicoloModel model, bool simplified){...}
```
della classe `IntegrationService`. La struttura dell'azienda (collection `StrutturaModel`) è direttamente collegata al grafico. Non è possibile generare il grafico con la sola richiedente mantenendo anche la struttura completa a db.

### Secondo scenario: attivazione Gesfin2 va a buon fine, ma il grafico non è consultabile in quanto troppo grande

Talvolta il fascicolo Gesfin2 si attiva correttamente ma il grafico contiene così tanti riquadri che non riescono ad essere visualizzati nella pagina. 

**Primo sottoscenario**
Se sono pochi i riquadri che "escono dalla pagina", talvolta NSA richiede di poterli "spostare" nella parte visibile del grafico. Per fare questo "estendiamo temporaneamente l'area visibile del grafico":
- Accedere alla folder corrente di produzione (\\192.168.1.137\e$\Octopus\Applications\Prod\CodicePlastico.Gesfin2.Web\<ultima_versione>\Views\Azienda\)
- Si copia il file Grafico.cshtml sul desktop
- Si ricerca paper
- Si estende width a 20000
- Copiare il file nella cartella sovrascrivendo l'originale
- Si accede da UI alla pagina del grafico di Gesfin2 (NB: ricordarsi di aprirla con Firefox), si spostano i quadratini verso sinistra, entro la regione visibile anche con width 10000
- Si salva il grafico
- Si ripristina il file Grafico.cshtml originale

**Secondo sottoscenario**
Nsa chiede in alcuni casi di snellire il grafico, andando ad eliminare tutti i riquadri ad eccezione del riquadro della richiedente. In questo caso bisogna solamente snellire il grafico (e il relativo record della struttura della società, che sono strettamente legati). 

A tale scopo è stato creato il branch `alleggerimentoGraficoEsistente` che, oltre ad applicare le modifiche introdotte dal branch precedente (cioè riduce la struttura della società alla sola richiedente), va a commentare tutte le parti dell'attivazione vera e propria, ad eccezione dei metodi legati al grafico e alla struttura società. Quindi effettueremo una attivazione (cioè chiameremo il metodo di attivazione), ma nella sostanza verranno eseguiti solo i metodi che ci interessano.

### Passi per attivare manualmente un fascicolo (sia per primo scenario che per secondo scenario (secondo sottoscenario)):
 * fare checkout del branch `attivazioneConGraficoLight` o `alleggerimentoGraficoEsistente`, a seconda dello scenario
 * nel file _Web.config_ del progetto **CodicePlastico.Gesfin2.Services** scommentare le stringhe di connessione che puntano ai db di produzione (sql e mongo)
 * avviare il progetto
 * effettuare una chiamata SOAP (es.con Postman) al servizio **FascicoloService.svc** specificando l'id del fascicolo da attivare (o del draft) e con opzione (ovviamente) mantieni grafico ("preserve graph") a falso (collection Postman per effettuare le chiamate: [Gesfin2.postman_collection.json](uploads/b8f9bc0d16b18b8f76acea181a861bd7/Gesfin2.postman_collection.json))
 * Verificare che il grafico si apra e che contenga la sola azienda richiedente (N.B. necessario utilizzare Firefox)
 * NOTA: Nel caso del primo scenario: aggiornare lo stato di attivazione di Gesfin2 sul fascicolo (o draft) in modo che nelle pagine di dettaglio sia visibile il link verso Gesfin2:
```sql
UPDATE CompanyFilesExtension SET AttivatoGesfin2 = 1 where Id = @CompanyFileId
```
o, per i draft,
```sql
UPDATE dbo.FascicoliDraft SET AttivatoGesfin2 = 1 where Id = @CompanyFileId
```
(vedi CodicePlastico.RobinHood.Workflow.Dispatcher.MessageObservers.AttivaGesfin2Observer o CodicePlastico.RobinHood.Workflow.Dispatcher.MessageObservers.AttivaFascicoloDraftGesfin2Observer per riferimento)

