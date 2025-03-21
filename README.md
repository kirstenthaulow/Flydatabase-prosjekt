## Filforklaring
- databaseprosjekt.sql er sql-filen som lager tabellene i databasen og har inserts fra brukstilfelle 1-4
- flyDB.py er python-kildekode med sql
- fly.db er den tomme databasefilen
- opprettDatabase.py kjøres for å sette inn tabeller og verdier fra databaseprosjekt.sql i fly.db
- oppgave6.py er et script for brukstilfelle 6
- oppgave 7.sql er sql for brukstilfelle 7
- Finne_ledige_seter.py er et script for brukstilfelle 8


## Brukstilfelle 1-4

Alle tabellene vil bli opprettet i fly.db og fylt ut med den oppgitte informasjonen samt brukstilfellene ved å kjøre "opprettDatabase.py". 

## Brukstilfelle 5
I terminalen, åpne databasen med "sqlite3 fly.db". Så bruk spørringen:
SELECT Flyselskap.navn AS Flyselskapnavn, Flytype.navn AS Flytypenavn, count(Flytype.navn) AS "Antall fly" FROM Fly INNER JOIN Flytype ON Fly.flytype = Flytype.navn INNER JOIN Flyselskap ON Flyselskap.flyselskapId = Fly.flyselskap GROUP BY Flyselskap.navn, Flytype.navn;

Da skal dette resultatet komme:
Norwegian|Boeing 737 800|4
SAS|Airbus a320neo|4
Widerøe|Dash-8 100|3

## Brukstilfelle 6

Kjør filen "oppgave6.py"

- Skriv inn en flyplasskode.
    - Gyldige verdier for flyplass er: OSL, SVG, TRD, BOO, BGO.
- Deretter skriv inn en ukedag. F.eks "mandag".
- Skriv enten "avgang" eller "ankomst", avhengig av hva du vil se.

EKSEMPEL
Når du skriver inn flyplasskode: TRD, ukedag: tirsdag, avgang
skal resultatet bli:

FLYRUTER MED AVGANG VED TRD PÅ TIRSDAG:
FlyruteNr: WF1311, Avgangstid: 15:15, Skal besøke: BOO
FlyruteNr: DY753, Avgangstid: 10:20, Skal besøke: OSL
FlyruteNr: SK888, Avgangstid: 10:00, Skal besøke: BGO, SVG

### Antagelser for oppgaven:
Tolker oppgaven som at dersom man skriver «avgang», skal man få opp rutenummer, avgangstid og hvor flyet skal, og dersom man skriver «ankomst», skal man få opp rutenummer, ankomsttid og hvor flyet har vært.

Og at man kun skal løse oppgaven basert på dataene som er oppgitt i prosjektet. Altså med maksimum 1 mellomlanding.

## Brukstilfelle 7
Kjør kommando:
sqlite3 fly.db < oppgave7.sql i terminalen. Resultatene skal nå vises i databasefilen.

Skriv sqlite3 fly.db i terminalen
Kjør spørringene: SELECT * FROM Billettkjop; og SELECT * FROM Sete WHERE lopeNr = 1;

Resultatene skal bli:
sqlite> SELECT * FROM Billettkjop;
1|1|899|1|A
2|1|899|1|B
3|1|899|1|C
4|1|899|1|D
5|1|899|2|A
6|1|899|2|B
7|1|899|2|C
8|1|899|2|D
9|1|899|3|C
10|1|899|3|D

sqlite> SELECT * FROM Sete WHERE lopeNr = 1;
1|1|A|Opptatt
1|1|B|Opptatt
1|1|C|Opptatt
1|1|D|Opptatt
1|2|A|Opptatt
1|2|B|Opptatt
1|2|C|Opptatt
1|2|D|Opptatt
1|3|A|Ledig
1|3|B|Ledig
1|3|C|Opptatt
1|3|D|Opptatt
1|4|A|Ledig
1|4|B|Ledig
1|4|C|Ledig
1|4|D|Ledig
1|5|A|Opptatt
1|5|B|Opptatt
1|5|C|Opptatt
1|5|D|Opptatt
1|6|A|Ledig
1|6|B|Ledig
1|6|C|Ledig
1|6|D|Ledig
1|7|A|Ledig
1|7|B|Ledig
1|7|C|Ledig
1|7|D|Ledig
1|8|A|Ledig
1|8|B|Ledig
1|8|C|Ledig
1|8|D|Ledig
1|9|A|Ledig
1|9|B|Ledig
1|9|C|Ledig
1|9|D|Ledig
1|10|A|Ledig
1|10|B|Ledig
1|10|C|Ledig
1|10|D|Ledig

## Brukstilfelle 8
Kjør scriptet Finne_ledige_seter. Bruk for eksempel WF1302 som flyrutenummer og 2025-04-01 som dato. Eller flyrutenummer SK888 og dato 2025-04-01 for å se ledige seter på en flyvning med flere delflyvninger.

Resultatet på å bruke flyrutenummer DY753 og dato 2025-04-01 blir:
Ledige seter på den flyvningen er:
På flyvning nr.1:
1A
1B
1C
1D
1E
1F
2A
2B
2C
2D
2E
2F
3A
3B
3C
3D
3E
3F
4A
4B
4C
4D
4E
4F
5A
5B
5C
5D
5E
5F
6A
6B
6C
6D
6E
6F
7A
7B
7C
7D
7E
7F
8A
8B
8C
8D
8E
8F
9A
9B
9C
9D
9E
9F
10A
10B
10C
10D
10E
10F
11A
11B
11C
11D
11E
11F
12A
12B
12C
12D
12E
12F
14A
14B
14C
14D
14E
14F
15A
15B
15C
15D
15E
15F
16A
16B
16C
16D
16E
16F
17A
17B
17C
17D
17E
17F
18A
18B
18C
18D
18E
18F
19A
19B
19C
19D
19E
19F
20A
20B
20C
20D
20E
20F
21A
21B
21C
21D
21E
21F
22A
22B
22C
22D
22E
22F
23A
23B
23C
23D
23E
23F
24A
24B
24C
24D
24E
24F
25A
25B
25C
25D
25E
25F
26A
26B
26C
26D
26E
26F
27A
27B
27C
27D
27E
27F
28A
28B
28C
28D
28E
28F
29A
29B
29C
29D
29E
29F
30A
30B
30C
30D
30E
30F
31A
31B
31C
31D
31E
31F