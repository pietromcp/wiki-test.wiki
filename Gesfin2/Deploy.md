 - incrementare il numero di versione dell'applicazione nel file VersionInfo.cs che trovate nella folder source

   [assembly: AssemblyVersion("1.0.xx")]
   [assembly: AssemblyFileVersion("1.0.xx")]
   --> incrementare xx di 1
 - fare checkout di test
 - merge dev in test

**RILASCIO WEB/SERVICE APPLICATION**
 - fare publish dell'applicazione e copiare dll sul server di prod

**RILASCIO PACCHETTI NUGET**
 - aprire una console PowerShell
 - posizionarsi nella folder root dell'applicativo
         import file psake da littleJohn (in Gesfin2 psake non è presente) -> Import-Module ..\littlejohn\tools\psake\psake.psm1
 - Invoke-psake .\gesfin2.ps1 -t publish -properties @{"vpn"="nome della vostra VPN"}
 - se necessario anche rilascio del Sync:  Invoke-psake .\gesfin2.sync.ps1 -t publish -properties @{"vpn"="nome della vostra VPN"}

Per fare il deploy in prod invece che in dev, l'ultimo comando deve essere:
- Invoke-psake .\gesfin2.ps1 -t publish -properties @{"vpn"="nome della vostra VPN";"config"="Prod'}
- Invoke-psake .\gesfin2.sync.ps1 -t publish -properties @{"vpn"="nome della vostra VPN";"config"="Prod'}

**14/01/2015** 
Abbiamo riscontrato delle difficolta' nell'eseguire il deploy di Gesfin2 da una macchina con Visual Studio 2013. Per risolvere il problema, abbiamo compiuto i seguenti passi:

 - Copiato il file "Microsoft.Build.Tasks.v12.0.dll" dalla folder C:\Program Files (x86)\MSBuild\12.0\Bin alla folder C:\Windows\Microsoft.NET\Framework64\v4.0.30319
 - In Visual Studio, abbiamo dovuto modificare la configurazione di publish, perche' puntava alla cartella C:\Temp\publish. L'abbiamo invece fatta puntare al path: (cartella del nostro progetto Gesfin2)\source\publish

In questo modo il deploy e' andato a buon fine.