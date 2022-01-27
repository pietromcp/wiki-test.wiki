Per aggiungere il change tracking ad una tabella SQL e rendere possibile la pubblicazione di messaggi su coda RabbitMQ in seguito all'insert, update o delete di righe, è necessario seguire i seguenti 3 steps: 

## Step 1 - Script modifica database
1. Aprire la solution `RobinHood.Database`
2. Pullare il branch `dev` e creare un branch dedicato alla modifica
3. Aggiungere nella cartella `Migrations` del progetto `CodicePlastico.RobinHood.DatabaseMigrator.Resources` una classe che conterrà la migrazione da applicare in fase di rilascio. La classe avrà il seguente nome: `M00<migrazione>_issues<numero_issue_repo_robinhood>.cs`
4. Inserire nella classe il seguente codice 
   ```
   using Migrator.Framework;

   namespace CodicePlastico.RobinHood.DatabaseMigrator.Resources.Migrations
   {
    [Migration(<migrazione>)]
    public class M00<migrazione> : Migration
    {
        public override void Up()
        {
            Database.ExecuteNonQuery("ALTER TABLE [dbo].[<nome_tabella>] ENABLE CHANGE_TRACKING WITH(TRACK_COLUMNS_UPDATED = ON)");
            Database.ExecuteNonQuery("INSERT INTO Settings.ChangeTrackingContexts (Name, LatestVersion) VALUES ('dbo.<nome_tabella>', 1)");
        }

        public override void Down()
        {
            Database.ExecuteNonQuery("DELETE FROM Settings.ChangeTrackingContexts WHERE Name = 'dbo.<nome_tabella>'");
            Database.ExecuteNonQuery("ALTER TABLE [dbo].[<nome_tabella>] DISABLE CHANGE_TRACKING");
        }
    }
   }
   ```
   dove: 
   - `<nome_tabella>` è il nome della tabella alla quale vogliamo aggiungere il tracking
   - `<migrazione>` è il numero della migration, ad esempio 891
   - `<numero_issue_repo_robinhood>` è il numero della issue nel repo robinhood
5. Eseguire il tool `CodicePlastico.Robinhood.DatabaseMigrator` e verificare che sia stato effettuato l'aggiornamento alla versione desiderata
6. Committare, pushare ed aprire merge request per approvare il merge sul branch `dev`

## Step 2 - Aggiunta messaggio 
1. Aprire la solution `GesFin.Messages`
2. Aggiornare il branch `master`
3. Aggiungere al progetto `GesFin.ChangeTracking.Global.Messages` la classe `I<nome_tabella_singolare>RowModified_v1.cs` contenente il seguente codice 
   ```
   using System;

   namespace GesFin.ChangeTracking.Global.Messages
   {
    public interface I<nome_tabella_singolare>RowModified_v1 : IRowModified<Guid>
    {
    }
   }
   ```
   dove: 
   - `<nome_tabella_singolare>` è il nome della tabella alla quale vogliamo aggiungere il tracking, reso singolare. Se ad esempio, volessimo aggiungere il messaggio per la tabella `Companies`, la classe si chiamerà `ICompanyRowModified_v1`
   
   **Attenzione!** La classe eredita da `IRowModified<Guid>` dove `Guid` è il tipo della chiave primaria della tabella. Se la chiave primaria fosse `int`, la nostra classe dovrebbe ereditare da `IRowModified<int>`
4. Committare e pushare la modifica su `master` con il commento `Aggiunta interfaccia I<nome_tabella>RowModified_v1`
5. Aprire il file `GesFin.ChangeTracking.Global.Messages.nuspec` del progetto `GesFin.ChangeTracking.Global.Messages` e modificare il campo version, incrementando la minor
   ```
   <?xml version="1.0"?>
   <package>
     <metadata>
       <id>GesFin.ChangeTracking.Global.Messages</id>
       <version>2.12</version>
       <authors>CodicePlastico srl</authors>
       <owners>CodicePlastico srl</owners>
       <requireLicenseAcceptance>false</requireLicenseAcceptance>
       <description>Messages related to database/table change tracking</description>
       <copyright>Copyright © CodicePlastico srl 2018</copyright>
     </metadata>
   </package>
   ```
6. Committare e pushare la modifica su `master` con il commento `Deploy: GesFin.ChangeTracking.Global.Messages 2.11 -> 2.12`
7. Attendere il rilascio effettuato con [TeamCity](http://192.168.1.134/overview.html): se è **success**
[[/uploads/cbf37c91d1ee71c2c556aa95e5e394f0/image.png|image]]
   verrà rilasciato il nuovo pacchetto Nuget.
   
## Step 3 - Aggiunta Job di pubblicazione del messaggio
1. Aprire la solution `RobinHood.Server`
2. Aprire il pannello `Console di Gestione pacchetti` ed eseguire il comando
`Update-Package GesFin.ChangeTracking.Global.Messages -ProjectName CodicePlastico.RobinHood.ACL -Version 2.13` dove 2.13 è la versione della libreria `GesFin.ChangeTracking.Global.Messages` modificata al punto precedente.
[[/uploads/8a4d945d90dff963be082dd06a79caca/image.png|image]]
3. Aprire il progetto `CodicePlastico.RobinHood.ACL` e creare un cartella `<nome_tabella>` in `Runtime\Jobs`
4. All'interno di questa cartella creiamo una classe `<nome_tabella_singolare>RowModified.cs` contenente il seguento codice
   ```
   using Gesfin.Messages.Common;
   using GesFin.ChangeTracking.Global.Messages;
   using System;

   namespace CodicePlastico.RobinHood.ACL.Runtime.Jobs.<nome_tabella>
   {
       public class <nome_tabella>RowModified : I<nome_tabella_singolare>RowModified_v1
       {
           public MessageHeaders Headers { get; set; }
           public Guid PrimaryKey { get; set; }

           public string TableName => "dbo.<nome_tabella>";
           public string[] Columns => new string[] { };
           public string Context => string.Empty;
        
       }
   }
   ```
   **ATTENZIONE!** Il nome della classe contiene il nome della tabella `<nome_tabella>`, ma al singolare. Ad esempio, se la tabella si chiamasse `Companies`, la classe si chiamerebbe `CompanyRowModified`. Per questo abbiamo riportato negli esempi di questo capitolo il placeholder `<nome_tabella_singolare>` .
5. All'interno di questa cartella creiamo una classe `<nome_tabella>ChangeTrackingJob.cs` contenente il seguento codice
   ```
   using System;
   using System.Configuration;
   using CodicePlastico.RobinHood.ACL.ComponentModel;
   using CodicePlastico.RobinHood.ACL.Runtime.Jobs.ChangeTracking;
   using MassTransit;
   using Quartz;

   namespace CodicePlastico.RobinHood.ACL.Runtime.Jobs.<nome_tabella>
   {
       [DisallowConcurrentExecution]
       class <nome_tabella>ChangeTrackingJob : ChangeTrackingJob<<nome_tabella_singolare>RowModified, Guid>
       {
           public override string TableName => "dbo.<nome_tabella>";

           protected override string PrymaryKeyColumn => "Id";

           public <nome_tabella>ChangeTrackingJob(IConnectionFactory connectionFactory, IBus bus)
            : base(connectionFactory, bus)
           {
           }

           public class Configuration : DefaultScheduledJobConfiguration<<nome_tabella>ChangeTrackingJob>
           {
               public override TimeSpan TimeSpan => TimeSpan.FromSeconds(Convert.ToInt32(ConfigurationManager.AppSettings["NotifyJobsTimeSpan"]));
           }
       }
   }
   ```
6. Nel file `App.Config` del progetto `CodicePlastico.RobinHood.ACL`, aggiungere la chiave `<add key="EnableACL<nome_tabella>ChangeTracking" value="1" />` al nodo `<appSettings>`
7. Nel file `JobsRegistry.cs` presente nella cartella `Configuration` del progetto `CodicePlastico.RobinHood.ACL`, aggiungere il codice
   ```
   // <nome_tabella> Change Tracking
   if (ConfigurationManager.AppSettings["EnableACL<nome_tabella>ChangeTracking"] == "1")
   {
      For<IJob>()
         .Transient()
         .Use<CodicePlastico.RobinHood.ACL.Runtime.Jobs.<nome_tabella>.<nome_tabella>ChangeTrackingJob>()
         .Named("CodicePlastico.RobinHood.ACL.Runtime.Jobs.<nome_tabella>.<nome_tabella>ChangeTrackingJob");

      For<IScheduledJobConfiguration>()
         .Singleton()
         .Use<CodicePlastico.RobinHood.ACL.Runtime.Jobs.<nome_tabella>.<nome_tabella>ChangeTrackingJob.Configuration>();
   }
   ```
## Step 4 - Testare il flusso in local
Per testare sulla propria macchina questo flusso seguire i seguenti passaggi:
- collegarsi al proprio RabbitMQ locale
- creare una coda di prova in virtual host gesfin1
- creare esplicitamente exchange di tipo fanout con nome `GesFin.ChangeTracking.Global.Messages:I<nome_tabella_singolare>RowModified_v1`  (sostituire opportunamente <nome_tabella_singolare>)
- creare binding tra tale exchange e la coda creata al primo punto
- fare un insert/update su una o più righe della tabella interessata dal change tracking
lanciare ACL
- ci aspettiamo nella coda N messaggi di tipo `CodicePlastico.RobinHood.ACL.Runtime.Jobs.<nome_tabella>:<nome_tabella_singolare>RowModified`