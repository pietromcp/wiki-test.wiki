-- Prima di eseguire questa query, bisogna droppare la tabella Staging.IdStreams
DECLARE @EndDate Date
SET @EndDate = '2017-01-01'

DECLARE @ConsultantId INT
SET @ConsultantId = 212

SELECT ROW_NUMBER() OVER(ORDER BY T.IdStream DESC) AS Number, T.IdStream
INTO Staging.IdStreams
FROM
(
	SELECT DISTINCT CFAS.Id AS IdStream
	FROM CompanyFileAttachmentStream CFAS
	JOIN CompanyFileAttachments CFA on CFAS.Id = CFA.StreamId
	JOIN CompanyFiles CF on CFA.CompanyFileId = CF.Id
	WHERE CF.CreationDate < @EndDate
	AND CFAS.Id NOT IN (SELECT Id FROM CompanyFileAttachmentStreamArchive)
	AND CFAS.Id NOT IN (SELECT StreamId FROM DocumentsData)
	AND CFAS.Id NOT IN (SELECT StreamId FROM List.BankAllocationMails)
	AND CFAS.Id NOT IN (SELECT StreamId FROM List.BankReallocationMails)
	AND CFA.ID NOT IN (SELECT IdFile FROM ConfermeGaranzia WHERE IdFile IS NOT NULL)
	AND CFA.ID NOT IN (SELECT IdFile FROM AlertFascicoliDeliberati WHERE IdFile IS NOT NULL)
	AND CF.ConsultantId = @ConsultantId
) T


select * from Staging.IdStreams 