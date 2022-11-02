La configurazione di nuovi utenti di login per il db SQL richiede azioni leggermente diverse tra l'ambiente di test e quello di produzione, dato che per il db di produzione è configurata la procedura di replica.

Creare una issue nel repo di backlog-nsa con questo standard:   
*{NomeProgettoPerCuiSiRichiedeLaCreazioneUtente}: configurare utente specifico per accesso a SQL server*

Nella issue allegare gli script effettivamente utilizzati (attenzione alle password e ai permessi) per la creazione dell'utente negli ambienti di test e produzione (es. https://gitlab.com/codiceplastico/NsaGroup/backlog-nsa/issues/4484): questo ci permette di poter recuperare facilmente l'utente e la password configurati.

# AMBIENTE DI TEST 
  
In ambiente di test è sufficiente modificare opportunamente questo script:

```sql
USE master
GO
CREATE LOGIN {nomeLogin} WITH PASSWORD=N'{passwordDiTest}', DEFAULT_DATABASE=RobinHood, 
CHECK_EXPIRATION=OFF, CHECK_POLICY=OFF
GO
USE RobinHood
GO
CREATE USER {nomeLogin} FOR LOGIN {nomeLogin}
GO
USE RobinHood
GO
EXEC sp_addrolemember N'db_datareader', N'{nomeLogin}'
EXEC sp_addrolemember N'db_datawriter', N'{nomeLogin}'
GO
```

Sostituire:
*  {nomeLogin} con il nome prescelto per l'utente;
*  {passwordDiTest} con la password prescelta per l'accesso al db di test. Lo standard utilizzato prevede una password costituita da 20 caratteri alfanumerici maiuscoli o minuscoli (utilizzare un qualunque generatore di password online)
 
Inserire tante invocazioni alla store procedure `sp_addrolemember` quanti sono i ruoli da attribuire all'utente.

# AMBIENTE DI PRODUZIONE   
 
In ambiente di produzione bisogna creare il nuovo utente **sul db primario** (tendenzialmente il db sulla vm PRODSQL03.nsa.local - ip 192.168.1.155). Per verificare quale sia il db primario, è possibile collegarsi via Sql Server Management Studio a `prodsqlrobinhood.nsa.local` ed espandere la sezione "Always On High Availability" come mostrato nell'immagine.

![image](https://user-images.githubusercontent.com/97305465/175963367-069cfd8b-ec5a-4f8a-9b67-47f1c68a1393.png)


**DATABASE PRIMARIO**    
Utilizzare lo stesso script utilizzato per l'ambiente di test, ricordandosi di utilizzare lo stesso nome utente e di generare una nuova password. 

```sql
USE master
GO
CREATE LOGIN {nomeLogin} WITH PASSWORD=N'{passwordDiProduzione}', DEFAULT_DATABASE=RobinHood, 
CHECK_EXPIRATION=OFF, CHECK_POLICY=OFF
GO
USE RobinHood
GO
CREATE USER {nomeLogin} FOR LOGIN {nomeLogin}
GO
USE RobinHood
GO
EXEC sp_addrolemember N'db_datareader', N'{nomeLogin}'
EXEC sp_addrolemember N'db_datawriter', N'{nomeLogin}'
GO
```

**DATABASE REPLICA**    
Per allineare l'utente anche sul db secondario *NON* si deve assolutamente eseguire lo stesso script sul nuovo db.

Per fare in modo che l'utente creato sul db secondario corrisponda esattamente a quello creato sul db primario seguire i seguenti passi (passi standard*):

*  Aprire una console powershell
*  Eseguire questo script (potrebbe richiedere 1-2 minuti per completarsi)

```powershell
$cred = Get-Credential
Copy-DbaLogin -Source PRODSQL03.nsa.local -SourceSqlCredential $cred -Destination PRODSQL04.nsa.local -DestinationSqlCredential $cred -ExcludeSystemLogins
```

N.B. La replica (PRODSQL04.nsa.local) si trova sull'ip 192.168.201.155


Se è **la prima volta** che si procede alla copia degli utenti è necessario:
*  Aprire una console powershell con autorizzazioni di amministratore
*  Eseguire questo script

```powershell
# Install-Module dbatools
```

Si aprirà un pop up con richiesta di login, inserire le credenziali dell'utente `sa` del db di prod e proseguire.
Potrebbero essere richieste un paio di conferme: dare sempre indicazioni per proseguire.
*  Chiudere powershell
*  Aprire una console powershell 
*  Eseguire questo script per impostare SPGallery come trusted

```powershell
Set-PSRepository -Name PSGallery -InstallationPolicy Trusted
```

*  Passare quindi ai passi standard definiti sopra*

Questa procedura si occupa di copiare le caratteristiche di tutti gli utenti che non sono già presenti sul nuovo db.


**Nota**:
se si sono modificati i permessi di un utente già allineato sul db replica, per allineare le modifiche eseguire questo comando
`Copy-DbaLogin -Source PRODSQL03.nsa.local -SourceSqlCredential $cred -Destination PRODSQL04.nsa.local -DestinationSqlCredential $cred -ExcludeSystemLogins -Login XXX -force` sostituendo XXX con il nome dell'utente modificato. In questo modo l'utente verrà ri-creato sulla destinazione.

**Come verificare i permessi esistenti per gli utenti su un db**
```
SELECT DP1.name AS DatabaseRoleName,   
   isnull (DP2.name, 'No members') AS DatabaseUserName   
 FROM sys.database_role_members AS DRM  
 RIGHT OUTER JOIN sys.database_principals AS DP1  
   ON DRM.role_principal_id = DP1.principal_id  
 LEFT OUTER JOIN sys.database_principals AS DP2  
   ON DRM.member_principal_id = DP2.principal_id  
WHERE DP1.type = 'R'
ORDER BY DP2.name;  
```