**Contesto**

Tra le risorse notificate a Softeco abbiamo le aziende. In particolare Softeco ha la necessità, per ogni azienda, di sapere anche i relativi:

 - Elementi del consiglio di amministrazione: `representatives` (in G1 tabella CompanyPartners)
 - Partecipate: `shareholded` (in G1 tabella LinkedCompanies WHERE [Type] = 'Shareholded')
 - Partecipanti: `shareholding` (in G1 tabella LinkedCompanies WHERE [Type] = 'Shareholding')
 - Società di proprietà di singoli soci: `partnerCompanies` (in G1 tabella LinkedOtherCompaniesOwnedIndividualShareholders)

