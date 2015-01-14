**14/01/2015** 
Abbiamo riscontrato delle difficolta' nell'eseguire il deploy di Gesfin2 da una macchina con Visual Studio 2013. Per risolvere il problema, abbiamo compiuto i seguenti passi:

 - Copiato il file "Microsoft.Build.Tasks.v12.0.dll" dalla folder C:\Program Files (x86)\MSBuild\12.0\Bin alla folder C:\Windows\Microsoft.NET\Framework64\v4.0.30319
 - In Visual Studio, abbiamo dovuto modificare la configurazione di publish, perche' puntava alla cartella C:\Temp\publish. L'abbiamo invece fatta puntare al path: (cartella del nostro progetto Gesfin2)\source\publish

In questo modo il deploy e' andato a buon fine.