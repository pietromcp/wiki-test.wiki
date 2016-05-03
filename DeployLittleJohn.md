Deploy Little John

Da un pc che si puo' collegare in vpn ad NSA:

 - incrementare il numero di versione dell'applicazione nel file VersionInfo.cs che trovate nella folder src
   - [assembly: AssemblyVersion("2.1.xx")]
   - [assembly: AssemblyFileVersion("2.1.xx")]
   - --> incrementare xx di 1
 - fare checkout di test
 - merge dev in test
 - aprire una console PowerShell
 - posizionarsi nella folder root dell'applicativo
 - `Import-Module .\tools\psake\psake.psm1`
 - `Invoke-psake .\default.ps1 -t publish -properties @{"vpn"="nome della vostra VPN"}`

Per fare il deploy in prod invece che in test, l'ultimo comando deve essere:
 - `Invoke-psake .\default.ps1 -t publish -properties @{"vpn"="nome della vostra VPN";"config"="Prod'}`