--Lanciare una query alla volta

-- PRIMA QUERY
select P.CompanyFileAttachmentId from Polizze P
Where P.CompanyFileAttachmentId in (
select CFA.Id from 
Staging.IdStreams S
join CompanyFileAttachmentStream CFAS
on S.IdStream = CFAS.Id
join CompanyFileAttachments CFA
on CFA.StreamId = CFAS.Id
)


-- SECONDA QUERY
select * from 
Staging.IdStreams S
join CompanyFileAttachmentStream CFAS
on S.IdStream = CFAS.Id
join CompanyFileAttachments CFA
on CFA.StreamId = CFAS.Id
where CFA.Id in (
--mettere gli Id Attachments risultati dalla query prima, separati da virgole e con singoli apici. Non importa se ci sono doppioni.
)


--TERZA QUERY
delete from Staging.IdStreams 
where IdStream in (
--mettere gli IdStream (colonna si chiama proprio così) risultati dalla query prima, separati da virgole e con singoli apici. Non importa se ci sono doppioni.
)

--QUARTA QUERY
select * from Staging.IdStreams
