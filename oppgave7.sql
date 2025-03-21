
INSERT INTO Kunde(kundeNr, navn, telefonNr, epost, nasjonalitet, fordelsprogram)
            VALUES
            (1, 'Kari Nordmann', '1234567', 'kari@nordmann.no', 'norsk', NULL);

INSERT INTO Billettkjop(referanseNr, kundeNr, totalpris, seteRad, seteBokstav)
            VALUES
            (1, 1, 899, 1, 'A'),
            (2, 1, 899, 1, 'B'),
            (3, 1, 899, 1, 'C'),
            (4, 1, 899, 1, 'D'),
            (5, 1, 899, 2, 'A'),
            (6, 1, 899, 2, 'B'),
            (7, 1, 899, 2, 'C'),
            (8, 1, 899, 2, 'D'),
            (9, 1, 899, 3, 'C'),
            (10, 1, 899, 3, 'D');


INSERT INTO Delreise(delreiseId, referanseNr, lopeNr, kategori, innsjekkingsTid)
            VALUES
            (1, 1, 1, 'økonomi', '06:00'),
            (2, 2, 1, 'økonomi', '06:00'),
            (3, 3, 1, 'økonomi', '06:00'),
            (4, 4, 1, 'økonomi', '06:00'),
            (5, 5, 1, 'økonomi', '06:00'),
            (6, 6, 1, 'økonomi', '06:00'),
            (7, 7, 1, 'økonomi', '06:00'),
            (8, 8, 1, 'økonomi', '06:00'),
            (9, 9, 1, 'økonomi', '06:00'),
            (10, 10, 1, 'økonomi', '06:00');

UPDATE Sete
SET seteStatus = 'Opptatt'
WHERE lopeNr = 1 AND radNr = 1 AND bokstav = 'A';

UPDATE Sete
SET seteStatus = 'Opptatt'
WHERE lopeNr = 1 AND radNr = 1 AND bokstav = 'B';

UPDATE Sete
SET seteStatus = 'Opptatt'
WHERE lopeNr = 1 AND radNr = 1 AND bokstav = 'C';

UPDATE Sete
SET seteStatus = 'Opptatt'
WHERE lopeNr = 1 AND radNr = 1 AND bokstav = 'D';

UPDATE Sete
SET seteStatus = 'Opptatt'
WHERE lopeNr = 1 AND radNr = 2 AND bokstav = 'A';

UPDATE Sete
SET seteStatus = 'Opptatt'
WHERE lopeNr = 1 AND radNr = 2 AND bokstav = 'B';

UPDATE Sete
SET seteStatus = 'Opptatt'
WHERE lopeNr = 1 AND radNr = 2 AND bokstav = 'C';

UPDATE Sete
SET seteStatus = 'Opptatt'
WHERE lopeNr = 1 AND radNr = 2 AND bokstav = 'D';

UPDATE Sete
SET seteStatus = 'Opptatt'
WHERE lopeNr = 1 AND radNr = 3 AND bokstav = 'C';

UPDATE Sete
SET seteStatus = 'Opptatt'
WHERE lopeNr = 1 AND radNr = 3 AND bokstav = 'D';


