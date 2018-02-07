Dopo aver ripristinato in ambiente di test il db di produzione di Robinhood, è necessario eseguire una serie di aggiornamenti sui dati sensibili dei contatti delle aziende, delle banche e sullo storico delle mail, in modo da evitare di inviare mail con contenuto e destinatari reali dall'ambiente di test.
Aggiornare anche i riferimento alle mail degli operatori nsa e i dati di accesso al google calendar dei consulenti (da sostituire con dati di accesso a calendario di test).

Di seguito i vari aggiornamenti

```
select * from AppointmentsMail 
--update appointmentsmail
--set 
-- [From] = 'm.zanaglio@grupponsa.it', 
--[To] = '',
--sent = 1,
--cc = ''

select * from AppointmentsMailAssic

--update AppointmentsMailAssic 
--set [From] = 'm.zanaglio@grupponsa.it',
--[To] = '', 
--[CC] = '',
--Sent = 1

select * from BankAreas

--update bankareas
--set referentemail = 'm.zanaglio@grupponsa.it',
--authorizationEmail = 'm.zanaglio@grupponsa.it',
--TitleSearchEMail = 'm.zanaglio@grupponsa.it'

select * from banks

--update banks
--set 
--referentphone = null,
--ReferentEMail = 'm.zanaglio@grupponsa.it',
--AuthorizationEMail = 'm.zanaglio@grupponsa.it',
--TitleSearchEMail = 'm.zanaglio@grupponsa.it',
--HeadOfficeEmail = 'm.zanaglio@grupponsa.it'

select * from BankSubsidiaries

--update banksubsidiaries
--set email = 'm.zanaglio@grupponsa.it',
--referentemail = 'm.zanaglio@grupponsa.it',
--authorizationEmail = 'm.zanaglio@grupponsa.it',
--TitleSearchEMail = 'm.zanaglio@grupponsa.it'

select * from banksubsidiariesextension

--update banksubsidiariesextension
--set emailvice = 'm.zanaglio@grupponsa.it',
--note = ''

select * from companycontacts

--update companycontacts
--set mobilenumber = null,
--phonenumber = null,
--email = null

select * from mailreportbanca

--update mailreportbanca
--set [to] = 'm.zanaglio@grupponsa.it',
--[cc] = 'm.zanaglio@grupponsa.it'

select * from MailRichiesteAgevolazioni

--update MailRichiesteAgevolazioni
--set [To] = 'm.zanaglio@grupponsa.it'
--where [To] is not null

--update MailRichiesteAgevolazioni
--set [Cc] = 'm.zanaglio@grupponsa.it'
--where [Cc] is not null

select * from list.cambiodatamails

--update list.cambiodatamails
--set [To] = 'm.zanaglio@grupponsa.it'
--where [To] is not null

--update list.cambiodatamails
--set [Cc] = ''
--where [Cc] is not null

select * from list.titlesearchmails

--update list.TitleSearchMails
--set [to] = 'm.zanaglio@grupponsa.it'
--where [to] <> null or [to] <> ''

select * from users

--update users
--set email =  'm.zanaglio@grupponsa.it'

--update users
--set googlecalendaruri = 'gesfin.test@gmail.com'
--where googlecalendaruri <> null or googlecalendaruri <> ''

--update users
--set googleusername = 'gesfin.test@gmail.com'
--where googleusername <> null or googleusername <> ''

--update users
--set GooglePassword = 'gesfin.test_11'
--where GooglePassword <> null or GooglePassword <> ''
```

Inoltre devono essere aggiornati i dati di accesso dei vari utenti di applicazioni/servizi per utilizzare quelli di test e non quelli di produzione -> tra gli users di Robinhood compariranno tutti gli utenti creati, ma bisognerà provvedere a creare l'utente di login su master (perchè il backup non riguarda anche master e quindi i dati di login vanno persi) e a ricreare il link tra l'utente login master e lo user di robinhood (oppure in base agli script che si possiedono: cancellare user di robinhood e ricrearli nuovamente).
Esempi di script da eseguire:

```
USE master
GO
CREATE LOGIN toDoInserireNomeUtente WITH PASSWORD=N'toDoInserirePsw', DEFAULT_DATABASE=RobinHood, CHECK_EXPIRATION=OFF, CHECK_POLICY=OFF
GO

USE Robinhood
EXEC sp_change_users_login 'AUTO_FIX' , 'toDoInserireNomeUtenteCratoComeLogin'

```