 - Condizione necessaria: l'utente che chiedono di configurare in Gesdoc deve già essere stato creato in Gesfin1. Se così non fosse, chiedere a Fabrizio/Marco di crearlo
 - Recuperare da Gesfin1 l'id utente
 - MongoDb produzione Gesdoc (db `gesfin`), aggiungere un documento alla collection `utenti` (partire da uno esistente e modificarne l'id, l'account e i ruoli, in base alle indicazioni di Fabrizio/Marco)
 - si può fare un check ed accedere tramite navigazione in incognito al Gesdoc, inserendo le credenziali dell'utente, e si dovrebbe poter vedere le voci di menu abilitate per il/i ruolo/i impostato/i

Qualche nota:

 - Se viene richiesto ruolo scansionatore, vedere i ruoli di `s.cancelli`
 - Se viene richiesto ruolo operatore raccolta doc, vedere i ruoli di `s.maffi`
 - Se viene richiesto ruolo metadataro, vedere i ruoli di `d.entry3`

-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

Altra casistica che può avvenire:
_ti chiedo di abilitare l’utente gesdoc di XXX alle seguenti funzionalità: 
REPORT: assegnazione back office + assegnazione metadati
IMPOSTAZIONI: kofax attivo/disattivo_

Nel codice di Gesdoc, file `MenuBuilder.cs` (non lo copio in modo da non doverlo tenere allineato), si trova l'associazione tra le voci di menu e i ruoli che gli utenti devono possedere per visualizzare tale voce di menu.
In questo caso, poichè veniva richiesto che l'utente vedesse anche le voci di menu di `report` e `impostazioni`, dal MenuBuilder ho verificato che andava aggiunto ai ruoli attualmente esistenti per tale operatore anche il ruolo `Admin`