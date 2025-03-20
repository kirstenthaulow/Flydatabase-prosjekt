import sqlite3

conn = sqlite3.connect("fly.db")
cursor = conn.cursor()

with open("databaseprosjekt.sql", "r", encoding="utf-8") as f:
    script = f.read()

cursor.executescript(script)

conn.commit()
conn.close()

print("Databaseopprettelse fullført!")