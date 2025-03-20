Alle tabellene vil bli opprettet i fly.db og fyllt ut med den oppgitte informasjonen samt brukstilfellene ved å kjøre "opprettDatabase.py". 

Eksempeldata/Spørringer du kan teste brukstilfellene med: 

#Brukstilfelle 5
SELECT Flyselskap.navn AS Flyselskapnavn, Flytype.navn AS Flytypenavn, count(Flytype.navn) AS "Antall fly" FROM Fly INNER JOIN Flytype ON Fly.flytype = Flytype.navn INNER JOIN Flyselskap ON Flyselskap.flyselskapId = Fly.flyselskap GROUP BY Flyselskap.navn, Flytype.navn;

#Brukstilfelle 7


#Brukstilfelle 8
Kjør scriptet Finne_ledige_seter. Bruk for eksempel WF1302 som flyrutenummer og 01.04.2025 som dato. Eller flyrutenummer SK888 og dato 01.04.2025 for å se ledige seter på en flyvning med flere delflyvninger.