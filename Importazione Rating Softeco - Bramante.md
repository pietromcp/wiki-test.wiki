il file csv deve essere denominato companyBankRatings.csv e deve essere posizionato, per l'ambiente di test, nella cartella "D:\ImportazioneRatingSofteco" sul server ove è ubicato il database sql, quindi sul server 176.

Già che ci sono, qualche altra nota:
- Ad ogni importazione viene creata una riga nella tabella di UI.
- Lo stato di ogni importazione può assumere tre valori, identificati da tre diverse icone: 1) importazione in corso 2) importazione conclusa correttamente 3) importazione conclusa con errori.

Nella folder di cui sopra trovi già un file che avevo usato io per il primo test. Puoi sovrascriverlo senza problemi.
Per testare una importazione con errori, puoi denominare il file csv con un nome errato diverso da quello indicato. Il sistema non troverà il file corretto e andrà in errore, specificando che non trova un file denominato come vuole lui
Quando un'importazione termina correttamente senza errori, viene data indicazione di quante righe sono state importate. Questo perchè (potenzialmente) potrebbero essere presenti delle taxCode errate. In questo caso le righe con taxCode non presenti in Gesfin1 vengono ignorate. Per testare questo scenario, basta che inventi una partita iva sbagliata (ex. "123") .
Per qualsiasi altra info sono a disposizione.
