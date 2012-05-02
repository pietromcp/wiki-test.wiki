AssignBankToCompanyAgent è il servizio che si occupa dell'assegnazione della banca alle aziende.
Il servizio esegue i seguenti passi:

1 : Recupera la prima compagnia da assegnare, si avvale del metodo GetFirstCompanyToProcess del servizio AssignBankToCompanyService per recuperare le informazioni sulla prima azienda da assegnare.
2 : Recupera la banca da assegnare alla compagnia, il metodo SearchBank del servizio AssignBankToCompanyService richiama la procedura "AssignBankToCompany" per recuperare l'id della banca.
3 : Viene recuperato anche l'eventuale Id della banca precedentemente assegnata
4 : Se iul metodo SearchBank restituisce null viene richiamato il metodo MarkCompanyAsNotAssignable, se la banca restituita dalla SearchBank è uguale alla banca già assegnata viene aggiornato il dato LastExecution in List.BanksAllocation eseguendo il metodo MarkWithEqualBank, se invece la banca restiuita dalla SearcBank è diversa dalla vecchia banca associata viene richiamato il metodo MarkCompanyAsAssigned che aggiorna BankSubsidiaryId e LastExecution in List.BanksAllocation nonchè SubsidiaryBankId in Companies (N.B. per ora a livello di codice MarkWithEqualBank e MarkCompanyAsAssigned fanno la stessa cosa). Inopltre nell'ultimo caso viene inviato un messaggio BankAssignedToCompanyMessage  passando come parametri TaxCode dellìazienda e l'id della Banca. Da notare che questo messaggio non viene gestito da nessun observer mentre viene gestito il messaggio AssignedBankToCompanyMessage...quì mi puzza tanto di errore madornale.



ReassingBankToCompanyAgent è il servizio che si occupa della riassegnazione delle banche alle aziende
Il servizio esegue i seguenti passi:
1 : Recupera le aziende da riassegnare dalla List.BanksReallocation
2 : Recupera la banca da riassegnare alla azienda, il metodo SearchBank del servizio AssignBankToCompanyService richiama la procedura "AssignBankToCompany" per recuperare l'id della banca.
3 : Aggiorna LastExecution in List.BanksReallocation per l'azienda
4 : Se la banca da riassegnare è uguale alla banca già assegnata all'azienda viene eliminata la riga in List.BanksReallocation per l'azienda altrimenti viene aggiornata la List.BanksReallocation con la nuova BankSubsidiaryId.


La tabella List.BanksReallocation viene popolata attualmente ad ongi modifica di un'azienda (CompanyLocationChangedObserver)  o alla creazione/modifica del bilancio per l'azienda (BalanceCreatedMessageObserver).


La tabella List.BanksAllocation viene popolata dalla procedure [dbo].[BulkImportTask] e ongi volta che viene creata una nuova azienda (StoreAssignBankToCompanyItemObserver). Inoltre anche l'agente BulkImportAgent quando gestisce l'evento HandleNewCompanyProcessed inserisce i dati(sempre tramite StoreAssignBankToCompanyItemObserver).

La tabella List.BankAuthorization viene gestita tramite BankAssignedToCompanyObserver ogni volta che vengono salvate le informazioni sulla banca dell'azienda.

Il processo BulkImportAgent verifica la schedulazione dell'evento dalla tabella BulkImportSchedules ed eventualmente lancia la procedura [dbo].[BulkImportTask] dopo aver caricato i dati da importare in fromat csv.

La creazione della lista custom di assegnazione aggiunge un elemento in List.BankAllocationCustomLists e List.BankAllocationCustomListDetails e lo toglie da List.BankAllocation, l'annullamento ovviamente fà l'inverso mentre l'eliminazione elimina solo gli elementi da List.BankAllocationCustomLists e List.BankAllocationCustomListDetails senza reinserire l'elemento in List.BankAllocation.

Invia mail crea un record in List.BankAllocationMails, dalla lista mail se si invia la mail viane aggiornato lo stato in List.BankAllocationCustomLists e viene eliminato il record in List.BankAllocationMails.

La creazione della lista custom di riassegnazione aggiunge un record in List.BankReallocationCustomList e in List.BankReallocationCustomListDetails, non elimina il record dalla List.BanksReallocation ma fa l'update impostando il CustomListId; l'anullamento fà esattamente l'inverso e l'eliminazione elimina il record in List.BankReallocationCustomList, List.BankReallocationCustomListDetails e List.BanksReallocation.


Invia mail crea un record in List.BankReallocationMails, dalla lista mail se si invia la mail viane aggiornato lo stato in List.BankReallocationCustomLists e viene eliminato il record in List.BankReallocationMails.





