Script da eseguire sul db Mongo PrestiPro.Contact per estrarre i dati delle chiamate in formato csv:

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