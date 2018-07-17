**Contesto**

Tra le risorse notificate a Softeco abbiamo le aziende. In particolare Softeco ha la necessità, per ogni azienda, di sapere anche i relativi:

 - Elementi del consiglio di amministrazione: `representatives` (in G1 tabella CompanyPartners)
 - Partecipate: `shareholded` (in G1 tabella LinkedCompanies WHERE [Type] = 'Shareholded')
 - Partecipanti: `shareholding` (in G1 tabella LinkedCompanies WHERE [Type] = 'Shareholding')
 - Società di proprietà di singoli soci: `partnerCompanies` (in G1 tabella LinkedOtherCompaniesOwnedIndividualShareholders)

Come vengono notificate queste "risorse" da Gesfin1 ad Integration.Softeco? Attualmente non abbiamo ancora introdotto il ChangeTracking in queste tabelle (sarà da valutare!). Il flusso è il seguente:

 - Alla fine di ogni importazione di Aida viene inserita (vedi SP `dbo.[BulkImportTask]`) un nuovo "numero di importazione AIDA" nella tabella `AidaDataImports` e vengono aggiunti N record (uno per ogni record delle 4 tabelle sopra) nelle corrispettive tabelle ACL.CompanyRepresentativesEvents,  ACL.ShareholdedCompanyEvents, ACL.ShareholdingCompanyEvents e ACL.PartnerCompanyEvents. Il nostro progetto ACL (ubicato come repository in CodicePlastico.RobinHood.ACL, solution Server) ogni X (attualmente un minuto) va a verificare se ci sono nuovi eventi (nuovi record nelle tabelle ACL.XX) che hanno uno stato = 0 (non sono quindi stati gestiti) e li trasforma in messaggi RabbitMq che pubblica. In particolare quindi l'ACL andrà a pubblicare N messaggi (NB: come versione impostata nelle tabella ACL.* viene utilizzata quella "versione importazione AIDA") che, tramite shovel, raggiungono il virtual host Softeco (nostro). Verranno quindi persistiti, in omonime collection, dal progetto "cache". NB: in questo caso non andiamo a fare l'upsert del record in base alla versione, ma andiamo **secchi in insert**. Tutto questo avviene in **automatico**.



