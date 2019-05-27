Per configurare un nuovo sviluppatore è necessario effettuare attività in Gesfin e sul relativo portale banca.

# Gesfin
*  inserire lo sviluppatore nella tabella `BanksSupervisors` -> la colonna Descrizione è popolata con il *COGNOME* *NOME* dello sviluppatore (attenzione: mantenere lo standard per cui viene inserito prima il cognome e poi il nome!).    
La colonna Email è popolata con la mail dello sviluppatore: attualmente non viene utilizzata da Gesfin.

*  inserire la configurazione del legame sviluppatore - banca nella tabella `BanksSupervisorsRelationships` -> la colonna SupervisorId deve essere popolata con l'id della tabella BanksSupervisors relativo al nuovo sviluppatore.    
La colonna BankId deve essere popolata con l'id della banca di appartenenza dello sviluppatore (si deduce da richiesta NSA o da email).    
La colonna Enabled identifica se lo sviluppatore è attivo o meno.    
Uno sviluppatore può essere legato a più banche e per ciascuno potrebbe essere attivo o meno.


