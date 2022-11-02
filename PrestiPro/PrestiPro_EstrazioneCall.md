Script da eseguire sul db Mongo PrestiPro.Contact per estrarre i dati delle chiamate in formato csv (prima versione utilizzata da Enrico)

```
var callResults = [];
db.getCollection('callResults').find({}).forEach(cr => {
    callResults.push(cr);
});

var callSessionsView = [];
db.getCollection('callsSessionsFilterView').find({}).forEach(csv => {
    callSessionsView.push(csv);
});

var callSessions = [];
db.getCollection('callsSessions').find({}).forEach(cs => {
    callSessions.push(cs);
});

var operators = [];
db.getCollection('users').find({}).forEach(o => {
    operators.push(o);
});

var i = 0;
db.getCollection('calls').aggregate(
   [
     { $sort : { "SessionId" : 1, "RegistrationDate": -1 } }
   ]
).forEach(c => {
    var callSession = callSessions.filter(cs => cs._id == c.SessionId)[0];
    var callSessionView = callSessionsView.filter(cs => cs._id == c.SessionId)[0];
    var operator = operators.filter(o => o._id == c.OperatorId)[0];
    var callResult = callResults.filter(cr => cr._id == c.Result._id)[0];

    /*
    var callToExport = {};
    callToExport.SessionId = c.SessionId;
    callToExport.RegistrationDate = c.RegistrationDate;
    callToExport.Consultant = operator ? operator.Account : '';
    callToExport.Result = callResult.Description;
    callToExport.CallType = callResult.CallType;
    callToExport.CompanyFileId = callSession && callResult.CallType == 'Prodotto' ? callSession.CompanyFileId : '';
    callToExport.BusinessName = callSessionView ? callSessionView.Company.BusinessName : '';
    callToExport.TaxCode = callSessionView ? callSessionView.Company.TaxCode : '';
    */
    
    var columns = ["Id Call","Id Sessione (gruppo di call)","Data chiamata","Consulente PrestiPro","Esito della Call","Tipo Call","Id Fascicolo","Ragione Sociale","Codice Fiscale"];
    if (i == 0) {
        print('"' + columns.join('";"') + '"');        
    }
    i++;
    
    var date = new Date(c.RegistrationDate).toISOString();    
    var callToExport = '';    
    callToExport+= '"';
    callToExport+= c._id;
    callToExport+= '";"';
    callToExport+= c.SessionId;
    callToExport+= '";"';
    callToExport+= date.substring(0,10) + ' ' + date.substring(11,19);
    callToExport+= '";"';
    callToExport+=  operator ? operator.Account : '';
    callToExport+= '";"';
    callToExport+= callResult.Description;
    callToExport+= '";"';
    callToExport+= callResult.CallType;
    callToExport+= '";"';
    callToExport+= callSession && callResult.CallType == 'Prodotto' ? callSession.CompanyFileId : '';
    callToExport+= '";"';
    callToExport+=  callSessionView ? callSessionView.Company.BusinessName : '';
    callToExport+= '";"=""';
    callToExport+= callSessionView ? callSessionView.Company.TaxCode : '';
    callToExport+= '"""';
    print(callToExport);
});
```

Script aggiornato utilizzato da Valeria in data 11/08 

```
var callResults = [];
db.getCollection('callResults').find({}).forEach(cr => {
    callResults.push(cr);
});

var callSessionsView = [];
db.getCollection('callsSessionsFilterView').find({}).forEach(csv => {
    callSessionsView.push(csv);
});

var calls = [];
db.getCollection('calls').find({}).forEach(cs => {
    calls.push(cs);
});

var operators = [];
db.getCollection('users').find({}).forEach(o => {
    operators.push(o);
});

var i = 0;
db.getCollection('callsSessions').find({}).forEach(callSession => {

    var callSessionView = callSessionsView.filter(cs => cs._id == callSession._id)[0];
    var lastSessionCall = calls.filter(c => c.SessionId == callSession._id).sort((a, b) => b.RegistrationDate - a.RegistrationDate)[0];
    var lastSessionCallResult = lastSessionCall ? callResults.filter(cr => cr._id == lastSessionCall.Result._id)[0] : '';
   
    
    var columns = ["Id Sessione (gruppo di call)","Consulente PrestiPro sessione","Data ultima chiamata","Esito ultima chiamata","Tipo esito ultima chiamata","Data prossima recall", "Tipo prossima recall", "Id Fascicolo","Id azienda", "Ragione Sociale","Codice Fiscale"];
    if (i == 0) {
        print('"' + columns.join('";"') + '"');        
    }
    i++;

    
    var lastSessionCallDate = lastSessionCall ? new Date(lastSessionCall.RegistrationDate).toISOString() : null;
    var nextRecallScheduleDate = callSessionView ? (callSessionView.NextRecallScheduleDate ? new Date(callSessionView.NextRecallScheduleDate).toISOString() : null) : null;

    var callToExport = '';    
    callToExport+= '"';
    callToExport+= callSession._id;  //identificativo sessione
    callToExport+= '";"';
    callToExport+= callSessionView ? (callSessionView.CurrentAssignee ? callSessionView.CurrentAssignee.Account : '') : ''; //operatore attuale assegnatario della sessione
    callToExport+= '";"';
    callToExport+= lastSessionCall ? lastSessionCallDate.substring(0,10)  : '';    //data ultima chiamata
    callToExport+= '";"';
    callToExport+= lastSessionCallResult ? lastSessionCallResult.Description : '';   // esito ultima chiamata
    callToExport+= '";"';
    callToExport+= lastSessionCallResult ? lastSessionCallResult.CallType : '';   //tipo esito ultima chiamata (che equivale a quanto ha richiesto chiara)
    callToExport+= '";"';

    callToExport+= callSessionView ? (callSessionView.NextRecallScheduleDate ? nextRecallScheduleDate.substring(0,10)  : '') : '';   // data prossima recall
    callToExport+= '";"';
    callToExport+= callSessionView ? (callSessionView.NextRecallType ? callSessionView.NextRecallType : '') : '';   //tipo prossima recall
    callToExport+= '";"';

    callToExport+= callSession.CompanyFileId ? callSession.CompanyFileId : '';  //fascicolo
    callToExport+= '";"';
    callToExport+= callSessionView ? callSessionView.Company._id : '';  //dati azienda
    callToExport+= '";"';
    callToExport+= callSessionView ? callSessionView.Company.BusinessName : '';  //dati azienda
    callToExport+= '";"';
    callToExport+= callSessionView ? callSessionView.Company.TaxCode : '';  //dati azienda
    callToExport+= '"';
    print(callToExport);
});

```

estrazione richieste (seconda estrazione richiesta da chiara in data 11/8)

```
var i = 0;
db.getCollection('prestiProRequests').find({}).forEach(request => {

   
    var columns = ["Id lead","Id azienda","Data richiesta","Banca"];
    if (i == 0) {
        print('"' + columns.join('";"') + '"');        
    }
    i++;

    
    var requestDate = new Date(request.DataRichiesta).toISOString();

    var callToExport = '';    
    callToExport+= '"';
    callToExport+= request.LeadId;
    callToExport+= '";"';
    callToExport+= request.CompanyId;
    callToExport+= '";"';
    callToExport+= requestDate.substring(0,10);
    callToExport+= '";"';
    callToExport+= request.CodiceBanca;
    callToExport+= '"';
    print(callToExport);
});

```