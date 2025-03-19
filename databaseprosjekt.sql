DROP TABLE Flyplass;
DROP TABLE Flyselskap;
DROP TABLE Flyprodusent;
DROP TABLE FlyProdusent_nasjonalitet;
DROP TABLE Flytype;
DROP TABLE Fly;
DROP TABLE Flyrute;
DROP TABLE Mellomlanding;
DROP TABLE Flyvning;
DROP TABLE Bagasje;
DROP TABLE Billettkjop;
DROP TABLE Kunde;
DROP TABLE Delreise;
DROP TABLE Billettpriser;
DROP TABLE Setekonfigurasjon;
DROP TABLE Nodutgang;
DROP TABLE Sete;


CREATE TABLE IF NOT EXISTS Flyplass (
	flyPlassId	char(3),
	navn 		varchar(30) not null,
	constraint Flyplass_pk primary key (flyplassId, navn) );


CREATE TABLE IF NOT EXISTS Flyselskap (
	flyselskapId	char(2),
	navn 		varchar(40) not null,
	constraint Flyselskap_pk primary key (flyselskapId) );


CREATE TABLE IF NOT EXISTS Flyprodusent (
	navn 		varchar(40) not null,	
	stiftelsesAar	integer,	
	constraint Flyprodusent_pk primary key (navn) );

CREATE TABLE IF NOT EXISTS FlyProdusent_nasjonalitet (
	navn		varchar(40) not null,
	nasjonalitet	varchar(30) not null,
	constraint FlyProdusent_nasjonalitet_pk primary key (navn, nasjonalitet),
	constraint FlyProdusent_nasjonalitet_fk1 foreign key (navn) references FlyProdusent(navn)
		on update cascade
		on delete restrict );

CREATE TABLE IF NOT EXISTS Flytype (
	navn		varchar(40) not null,
	forsteProdAar	integer not null,
	sisteProdAar	integer,
	seteKonfigurasjon integer not null,
	produsent 	varchar(40) not null,
	constraint Flytype_pk primary key (navn),
	constraint Flytype_fk1 foreign key (seteKonfigurasjon) references Setekonfigurasjon(setekonfigurasjonId)
		on update cascade
		on delete restrict,
	constraint Flytype_fk2 foreign key (produsent) references Flyprodusent(navn)
		on update cascade
		on delete restrict );
 
CREATE TABLE IF NOT EXISTS Fly (
	registreringsNr	char(6),
	serieNr		integer not null,
	navn		varchar(40),
	forsteDriftsAar integer not null,
	flyselskap	char(2),
	flytype		varchar(40) not null,
	constraint Fly_pk primary key (registreringsNr),
	constraint Fly_fk1 foreign key (flytype) references Flytype(navn)
		on update cascade
		on delete restrict,
	constraint Fly_fk2 foreign key (flyselskap) references Flyselskap(flyselskapId)
		on update cascade
		on delete restrict );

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
		on delete restrict );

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
		on delete restrict );

CREATE TABLE IF NOT EXISTS Flyvning (
	lopeNr		integer not null,
	flyrute 	varchar(10) not null,
	flyvningStatus		varchar(20),
	dato		varchar(10),
	avgangsTid	varchar(40),
	ankomstTid	varchar(40),
	fly		char(6) not null,
	constraint Flyvning_pk primary key (lopeNr, flyrute),
	constraint Flyvning_fk1 foreign key (fly) references Fly(registreringsNr)
		on update cascade
		on delete restrict,
	constraint Flyvning_fk2 foreign key (flyrute) references Flyrute(flyruteNr)
		on update cascade
		on delete restrict );

CREATE TABLE IF NOT EXISTS Bagasje (
	registreringsNr		integer not null,
	vekt			integer not null,
	innleveringstidspunkt	integer,
	delreise		integer not null,
	constraint Bagasje_pk primary key (registreringsNr),
	constraint Bagasje_fk1 foreign key (delreise) references Delreise(delreiseId)
		on update cascade
		on delete restrict );		

CREATE TABLE IF NOT EXISTS Billettkjop (
	referanseNr	integer not null,
	kundeNr		integer not null,
	totalpris	integer,
	constraint Billettkjop_pk primary key (referanseNr),
	constraint Billettkjop_fk1 foreign key (kundeNr) references Kunde(kundeNr)
		on update cascade
		on delete restrict );

CREATE TABLE IF NOT EXISTS Kunde (
	kundeNr		integer not null,
	navn		varchar(50),
	telefonNr	varchar(15),
	epost		varchar(40),
	nasjonalitet	varchar(30),
	fordelsprogram	varchar(20),
	constraint Kunde_pk primary key (kundeNr) );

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
	constraint Delreise_fk2 foreign key (lopeNr) references Flyvning(lopeNr)
		on update cascade
		on delete restrict );

CREATE TABLE IF NOT EXISTS Billettpriser (
	flyrute		varchar(10) not null,
	startflyplass char(3) not null,
	sluttflyplass char(3),
	kategori	varchar(20) not null,
	pris		integer not null,
	constraint Billettpriser_pk primary key (flyrute, startflyplass, sluttflyplass, kategori),
	constraint Billettpriser_fk1 foreign key (flyrute) references Flyrute(flyruteNr)
		on update cascade
		on delete restrict );

CREATE TABLE IF NOT EXISTS Setekonfigurasjon (
	setekonfigurasjonsId	integer not null,
	antallRader		integer not null,
	tilBokstav		char(1),
	constraint Setekonfigurasjon_pk primary key (setekonfigurasjonsId) );

CREATE TABLE IF NOT EXISTS Nodutgang (
	setekonfigurasjonsId	integer not null,
	nodutgangrad		integer not null,
	constraint Nodutgang_pk primary key (setekonfigurasjonsId, nodutgangrad),
	constraint Nodutgang_fk1 foreign key (setekonfigurasjonsId) references Setekonfigurasjon(setekonfigurasjonsId)
		on update cascade
		on delete restrict );

CREATE TABLE IF NOT EXISTS Sete (
	lopeNr		integer not null,
	radNr		integer not null,
	bokstav 	char(1),
	seteStatus	varchar(15) not null,
	constraint Sete_pk primary key (lopeNr, radNr, bokstav) );


INSERT INTO Flyplass(flyplassId, navn)
               VALUES 
               ('BOO', 'Bodø Lufthavn'),
               ('BGO', 'Bergen Lufthavn, Flesland'),
               ('OSL', 'Oslo Lufthavn Gardermoen'),
               ('SVG', 'Stavanger Lufthavn, Sola'),
               ('TRD', 'Trondheim Lufthavn, Værnes');

INSERT INTO Flyselskap(flyselskapId, navn)
			   VALUES 
			   ('SK', 'SAS'),
			   ('DY', 'Norwegian'),
			   ('WF', 'Widerøe');

INSERT INTO Fly(registreringsNr, serieNr, navn, forsteDriftsAar, flyselskap, flytype)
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
               ('LN-WIL', 298, 'Narvik', 1995, 'WF', 'Dash-8 100');

INSERT INTO Flyrute(flyruteNr, ukedagskode, oppstartsdato, sluttdato, startflyplass, sluttflyplass, avgangstid, ankomsttid, flytype, flyselskap)
			   VALUES
				('WF1311', 12345, NULL, NULL, "TRD", "BOO", "15:15", "16:20", "Dash-8 100", "WF"),
			   	('WF1302', 12345, NULL, NULL, "BOO", "TRD", "07:35", "08:40", "Dash-8 100", "WF"),
			   	('DY753', 1234567, NULL, NULL, "TRD", "OSL", "10:20", "11:15", "Boeing 737 800", "DY"),
			   ('SK332', 1234567, NULL, NULL, "OSL", "TRD", "08:00", "09:05", "Airbus a320neo", "SK"),
			   ('SK888', 12345, NULL, NULL, "TRD", "SVG", "10:00", "12:10", "Airbus a320neo", "SK");

INSERT INTO Mellomlanding(flyrute, flyplass, ankomstTid, avgangsTid)
			   VALUES ('SK888', 'BGO', '11.10', '11:40');

INSERT INTO Flytype (navn, forsteProdAar, sisteProdAar, seteKonfigurasjon, produsent) 
               VALUES ('Boeing 737 800', 1997, 2020, 1, 'Boeing'), 
			   ('Airbus a320neo', 2016, NULL, 2, 'Airbus Group'),
			   ('Dash-8 100', 1984, 2005, 3, 'De Havilland Canada');

INSERT INTO Setekonfigurasjon (setekonfigurasjonsId, antallRader, tilBokstav)
               VALUES (1,31,'F'),
			   (2,30,'F'),
			   (3,10,'D');

INSERT INTO Nodutgang (setekonfigurasjonsId, nodutgangrad)
               VALUES (1,13), (2,11), (2,12), (3,5);

INSERT INTO Billettpriser(flyrute, startflyplass, sluttflyplass, kategori, pris)
			VALUES ('WF1311', 'TRD', 'BOO', 'premium', 2018),
			('WF1311', 'TRD', 'BOO', 'økonomi', 899),
			('WF1311', 'TRD', 'BOO', 'budsjett', 599),

			('WF1302', 'BOO', 'TRD', 'premium', 2018),
			('WF1302', 'BOO', 'TRD', 'økonomi', 899),
			('WF1302', 'BOO', 'TRD', 'budsjett', 599),

			('DY753', 'TRD', 'OSL', 'premium', 1500),
			('DY753', 'TRD', 'OSL', 'økonomi', 1000),
			('DY753', 'TRD', 'OSL', 'budsjett', 500),

			('SK332', 'OSL', 'TRD', 'premium', 1500),
			('SK332', 'OSL', 'TRD', 'økonomi', 1000),
			('SK332', 'OSL', 'TRD', 'budsjett', 500),

			('SK888', 'TRD', 'BGO', 'premium', 2000),
			('SK888', 'TRD', 'BGO', 'økonomi', 1500),
			('SK888', 'TRD', 'BGO', 'budsjett', 800),

			('SK888', 'BGO', 'SVG', 'premium', 1000),
			('SK888', 'BGO', 'SVG', 'økonomi', 700),
			('SK888', 'BGO', 'SVG', 'budsjett', 350),

			('SK888', 'TRD', 'SVG', 'premium', 2200),
			('SK888', 'TRD', 'SVG', 'økonomi', 1700),
			('SK888', 'TRD', 'SVG', 'budsjett', 1000);

INSERT INTO Flyvning(lopeNr, flyrute, flyvningStatus, dato, avgangsTid, ankomstTid, fly)
				VALUES (1, 'WF1302', 'Planned', '01.04.2025', '07:35', '08:40', 'LN-WIH'),
				(2, 'DY753', 'Planned', '01.04.2025', '10:20', '11:15', 'LN-ENU'),
				(3, 'SK888', 'Planned', '01.04.2025', '10:00', '11:10', 'SE-RUB'),
				(4, 'SK888', 'Planned', '01.04.2025', '11:40', '12:10', 'SE-RUB'),
				(5, 'SK888', 'Planned', '01.04.2025', '10:00', '12:10', 'SE-RUB');

INSERT INTO Sete(lopeNr, radNr, bokstav, seteStatus) VALUES
			(1, 1, 'A', 'Ledig'),
			(1, 1, 'B', 'Ledig'),
			(1, 1, 'C', 'Ledig'),
			(1, 1, 'D', 'Ledig'),
			(1, 2, 'A', 'Ledig'),
			(1, 2, 'B', 'Ledig'),
			(1, 2, 'C', 'Ledig'),
			(1, 2, 'D', 'Ledig'),
			(1, 3, 'A', 'Ledig'),
			(1, 3, 'B', 'Ledig'),
			(1, 3, 'C', 'Ledig'),
			(1, 3, 'D', 'Ledig'),
			(1, 4, 'A', 'Ledig'),
			(1, 4, 'B', 'Ledig'),
			(1, 4, 'C', 'Ledig'),
			(1, 4, 'D', 'Ledig'),
			(1, 5, 'A', 'Opptatt'),
			(1, 5, 'B', 'Opptatt'),
			(1, 5, 'C', 'Opptatt'),
			(1, 5, 'D', 'Opptatt'),
			(1, 6, 'A', 'Ledig'),
			(1, 6, 'B', 'Ledig'),
			(1, 6, 'C', 'Ledig'),
			(1, 6, 'D', 'Ledig'),
			(1, 7, 'A', 'Ledig'),
			(1, 7, 'B', 'Ledig'),
			(1, 7, 'C', 'Ledig'),
			(1, 7, 'D', 'Ledig'),
			(1, 8, 'A', 'Ledig'),
			(1, 8, 'B', 'Ledig'),
			(1, 8, 'C', 'Ledig'),
			(1, 8, 'D', 'Ledig'),
			(1, 9, 'A', 'Ledig'),
			(1, 9, 'B', 'Ledig'),
			(1, 9, 'C', 'Ledig'),
			(1, 9, 'D', 'Ledig'),
			(1, 10, 'A', 'Ledig'),
			(1, 10, 'B', 'Ledig'),
			(1, 10, 'C', 'Ledig'),
			(1, 10, 'D', 'Ledig')


