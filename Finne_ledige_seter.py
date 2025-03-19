import sqlite3

conn = sqlite3.connect("fly.db")
cursor = conn.cursor()

print("Heihei! Du vil se ledige seter på en flyvning. Dette er flyvningene som finnes:")

cursor.execute("SELECT flyruteNr, ukedagskode, startflyplass, sluttflyplass, avgangstid, ankomsttid from Flyrute")
Flyruter = cursor.fetchall()

print("FlyruteNr | Dager | Fra | Til | Avgang | Ankomst ")
for i in Flyruter:
    print(i)

flyruteNr = input("Skriv inn flyrute nummer på flyvningen du vil se de ledige setene til:")

cursor.execute(f"SELECT lopeNr FROM Flyvning WHERE flyrute = '{flyruteNr}'")
lopeNr = cursor.fetchall()

cursor.execute(f"SELECT radNr, bokstav, seteStatus FROM Sete WHERE LopeNr = {lopeNr} ")
seter = cursor.fetchall()

print(seter)

conn.close()