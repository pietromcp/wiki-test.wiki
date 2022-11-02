# Attivazione nuovo utente

Per configurare un nuovo sviluppatore è necessario effettuare attività in Gesfin e sul relativo portale banca.

### Gesfin
*  inserire lo sviluppatore nella tabella `BanksSupervisors` -> la colonna Descrizione è popolata con il *COGNOME* *NOME* dello sviluppatore (attenzione: mantenere lo standard per cui viene inserito prima il cognome e poi il nome!).    
La colonna Email è popolata con la mail dello sviluppatore: attualmente non viene utilizzata da Gesfin.

*  inserire la configurazione del legame sviluppatore - banca nella tabella `BanksSupervisorsRelationships` -> la colonna SupervisorId deve essere popolata con l'id della tabella BanksSupervisors relativo al nuovo sviluppatore.    
La colonna BankId deve essere popolata con l'id della banca di appartenenza dello sviluppatore (si deduce da richiesta NSA o da email).        
La colonna Enabled identifica se lo sviluppatore è attivo (1) o meno(0).    
Uno sviluppatore può essere legato a più banche e per ciascuno potrebbe essere attivo o meno.

L'associazione degli utenti alle aree ed alle filiali della banca viene gestita da NSA tramite le apposite funzioni di esportazione/importazione degli utenti presenti nella pagina di gestione delle aree della banca (Gestione > Gestione banche > Visualizza (colonna Aree) > Azioni).

Esempi di query:  
```
INSERT INTO [dbo].[BanksSupervisors] ([Description], [EMail]) VALUES ('<COGNOME NOME>', '<EMAIL>')

INSERT INTO [dbo].[BanksSupervisorsRelationships] ([SupervisorId], [BankId],[Enabled]) 
VALUES (<SUPERVISORID>, <BANKID>, 1)
```

### Portale Banca
A livello di portale banca è necessario configurare l'utenza di accesso per il nuovo sviluppatore.  
L'utenza di uno sviluppatore è memorizzata nella collection *Utente* del db mongo del portale (db bpm per Portale BancoBpm e db bvs per portale Banca BVS).  
L'utenza di ciascuno sviluppatore è caratterizzata dalla mail utilizzata come username e dal nome configurato come password (standard adottato per entrambi i portali banca).  
La password viene salvata sul db dopo essere stata "hashata".  
Per poter definire il documento di ciascuno sviluppatore è possibile utilizzare il semplice progettino allegato qui sotto [generazionePasswordBpm.zip](uploads/17f4109127ceb0b0851ff808a4666045/generazionePasswordBpm.zip).    
Per poter eseguire il programmino è necessario configurare la proprietà `sviluppatori` con i riferimenti dei nuovi utenti da creare e definire la banca di riferimento dello sviluppatore; il programmino si occupa di hashare la psw e generare un token di riferimento per lo sviluppatore.   
Il json ottenuto deve essere inserito come nuovo documento nella collection degli utenti.  
Dopo aver configurato gli sviluppatori, effettuare a campione delle prove di login sul portale di produzione, in modo da verificare che sia tutto ok.

# Disattivazione utente

Per configurare un nuovo sviluppatore è necessario effettuare attività in Gesfin e sul relativo portale banca.

### Gesfin

*  Nella tabella `BanksSupervisorsRelationships` impostare 'Enabled =0' nella riga che rappresenta l'associazione tra utente e banca 
*  Nella tabella `BanksSupervisorsAreasRelationships` cancellare ogni eventuale associazione dell'utente con aree della banca
*  Nella tabella `BanksSupervisorsSubsidiariesRelationships` cancellare ogni eventuale associazione dell'utente con filiali della banca

Esempi di query:  
```
UPDATE BanksSupervisorsRelationships SET ENabled = 0 where SupervisorId = xx and BankId = yy
DELETE FROM BanksSupervisorsAreasRelationships where SupervisorId = xx and BankId = yy
DELETE FROM BanksSupervisorsSubsidiariesRelationships where SupervisorId = xx and BankId = yy
```

### Portale Banca
Nella collection `Utente` del mongodb del portale cancellare il documento relativo all'utente che deve essere disattivato.
