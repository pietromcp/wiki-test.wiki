Per abilitare la sezione _Analisi_ ad un utente di Gesfin è necessario:     
1. recuperare l'id utente 
    `select * from users where account = <nome_utente>`      
2. aggiungere l'abilitazione
    `INSERT INTO [dbo].[UtentiUfficioAnalisi] ([IdUtente]) VALUES (<id_utente>)`