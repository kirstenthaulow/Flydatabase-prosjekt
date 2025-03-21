import sqlite3
conn = sqlite3.connect('fly.db')
print("Connection successful")

cursor = conn.cursor()

#Dropping tables
cursor.execute("DROP TABLE IF EXISTS Flyplass")
cursor.execute("DROP TABLE IF EXISTS Flyprodusent")
cursor.execute("DROP TABLE IF EXISTS Fly")
cursor.execute("DROP TABLE IF EXISTS Flytype")
cursor.execute("DROP TABLE IF EXISTS Flyselskap")
cursor.execute("DROP TABLE IF EXISTS Flyrute")
cursor.execute("DROP TABLE IF EXISTS Flyvning")
cursor.execute("DROP TABLE IF EXISTS FlyProdusent_nasjonalitet")
cursor.execute("DROP TABLE IF EXISTS Mellomlanding")
cursor.execute("DROP TABLE IF EXISTS Bagasje")
cursor.execute("DROP TABLE IF EXISTS Billettkjop")
cursor.execute("DROP TABLE IF EXISTS Kunde")
cursor.execute("DROP TABLE IF EXISTS Delreise")
cursor.execute("DROP TABLE IF EXISTS Billettpriser")
cursor.execute("DROP TABLE IF EXISTS Setekonfigurasjon")
cursor.execute("DROP TABLE IF EXISTS Nodutgang")
cursor.execute("DROP TABLE IF EXISTS Sete")

#Create tables
cursor.execute("""
CREATE TABLE IF NOT EXISTS Flyplass (
               flyplassId CHAR(3),
               navn VARCHAR(50) NOT NULL,
               PRIMARY KEY(flyplassId, navn)
)""")

cursor.execute("""
CREATE TABLE IF NOT EXISTS Flyselskap (
               flyselskapId CHAR(3) PRIMARY KEY,
               navn VARCHAR(40) NOT NULL
)""")

cursor.execute("""
               CREATE TABLE IF NOT EXISTS Flyprodusent (
               navn VARCHAR(40) PRIMARY KEY,
               stiftelsesAar INTEGER
)""")

cursor.execute("""
CREATE TABLE IF NOT EXISTS Flyprodusent_nasjonalitet (
               navn VARCHAR(40),
               nasjonalitet VARCHAR(30) NOT NULL,
               PRIMARY KEY(navn, nasjonalitet),
               FOREIGN KEY(navn) REFERENCES Flyprodusent(navn)
               ON UPDATE CASCADE
               ON DELETE RESTRICT
)""")

cursor.execute("""
CREATE TABLE IF NOT EXISTS Flytype (
	navn		varchar(40) not null,
	forsteProdAar	integer not null,
	sisteProdAar	integer,
	seteKonfigurasjon integer not null,
	produsent 	varchar(40) not null,
	constraint Flytype_pk primary key (navn),
	constraint Flytype_fk1 foreign key (seteKonfigurasjon) references Setekonfigurasjon(setekonfigurasjonId)
		ON UPDATE CASCADE
        ON DELETE RESTRICT,
	constraint Flytype_fk2 foreign key (produsent) references Flyprodusent(navn)
		ON UPDATE CASCADE
        ON DELETE RESTRICT
)""")

#Fjernet not null fra navn
cursor.execute("""
CREATE TABLE IF NOT EXISTS Fly (
	registreringsNr	char(6),
	serieNr		integer not null,
	navn		varchar(40), 
	forsteDriftsAar integer not null,
	flyselskap	char(2),
	flytype		varchar(40) not null,
	constraint Fly_pk primary key (registreringsNr),
	constraint Fly_fk1 foreign key (flytype) references Flytype(navn)
		ON UPDATE CASCADE
        ON DELETE RESTRICT,
	constraint Fly_fk2 foreign key (flyselskap) references Flyselskap(flyselskapId)
		ON UPDATE CASCADE
        ON DELETE RESTRICT
)""")

#Change oppstartdato to nullable
cursor.execute("""
CREATE TABLE IF NOT EXISTS Flyrute (
	flyruteNr	varchar(10) not null,
	ukedagskode	integer not null,
	oppstartsdato	text,
	sluttdato	text,
	startflyplass	char(3),
	sluttflyplass	char(3),
	avgangstid	text,
	ankomsttid	text,
	flytype		varchar(40) not null,
	flyselskap	char(2),
	constraint Flyrute_pk primary key (flyruteNr),
	constraint Flyrute_fk1 foreign key (flytype) references Flytype(navn)
		on update cascade
		on delete restrict,
	constraint Flyrute_fk2 foreign key (flyselskap) references Flyselskap(flyselskapId)
		on update cascade
		on delete restrict,
	constraint Flyrute_fk3 foreign key (startflyplass) references Flyplass(flyplassId)
		on update cascade
		on delete restrict,
	constraint Flyrute_fk4 foreign key (sluttflyplass) references Flyplass(flyplassId)
		on update cascade
		on delete restrict
)""")

cursor.execute("""
CREATE TABLE IF NOT EXISTS Mellomlanding (
	flyrute		varchar(10) not null,
	flyplass	char(3),
	ankomstTid	varchar(30),
	avgangsTid	varchar(30),
	constraint Mellomlanding_pk primary key (flyrute, flyplass),
	constraint Mellomlanding_fk1 foreign key (flyrute) references Flyrute(flyruteNr)
		on update cascade
		on delete restrict,
	constraint Mellomlanding_fk2 foreign key (flyplass) references Flyplass(flyplassId)
		on update cascade
		on delete restrict
)""")

cursor.execute("""
CREATE TABLE IF NOT EXISTS Flyvning (
	lopeNr		integer not null,
	flyrute 	integer not null,
	flyvningStatus		varchar(20),
    dato		varchar(10),
	avgangsTid	varchar(40),
	ankomstTid	varchar(40),
	fly		integer not null,
	constraint Flyvning_pk primary key (lopeNr, flyrute),
	constraint Flyvning_fk1 foreign key (fly) references Fly(registreringsNr)
		on update cascade
		on delete restrict,
	constraint Flyvning_fk2 foreign key (flyrute) references Flyrute(flyruteNr)
		on update cascade
		on delete restrict
)""")

cursor.execute("""
CREATE TABLE IF NOT EXISTS Bagasje (
	registreringsNr		integer not null,
	vekt			integer not null,
	innleveringstidspunkt	integer,
	delreise		integer not null,
	constraint Bagasje_pk primary key (registreringsNr),
	constraint Bagasje_fk1 foreign key (delreise) references Delreise(referanseNr)
		on update cascade
		on delete restrict
)""")

cursor.execute("""
CREATE TABLE IF NOT EXISTS Billettkjop (
	referanseNr	integer not null,
	kundeNr		integer not null,
	totalpris	integer,
    seteRad 	integer,
	seteBokstav	char(1),
	constraint Billettkjop_pk primary key (referanseNr),
	constraint Billettkjop_fk1 foreign key (kundeNr) references Kunde(kundeNr)
		on update cascade
		on delete restrict,
	constraint Billettkjop_fk2 foreign key (seteRad) references Sete(radNr)
		on update cascade
		on delete restrict,
	constraint Billettkjop_fk3 foreign key (seteBokstav) references Sete(bokstav)
		on update cascade
		on delete restrict
)""")


cursor.execute("""
CREATE TABLE IF NOT EXISTS Kunde (
	kundeNr		integer not null,
	navn		varchar(50),
	telefonNr	varchar(15),
	epost		varchar(40),
	nasjonalitet	varchar(30),
	fordelsprogram	varchar(20),
	constraint Kunde_pk primary key (kundeNr)
)""")


cursor.execute("""
CREATE TABLE IF NOT EXISTS Delreise (
	delreiseId	integer not null,
	referanseNr	integer not null,
	lopeNr		integer not null,
	kategori	varchar(20) not null,
	innsjekkingsTid	varchar(30),
	constraint Delreise_pk primary key (delreiseId),
	constraint Delreise_fk1 foreign key (referanseNr) references Billettkjop(referanseNr)
		on update cascade
		on delete restrict,
	constraint Delreise_fk1 foreign key (lopeNr) references Flyvning(lopeNr)
		on update cascade
		on delete restrict
)""")

cursor.execute("""
CREATE TABLE IF NOT EXISTS Billettpriser (
	flyrute		varchar(10) not null,
	startflyplass char(3) not null,
	sluttflyplass char(3),
	kategori	varchar(20) not null,
	pris		integer not null,
	constraint Billettpriser_pk primary key (flyrute, startflyplass, sluttflyplass, kategori),
	constraint Billettpriser_fk1 foreign key (flyrute) references Flyrute(flyruteNr)
		on update cascade
		on delete restrict
)""")

cursor.execute("""
CREATE TABLE IF NOT EXISTS Setekonfigurasjon (
	setekonfigurasjonsId	integer not null,
	antallRader		integer not null,
	tilBokstav		char(1),
	constraint Setekonfigurasjon_pk primary key (setekonfigurasjonsId)
)""")

cursor.execute("""
CREATE TABLE IF NOT EXISTS Nodutgang (
	setekonfigurasjonsId	integer not null,
	nodutgangrad		integer not null,
	constraint Nodutgang_pk primary key (setekonfigurasjonsId, nodutgangrad),
	constraint Nodutgang_fk1 foreign key (setekonfigurasjonsId) references Setekonfigurasjon(setekonfigurasjonsId)
		on update cascade
		on delete restrict
)""")

cursor.execute("""
CREATE TABLE IF NOT EXISTS Sete (
	lopeNr		integer not null,
	radNr		integer not null,
	bokstav 	char(1),
	seteStatus	varchar(15) not null,
	constraint Sete_pk primary key (lopeNr, radNr, bokstav)
)""")

cursor.execute("""INSERT INTO Flyplass(flyplassId, navn)
               VALUES 
               ('BOO', 'Bodø Lufthavn'),
               ('BGO', 'Bergen Lufthavn, Flesland'),
               ('OSL', 'Oslo Lufthavn Gardermoen'),
               ('SVG', 'Stavanger Lufthavn, Sola'),
               ('TRD', 'Trondheim Lufthavn, Værnes')""")

cursor.execute("""INSERT INTO Flyselskap(flyselskapId, navn)
			   VALUES 
			   ('SK', 'SAS'),
			   ('DY', 'Norwegian'),
			   ('WF', 'Widerøe')""")

cursor.execute("""INSERT INTO Fly(registreringsNr, serieNr, navn, forsteDriftsAar, flyselskap, flytype)
			   VALUES 
			   ('LN-ENU', 42069, NULL, 2015, 'DY', 'Boeing 737 800'),
			   ('LN-ENR', 42093, 'Jan Bålsrud', 2018, 'DY', 'Boeing 737 800'),
			   ('LN-NIQ', 39403, 'Max Manus', 2011, 'DY', 'Boeing 737 800'),
			   ('LN-ENS', 42281, NULL, 2017, 'DY', 'Boeing 737 800'),
               
			   ('SE-RUB', 9518, 'Birger Viking', 2020, 'SK', 'Airbus a320neo'),
               ('SE-DIR', 11421, 'Nora Viking', 2023, 'SK', 'Airbus a320neo'),
               ('SE-RUP', 12066, 'Ragnhild Viking', 2024, 'SK', 'Airbus a320neo'),
               ('SE-RZE', 12166, 'Ebbe Viking', 2024, 'SK', 'Airbus a320neo'),
               
               ('LN-WIH', 383, 'Oslo', 1994, 'WF', 'Dash-8 100'),
               ('LN-WIA', 359, 'Nordland', 1993, 'WF', 'Dash-8 100'),
               ('LN-WIL', 298, 'Narvik', 1995, 'WF', 'Dash-8 100')""")

cursor.execute("""INSERT INTO Flyrute(flyruteNr, ukedagskode, oppstartsdato, sluttdato, startflyplass, sluttflyplass, avgangstid, ankomsttid, flytype, flyselskap)
			   VALUES
				('WF1311', 12345, NULL, NULL, "TRD", "BOO", "15:15", "16:20", "Dash-8 100", "WF"),
			   	('WF1302', 12345, NULL, NULL, "BOO", "TRD", "07:35", "08:40", "Dash-8 100", "WF"),
			   	('DY753', 1234567, NULL, NULL, "TRD", "OSL", "10:20", "11:15", "Boeing 737 800", "DY"),
			   ('SK332', 1234567, NULL, NULL, "OSL", "TRD", "08:00", "09:05", "Airbus a320neo", "SK"),
			   ('SK888', 12345, NULL, NULL, "TRD", "SVG", "10:00", "12:10", "Airbus a320neo", "SK")""")

cursor.execute("""INSERT INTO Mellomlanding(flyrute, flyplass, ankomstTid, avgangsTid)
			   VALUES ('SK888', 'BGO', '11.10', '11:40')""")

cursor.execute("""INSERT INTO Flytype (navn, forsteProdAar, sisteProdAar, seteKonfigurasjon, produsent) 
               VALUES ('Boeing 737 800', 1997, 2020, 1, 'Boeing') , ('Airbus a320neo', 2016, NULL, 2, 'Airbus Group'), ('Dash-8 100', 1984, 2005, 3, 'De Havilland Canada')""")
               
cursor.execute("""INSERT INTO Setekonfigurasjon (setekonfigurasjonsId, antallRader, tilBokstav)
               VALUES (111,31,'F'), (222,30,'F'), (333,10,'D')""")

cursor.execute("""INSERT INTO Nodutgang (setekonfigurasjonsId, nodutgangrad)
               VALUES (111,13), (222,11), (222,12), (333,5)""")

conn.commit()
conn.close()
