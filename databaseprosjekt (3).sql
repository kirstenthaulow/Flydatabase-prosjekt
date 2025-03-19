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
	navn		varchar(40) not null,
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
	oppstartsdato	text not null,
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
	flyrute		integer not null,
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
	flyrute 	integer not null,
	flyvningStatus		varchar(20),
	avgangsTid	varchar(40),
	ankomstTid	varchar(40),
	fly		integer not null,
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
	constraint Bagasje_fk1 foreign key (delreise) references Delreise(referanseNr)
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
	constraint Delreise_fk1 foreign key (lopeNr) references Flyvning(lopeNr)
		on update cascade
		on delete restrict );

CREATE TABLE IF NOT EXISTS Billettpriser (
	lopeNr		integer not null,
	kategori	varchar(20) not null,
	pris		integer not null,
	constraint Billettpriser_pk primary key (lopeNr, kategori)
	constraint Billettpriser_fk1 foreign key (lopeNr) references Flyvning(lopeNr)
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
