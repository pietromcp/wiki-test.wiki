wiki creata in seguito ad assistenza help-desk#395.

# Descrizione

Quando viene chiesto di riportare una pratica in un altro stato, bisogna "annullare" le operazioni eseguite in fase di cambio stato.
Quando lo stato di un fascicolo viene cambiato, viene messo un "messaggio" di tipo `CambioStatoFascicoloMessage` nella tabella `WorkflowMessages`, il quale viene consumato dal `CambioStatoFascicoloObserver`.

Il messaggio è del tipo 
```json
{
    "AggiornaClienteBanca": true,
    "ConsultantId": 424,
    "DataErogazione": "19/07/2019",
    "DataScadenzaFinanziamento": "",
    "IdFascicolo": "74323f30-668e-11e9-9d27-f1e6d1577f93",
    "IdStato": 6,
    "IdUser": 534,
    "IsCustomer": false,
    "MotivazioneSospensione": "",
    "NumFinanziamento": ""
}
```
e a seconda dei parametri impostati, vengono eseguite o meno alcune query all'interno dell'observer.

Recuperare il messaggio con la query (XXX = id fascicolo):
```sql

select * from WorkflowMessages where messagetype = 'CambioStatoFascicoloMessage' and [Parameters] like '%XXX%'

```

Per una pratica in stato "7.erogazione", in generale (verificare comunque il messaggio ricevuto nel caso specifico), vanno eseguite le seguenti query, per riportare il fascicolo in uno stato precedente.


```sql
select 
    IsCustomer,
    TipoCliente, 
    *
from AssignedBanks 
 WHERE CompanyId = 'A39ADE39-C393-460F-95D4-1F0D10D2BD8D'
 AND BankId = (
     SELECT B.Id FROM Banks B
     INNER JOIN BankAreas BA ON B.Id = BA.BankId
     INNER JOIN BankSubsidiaries BS ON BA.Id = BS.BankAreaId
     WHERE BS.Id = (select BankSubsidiaryId from CompanyFiles Where Id = '74323f30-668e-11e9-9d27-f1e6d1577f93')
     )

begin transaction

-- verificare lo stato "precedente" e la data in cui quello stato era stato impostato
select * from CompanyFileStateHistory where companyfileid = 'XXX' 

update companyfilesextension set DataModificaStato = 'YYY' where id = 'XXX'

-- verificare (eventualmente chiedere a NSA) se l'azienda era già cliente di NSA o della banca, prima che la pratica in questione venisse erogata, altrimenti resettare le informazioni:

select * from HistoryCustomerFromNsa where companyfileid = 'XXX'

-- reset informazione cliente NSA
select IsClienteNsa, DataDiventataClienteNsa 
from CompaniesExtension
where id = 'ZZZ'

delete from HistoryCustomerFromNsa where companyfileid = 'XXX'

update companiesExtension
set 
    IsClienteNsa = 0,
    DataDiventataClienteNsa = NULL
where id = 'ZZZ'

-- reset informazione cliente banca (ATTENZIONE-VERIFICARE SE QUERY DA ESEGUIRE)
select * from AssignedBanks where companyid = 'ZZZ'

UPDATE AssignedBanks 
SET 
    IsCustomer = 0, --CAPIRE IN QUALE STATO RIPORTARE
    TipoCliente = 0 -- CAPIRE IN QUALE STATO RIPORTARE
WHERE CompanyId = 'ZZZ'
AND BankId = (
     SELECT B.Id FROM Banks B
     INNER JOIN BankAreas BA ON B.Id = BA.BankId
     INNER JOIN BankSubsidiaries BS ON BA.Id = BS.BankAreaId
     WHERE BS.Id = (select BankSubsidiaryId from CompanyFiles Where Id = 'XXX')
)

-- aggiornamento fascicolo con nuovo stato (dipende dalla richiesta)

-- stati disponibili
select * from CompanyFileStates

select stateid, deliverydate 
from companyfiles 
where id = 'XXX'

update companyFiles set 
    StateId = 1, --selezionare stato richiesto
    DeliveryDate = null
Where id = 'XXX'


-- "aggiustare" la history
delete from CompanyFileStateHistory where id = N --individuare l'elemento da eliminare

--safety rollback
rollback transaction
```