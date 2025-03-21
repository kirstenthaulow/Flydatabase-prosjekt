import sqlite3


conn = sqlite3.connect("fly.db")
cursor = conn.cursor()

print("Heihei! Du vil se ledige seter på en flyvning. Dette er flyvningene som finnes:")

cursor.execute("SELECT flyruteNr, ukedagskode, startflyplass, sluttflyplass, avgangstid, ankomsttid from Flyrute")
Flyruter = cursor.fetchall()

print("FlyruteNr | Dager | Fra | Til | Avgang | Ankomst ")
for i in Flyruter:
    print(i)

flyruteNr = input("Skriv inn flyrutenummer på flyvningen du vil se de ledige setene til:")
dato = input("Skriv inn dato på reisen (yyyy-mm-dd): ")


cursor.execute(f"SELECT lopeNr FROM Flyvning WHERE flyrute = '{flyruteNr}' AND dato = '{dato}'")
lopeNr = cursor.fetchall()

if lopeNr == []:
    print("Denne flyvningen finnes ikke")
    quit()

print("Ledige seter på den flyvningen er:")

index = 0

for flight in lopeNr:

    nr = lopeNr[index][0]
    cursor.execute(f"SELECT radNr, bokstav, seteStatus FROM Sete WHERE lopeNr = {nr} AND seteStatus = 'Ledig' ")
    seter = cursor.fetchall()

    print(f"På flyvning nr.{index+1}:")

    for i in seter:
        sete = str(i[0])+i[1]
        print(sete)
    
    index += 1

conn.close()