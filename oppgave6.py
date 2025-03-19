import sqlite3
conn = sqlite3.connect('fly.db')
print("Connection successful")

cursor = conn.cursor()

