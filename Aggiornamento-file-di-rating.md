Il file contiene dei valori che servono ad eseguire dei calcoli per il preventivatore di Caiman.

Il task consiste nell'aggiornare il file di rating già contenuto in Caiman.Backend con la nuova versione del file. Il file da sostituire si trova nella ella directory:
```
Modules > API >engine > excel
```
Si deve sostituire il file
```
RatingFile.xlsx
```
Con il nuovo file di rating fornito da NSA.
Si devono poi lanciare i test
```
dotent test
```
Se tutti i test sono Passed il task è terminato.

I test che riguardano il file di rating sono nel file:
```
ExcelEngineFixture.cs
```

Se ci sono dei test che falliscono bisogno aggiornare i test in accordo con i risultati ottenuti dal file di rating.