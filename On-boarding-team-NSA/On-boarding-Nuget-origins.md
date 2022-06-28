### Nuget sources in Visual Studio

Da Visual Studio, prima di compilare la solution, è necessario configurare l'origine dei pacchetti Nuget di NSA dal menù 
VS 2019 *Strumenti > Opzioni > Gestione pacchetti NuGet > Origine pacchetti* ed impostando i seguenti valori:

1. http://192.168.1.134:8081/nuget (per scaricare i pacchetti si dovrà essere connession alla VPN di NSA)
2. https://www.myget.org/F/codiceplastico/api/v3/index.json (VS 2015+) o https://www.myget.org/F/codiceplastico/api/v2 (VS 2012+)

Se a questo punto avete ancora errori su alcuni pacchetti collegatevi in remoto al server 192.168.1.134, recuperate sul desktop i pacchetti mancanti e sostituiteli a quelli nella vostra cartella di progetto.