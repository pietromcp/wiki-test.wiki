**CONTESTO**

Tra le risorse notificate a Softeco abbiamo le aziende. In particolare Softeco ha la necessità, per ogni azienda, di sapere anche i relativi:

 - Elementi del consiglio di amministrazione: `representatives` (in G1 tabella CompanyPartners)
 - Partecipate: `shareholded` (in G1 tabella LinkedCompanies WHERE [Type] = 'Shareholded')
 - Partecipanti: `shareholding` (in G1 tabella LinkedCompanies WHERE [Type] = 'Shareholding')
 - Società di proprietà di singoli soci: `partnerCompanies` (in G1 tabella LinkedOtherCompaniesOwnedIndividualShareholders)

Come vengono notificate queste "risorse" da Gesfin1 ad Integration.Softeco? Attualmente non abbiamo ancora introdotto il ChangeTracking in queste tabelle (sarà da valutare!). Il flusso è il seguente:

 - Alla fine di ogni importazione di Aida viene inserita (vedi SP `dbo.[BulkImportTask]`) un nuovo "numero di importazione AIDA" nella tabella `AidaDataImports` e vengono aggiunti N record (uno per ogni record delle 4 tabelle sopra) nelle corrispettive tabelle ACL.CompanyRepresentativesEvents,  ACL.ShareholdedCompanyEvents, ACL.ShareholdingCompanyEvents e ACL.PartnerCompanyEvents. Il nostro progetto ACL (ubicato come repository in CodicePlastico.RobinHood.ACL, solution Server) ogni X (attualmente un minuto) va a verificare se ci sono nuovi eventi (nuovi record nelle tabelle ACL.XX) che hanno uno stato = 0 (non sono quindi stati gestiti) e li trasforma in messaggi RabbitMq che pubblica. In particolare quindi l'ACL andrà a pubblicare N messaggi (NB: come versione impostata nelle tabella ACL.* viene utilizzata quella "versione importazione AIDA") che, tramite shovel, raggiungono il virtual host Softeco (nostro). Verranno quindi persistiti, in omonime collection, dal progetto "cache". NB: in questo caso non andiamo a fare l'upsert del record in base alla versione, ma andiamo **secchi in insert**. Tutto questo avviene in **automatico**.

- Una volta che vengono notificati i nuovi partner&co, che quindi vengono inseriti nella nostra cache, vogliamo notificare Softeco che le aziende sono modificate (in quanto abbiamo potenzialmente modificati i suoi parter&co). Ma non vogliamo farlo man mano che arrivano i partner&co, vogliamo farlo una sola volta alla fine. Per questo abbiamo creato un consumer che a fronte di un messaggio specifico a va "ricalcolare" tutte le aziende (cioè va ad aggiornare i partner&co per tutte le aziende), specificando quale versione di partener&co utilizzare (esempio: la versione corrente dei partner è la 15, aspettiamo di avere tutti i partner&co versione 16 e poi procediamo con il ricalcolo).

**ESECUZIONE RICALCOLO AZIENDE**
- Per fare ciò basta pubblicare il seguente messaggio nella coda `cache` sul virtual host `softeco` sul server `192.168.1.104`, specificando la versione da adottare (che sarà l'ultima della tabella di Gesfin1 `AidaDataImports`, corrispondente come data alla importazione AIDA ultima). A fronte di questo messaggio, che per qualche istante rimarrà "unacked", verranno generati N (tanti!) sms sempre gestiti nella coda cache, uno per ogni azienda. Non spaventarsi!

- Nota vale (29/6/2022) **IMPORTANTE**: questo messaggio deve essere mandato SOLO quando l'ACL ha finito di pubblicare tutti i messaggi da Gesfin1 al virtual host softeco, quindi quando questa query darà 0 in tutte le tabelle (tipicamente io lo lancio la mattina del secondo giorno dopo importazione AIDA; ma fate la query di check), dove XX è la versione corrente (select top 1 * from AidaDataImports order by StartedAt desc), che è lo stesso numero che dovrà essere riportato anche nel messaggio rabbit sotto

```
select count(*) from ACL.PartnerCompanyEvents where Version = XX and State = 0
select count(*) from ACL.ShareholdedCompanyEvents where Version = XX and State = 0
select count(*) from ACL.ShareholdingCompanyEvents where Version = XX and State = 0
select count(*) from ACL.CompanyRepresentativesEvents where Version = XX and State = 0
```

- Nota vale (29/6/2022): per le ultime importazioni di AIDA, questo messaggio l'ho pubblicato la mattina alle 8:30, ci mette circa 30 minuti ad essere gestiti tutti i messaggi. Consiglio di lanciarlo la sera quando si stacca oppure la mattina presto, in modo da **non sovraccaricare rabbitmq in orario lavorativo**. 

```
{
  "messageType": [
    "urn:message:GesFin.Integration.Softeco.Cache.Messages:ChangeActiveVersionCommand",
  ],
  "message": {
    "ActiveVersion": 22       <----NB: questa è la versione da aggiornare!!!!
  }
}
```