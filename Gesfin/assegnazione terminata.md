Ciao Marco,
ho pensato ad una possibile query che possa darti la possibilita' di valutare se il processo di assegnazione e' terminato sulle aziende importate con il flusso di aida.

Questa dovrebbe essere ok:

SELECT 
	C.BusinessName AS RagioneSociale,
	C.TaxCode AS CodiceFiscale,
	B.Code AS Banca
FROM
	Staging.Companies T
	INNER JOIN Companies C ON C.TaxCode = T.CodiceFiscale
	INNER JOIN AssignedBanks AB ON C.Id = AB.CompanyId
	INNER JOIN Banks B ON B.Id = AB.BankId
	LEFT JOIN Gesfin3.Assegnazioni A ON C.TaxCode = A.CodiceFiscaleAzienda AND B.Code = A.IdBanca
WHERE
	T.IsNew = 1
	AND A.Id IS NULL
	
Quando non ti torna alcun record vuol dire che il processo e' terminato	
