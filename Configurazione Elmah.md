**Cos'è *Elmah***
[ELMAH (Error Logging Modules and Handlers)][1] is an application-wide error logging facility that is completely pluggable. It can be dynamically added to a running ASP.NET web application, or even all ASP.NET web applications on a machine, without any need for re-compilation or re-deployment.

**Elmah e GesFin1**
In GesFin1, Elmah è stato configurato per loggare tutte le *unhandled exception* su SqlServer, in modo che siano "persistenti" e durabili a possibili riavvii del/i web server.  

Per la configurazione è stato seguito quanto documentato nel seguante articolo: [Configuring ELMAH to use SQL Server][2]  


  [1]: http://elmah.github.io/
  [2]: http://www.andyfrench.info/2014/07/configuring-elmah-to-use-sql-server.html