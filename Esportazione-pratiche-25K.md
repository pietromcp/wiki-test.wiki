È disponibile sul server 155 (cartella `D:\Services`), l'applicativo `Taipan.Export30K`, il quale, già configurato con i puntamenti alla produzione nel file `appsettings.json`, procede con l'estrazione di un file xls delle pratiche 30k e l'estrazione dei files corrispondenti.
Tale excel e tali files vengono posizionati nella folder indicata nel file di configurazione. Tale cartella viene acceduta da NSA dopo la nostra esecuzione dell'applicativo.
Quando il servizio era ubicato sul server 131, la cartella destinazione era: `D:\\SCAMBIO\\Estrazioni25K`. 
Ad oggi 12/5, in fase dismissione del server 131, abbiamo spostato la cartella Estrazioni25 sul server 125 (nella stessa folder ove sono presenti gli altri applicativi da noi sviluppati in uso agli operatori di NSA); ma attualmente, per la configurazione attuale, non è possibile puntare dal server 155 alla folder del server 125. Pertanto ad oggi lascio invariato il puntamento vecchio, e mi confronto internamente per come procedere.

---------------------------------------

Script da eseguire sul db Mongo taipan_bvs per estrarre i dati delle richieste in formato csv.

```javascript
// HELPERS
const printRow = (list) => {
    const separator = '";"';
    
    print(`"${list.join(separator)}"`);
}

const lookupSearch = (lookups, id, key = 'Code')  => {
    if (!id) {
        return "";
    }

    const result = lookups.find(item => item._id == id);

    if (!result) {
        return "";
    }
    
    return result.Value[key];
}

const convertDate = (dateString, indexEnd = 10) => {
    if (!dateString) {
        return "";
    }

    const date = new Date(dateString).toJSON();

    return date.replace('T', ' ').substring(0, indexEnd);
}

const yesNo = (value) => {
    return value === true ? 'SI' : 'NO';
}

// SCRIPT
const province_lookup = db.getCollection('province_lookup').find({}).toArray();
const company_size_lookup = db.getCollection('company_size_lookup').find({}).toArray();
const company_type_lookup = db.getCollection('company_type_lookup').find({}).toArray();
const ateco_lookup = db.getCollection('ateco_lookup').find({}).toArray();
const corporate_designation_lookup = db.getCollection('corporate_designation_lookup').find({}).toArray();
const revenue_source_lookup = db.getCollection('revenue_source_lookup').find({}).toArray();
const sae_lookup = db.getCollection('sae_lookup').find({}).toArray();
const beneficiari_lookup = [
    {
        _id: 'NonDefinita',
        Value: {
        Code: 'Non definita'
        }
    }, {
        _id: 'Impresa',
        Value: {
        Code: 'Impresa'
        }
    }, {
        _id: 'EnteTerzoSettore',
        Value: {
        Code: 'Ente del terzo settore'
        }
    }, {
        _id: 'PersonaFisica',
        Value: {
        Code: 'Persona fisica'
        }
    }, {
        _id: 'StudioProfessionale',
        Value: {
        Code: 'Studio professionale / società tra professionisti'
        }
    }, 
];

const columns = [
    "Id",
    "Data richiesta", 
    "Data aggiornamento", 
    "Ragione Sociale",
    "Codice Fiscale",
    "Iban",
    "Partita Iva",
    "Data Costituzione",
    "Codice Ateco 2007",
    "Tipo Impresa",
    "Importo Richiesto",
    "Preammortamento",
    "Durata",
    "Importo Proposto",
    "Durata Proposta",
    "Stato",
    "Origine",
    "Email Referente Cliente",
    "Nominativo Referente Cliente",
    "Numero Telefono Cliente",
    "Fax Cliente",
    "Email Pec Cliente",
    "Referente Banca",
    "Forma Giuridica",
    "Provincia",
    "Citta",
    "Indirizzo",
    "Cap",
    "Gruppo Aziendale",
    "Legale Rappresentante Cognome",
    "Legale Rappresentante Nome",
    "Legale Rappresentante Luogo Nascita",
    "Legale Rappresentante Data Di Nascita",
    "Anno Ultimo Esercizio Contabile",
    "Dimensione Impresa",
    "Numero Iscrizione Ccia",
    "Provincia Iscrizione Ccia",
    "Iscrizione Albo Artigiani",
    "Numero Iscrizione Albo Artigiani",
    "Codice Sae",
    "Totale Ricavi",
    "Origine Ricavi",
    "Totale Costi Personale",
    "Numero Dipendenti",
    "Totale Fatturato",
    "Totale Bilancio",
    "Aiuti Covid",
    "Amministrazione Concedente",
    "Importo Agevolazione",
    "Tasso Interesse",
    "Email Filiale",
    "NumTelefono Filiale",
    "Sofferenze",
    "Posizioni Deteriorate",
    "Inadempienze",
    "Concordato PreFine2019",
    "Data Delibera Finanziamento",
    "Data Erogazione Finanziamento",
    "Categoria",
].map(col => col.toUpperCase());
printRow(columns);

const results = db.getCollection('requests').find({}).toArray();

results.forEach((requestItem) => {
    const requestValue = requestItem.Value;

    const row = [
        requestItem._id,
        convertDate(requestItem.CreatedAt.Description),
        convertDate(requestItem.UpdatedAt.Description, 16),
        requestValue.Richiedente.RagioneSociale,
        requestValue.Richiedente.CodiceFiscale,
        requestValue.Richiedente.Iban,
        requestValue.Richiedente.PartitaIva,
        convertDate(requestValue.Richiedente.DataCostituzione),
        lookupSearch(ateco_lookup, requestValue.Richiedente.IdCodiceAteco2007),
        lookupSearch(company_type_lookup, requestValue.Richiedente.IdTipoImpresa),
        requestValue.DatiFinanziamento.ImportoRichiesto,
        requestValue.DatiFinanziamento.Preammortamento,
        requestValue.DatiFinanziamento.Durata,
        requestValue.DatiFinanziamento.ImportoRichiesto,
        requestValue.DatiFinanziamento.Durata,
        requestValue.Stato,
        requestValue.Source,
        requestValue.Richiedente.Contatto.Email,
        requestValue.Richiedente.Contatto.Nominativo,
        requestValue.Richiedente.Contatto.NumTelefono,
        requestValue.Richiedente.Contatto.Fax,
        requestValue.Richiedente.Contatto.EmailPec,
        requestValue.Gestore,
        requestValue.Type,
        // lookupSearch(corporate_designation_lookup, requestValue.Type),
        lookupSearch(province_lookup, requestValue.Sede.IdProvincia),
        requestValue.Sede.Citta,
        requestValue.Sede.Indirizzo,
        requestValue.Sede.Cap,
        yesNo(requestValue.Richiedente.InGruppoAziendale),
        requestValue.Richiedente.LegaleRappresentante.Cognome,
        requestValue.Richiedente.LegaleRappresentante.Nome,
        requestValue.Richiedente.LegaleRappresentante.LuogoNascita,
        convertDate(requestValue.Richiedente.LegaleRappresentante.DataDiNascita),
        requestValue.Richiedente.SituazioneFinanziaria.AnnoUltimoEsercizioContabile,
        lookupSearch(company_size_lookup, requestValue.Richiedente.IdDimensioneImpresa),
        requestValue.Richiedente.NumeroIscrizioneCcia,
        lookupSearch(province_lookup, requestValue.Richiedente.IdProvinciaIscrizioneCcia),
        yesNo(requestValue.Richiedente.IscrizioneAlboArtigiani),
        requestValue.Richiedente.NumeroIscrizioneAlboArtigiani,
        lookupSearch(sae_lookup, requestValue.Richiedente.CodiceSae),
        requestValue.Richiedente.SituazioneFinanziaria.TotaleRicavi,
        lookupSearch(revenue_source_lookup, requestValue.Richiedente.SituazioneFinanziaria.IdOrigineRicavi),
        requestValue.Richiedente.SituazioneFinanziaria.TotaleCostiPersonale,
        requestValue.Richiedente.SituazioneFinanziaria.NumDipendenti,
        requestValue.Richiedente.SituazioneFinanziaria.TotaleFatturato,
        requestValue.Richiedente.SituazioneFinanziaria.TotaleBilancio,
        yesNo(requestValue.Richiedente.AltreAgevolazioniCovid),
        requestValue.Richiedente.AgevolazioneCovid.AmministrazioneConcedente,
        requestValue.Richiedente.AgevolazioneCovid.ImportoAgevolazione,
        requestValue.DatiFinanziamento.TassoInteresse,
        requestValue.Filiale.Contatto.Email,
        requestValue.Filiale.Contatto.NumTelefono,
        yesNo(requestValue.Richiedente.CentraleRischi.Sofferenze),
        yesNo(requestValue.Richiedente.CentraleRischi.PosizioniDeteriorate),
        yesNo(requestValue.Richiedente.CentraleRischi.Inadempienze),
        yesNo(requestValue.Richiedente.CentraleRischi.ConcordatoPreFine2019),
        convertDate(requestValue.DatiFinanziamento.DataDelibera),
        convertDate(requestValue.DatiFinanziamento.DataErogazione),
        requestValue.Categoria ? lookupSearch(beneficiari_lookup, requestValue.Categoria) : 'Non definita',
    ];

    printRow(row);
});
```