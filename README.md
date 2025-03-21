## Brukstilfelle 1-4

Alle tabellene vil bli opprettet i fly.db og fylt ut med den oppgitte informasjonen samt brukstilfellene ved å kjøre "opprettDatabase.py". 

Eksempeldata/Spørringer du kan teste brukstilfellene med: 

## Brukstilfelle 5
I terminalen, åpne databasen med "sqlite3 fly.db". Så bruk spørringen:
SELECT Flyselskap.navn AS Flyselskapnavn, Flytype.navn AS Flytypenavn, count(Flytype.navn) AS "Antall fly" FROM Fly INNER JOIN Flytype ON Fly.flytype = Flytype.navn INNER JOIN Flyselskap ON Flyselskap.flyselskapId = Fly.flyselskap GROUP BY Flyselskap.navn, Flytype.navn;

Da skal dette resultatet komme:
Norwegian|Boeing 737 800|4
SAS|Airbus a320neo|4
Widerøe|Dash-8 100|3

## Brukstilfelle 6
**Kjør filen oppgave6.py**

- Skriv inn en flyplasskode.
    - Gyldige verdier for flyplass er: OSL, SVG, TRD, BOO, BGO.
- Deretter skriv inn en ukedag. F.eks "mandag".
- Skriv enten "avgang" eller "ankomst", avhengig av hva du vil se.

### Antagelser for oppgaven:

Tolker oppgaven som at dersom man skriver «avgang», skal man få opp rutenummer, avgangstid og hvor flyet skal, og dersom man skriver «ankomst», skal man få opp rutenummer, ankomsttid og hvor flyet har vært.

Og at man kun skal løse oppgaven basert på dataene som er oppgitt i prosjektet. Altså med maksimum 1 mellomlanding.<p>


## Brukstilfelle 7
Kjør kommando:
sqlite3 fly.db < oppgave7.sql i terminalen. Resultatene skal nå vises i databasefilen.

## Brukstilfelle 8
Kjør scriptet Finne_ledige_seter. Bruk for eksempel WF1302 som flyrutenummer og 2025-04-01 som dato. Eller flyrutenummer SK888 og dato 2025-04-01 for å se ledige seter på en flyvning med flere delflyvninger.