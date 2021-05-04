Passi per lanciare correttamente la Stored Procedure "ImportaClientiBanche" ~~(Nota: abbiamo dato ad NSA i permessi per poter eseguire questa SP in autonomia)~~

*  Il file Excel della banca deve essere convertito in formato CSV. Il separatore dei campi deve essere ';' e la prima riga del file deve contenere i nomi (header) delle colonne. Il file CSV deve avere le seguenti colonne:
1.	Ragione Sociale
2.	Codice fiscale
3.	Cliente banca (SI/NO/EX)
4.	Autorizzato per il contatto (SI/NO)
5.	Area
6.	Filiale
*  Il file CSV deve essere copiato sul server su cui viene eseguito SQL Server Management Studio, nella folder D:\AssegnazioneClientiBanca. Il nome del file CSV deve essere 'fileclientibanca.csv'.
*  Recuperare l'identificativo della banca tramite la query `SELECT * FROM Banks ORDER BY Code`
*  La stored procedure prende il parametro BankId (di tipo Int). Quindi si lancia tramite: `exec dbo.ImportaClientiBanca <BankId>`
*  La stored procedure modifica la tabella AssignedBanks. Prima di effettuare le modifiche, viene creata una copia di backup di questa tabella (la copia di backup si chiama Staging.AssignedBanks).
*  I valori della colonna "Cliente Banca" vengono copiati nella colonna TipoCliente di AssignedBanks nel modo seguente: se Cliente banca e' SI, TipoCliente e' 1; se Cliente banca e' NO, TipoCliente e' 0; se Cliente banca e' EX, TipoCliente e' 2; altrimenti, TipoCliente e' NULL.
*  I valori della colonna "Autorizzato per il contatto" vengono copiati nella colonna AutorizzazioneBanca di AssignedBanks nel modo seguente: se "Autorizzato per il contatto" e' SI, AutorizzazioneBanca e' 1; se "Autorizzato per il contatto" e' NO, AutorizzazioneBanca e' 2; altrimenti, AutorizzazioneBanca e' 0.
*  I valori SI e NO devono essere scritti in maiuscolo.

SE INDICATO TIPO CLIENTE "SI" VERIFICARE DCHE IL CAMPO DELLA RELATIVA FILIALE SIA SEMPRE COMPILATO.
VERIFICARE BENE IL FILE PRIMA DI PROCEDERE.

*  Al termine dell'esecuzione della SP, rinominare il file post-ponendo al nome data e banca (ad esempio,  `fileclientibanca20210504_BVS.csv`)


## Query di controllo per verificare che, in AssignedBanks, le colonne BankSubsidiaryId e BankId siano coerenti ##

Questa query estrae le righe di AssignedBanks per cui la filiale fa riferimento a una banca diversa da quella specifica in BankId.

```
SELECT *
FROM AssignedBanks AB
JOIN BankSubsidiaries BS on BS.Id = AB.BankSubsidiaryId
JOIN BankAreas BA on BA.Id = BS.BankAreaId
WHERE AB.BankId <> BA.BankId
```

```
SELECT 
	C.TaxCode AS CodiceFiscale,
	C.BusinessName AS RagioneSociale,
	B1.Code AS BancaAssegnazione,
	BS.[Description] AS FilialeAssegnazione,
	B2.Code AS BancaFiliale, 
	AB.AutorizzazioneBanca,
	AB.IsCustomer,
	AB.TipoCliente,
	AB.AssegnazioneManuale,
	AB.DataAssegnazione,
	AB.DataAggiornamentoBanca
FROM AssignedBanks AB
JOIN BankSubsidiaries BS on BS.Id = AB.BankSubsidiaryId
JOIN BankAreas BA on BA.Id = BS.BankAreaId
JOIN Banks B1 ON AB.BankId = B1.Id
JOIN Banks B2 ON BA.BankId = B2.Id
JOIN Companies C ON C.Id = AB.CompanyId
WHERE AB.BankId <> BA.BankId
```

Per verificare che la Stored Procedure non "sporchi" i dati di AssignedBanks (introducendo filiali che puntano a banche sbagliate), e' utile far girare la query prima e dopo l'esecuzione della SP.