import sqlite3
conn = sqlite3.connect('fly.db')
print("Connection successful")

cursor = conn.cursor()

def hent_flyrute(valgtFlyplass, valgtUkedag, avgangellerankomst):

    ukedagkode = UKEDAG_TIL_KODE[valgtUkedag]

    if avgangellerankomst == "avgang":
        cursor.execute("""SELECT f.flyruteNr,
                       f.avgangstid,
                       f.startflyplass,
                       f.sluttflyplass,
                       m.flyplass,
                       m.avgangstid
                       FROM flyrute as f
                       LEFT JOIN mellomlanding as m
                       ON f.flyruteNr = m.flyrute
                       WHERE (startflyplass = ? or m.flyplass = ?) and CAST(ukedagskode AS TEXT) LIKE ?""",
                       (valgtFlyplass, valgtFlyplass, f"%{ukedagkode}%"))
        
    elif avgangellerankomst == "ankomst":
        cursor.execute("""SELECT f.flyruteNr,
                       f.ankomsttid,
                       f.startflyplass,
                       f.sluttflyplass,
                       m.flyplass,
                       m.ankomsttid
                       FROM flyrute as f
                       LEFT JOIN mellomlanding as m
                       ON f.flyruteNr = m.flyrute
                       WHERE (sluttflyplass = ? or m.flyplass = ?) and CAST(ukedagskode AS TEXT) LIKE ?""",
                       (valgtFlyplass, valgtFlyplass, f"%{ukedagkode}%"))
    else:
        print("Feil input")
        return
    
    print((f"Flyruter med {avgangellerankomst} ved {valgtFlyplass} på {valgtUkedag}:").upper())
    rows = cursor.fetchall()
    for row in rows:
        flyruteNr = row[0]
        tid = row[1]
        startflyplass = row[2]
        sluttflyplass = row[3]
        mellomlanding = row[4]
        mellomlanding_tid = row[5]
        
        if avgangellerankomst == "avgang":
            if mellomlanding is None:
                print(f"FlyruteNr: {flyruteNr}, Avgangstid: {tid}, Skal besøke: {sluttflyplass}")
            elif valgtFlyplass == mellomlanding:
                print(f"FlyruteNr: {flyruteNr}, Avgangstid: {mellomlanding_tid}, Skal besøke: {sluttflyplass}")
            elif valgtFlyplass == startflyplass:
                print(f"FlyruteNr: {flyruteNr}, Avgangstid: {tid}, Skal besøke: {mellomlanding}, {sluttflyplass}")

        elif avgangellerankomst == "ankomst":
            if mellomlanding is None:
                print(f"FlyruteNr: {flyruteNr}, Ankomsttid: {tid}, Har besøkt: {startflyplass}")
            elif valgtFlyplass == mellomlanding:
                print(f"FlyruteNr: {flyruteNr}, Ankomsttid: {mellomlanding_tid}, Har besøkt: {startflyplass}")
            elif valgtFlyplass == sluttflyplass:
                print(f"FlyruteNr: {flyruteNr}, Ankomsttid: {tid}, Har besøkt: {startflyplass}, {mellomlanding}")
                

UKEDAG_TIL_KODE = {
    "mandag": 1,
    "tirsdag": 2,
    "onsdag": 3,
    "torsdag": 4,
    "fredag": 5,
    "lørdag": 6,
    "søndag": 7
}


valgtFlyplass = input("Skriv inn flyplasskode: ").upper()
valgtUkedag = input("Skriv inn ukedag: ").lower()
avgangellerankomst = input("Skriv inn avgang eller ankomst: ").lower()

hent_flyrute(valgtFlyplass, valgtUkedag, avgangellerankomst)


conn.close()