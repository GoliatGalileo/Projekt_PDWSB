INSERT INTO Kategoria (nazwa_kategorii)
VALUES ('TEST - Sneakersy'),
       ('TEST - Buty do biegania'),
       ('TEST - Buty trekkingowe');

WITH dane (kategoria, model, marka, stan, cena, rozmiar) AS (
    VALUES
        ('TEST - Sneakersy', 'Metro Low', 'Nordstep', 8, 24999, 39),
        ('TEST - Sneakersy', 'Metro Low', 'Nordstep', 4, 24999, 40),
        ('TEST - Sneakersy', 'Metro Low', 'Nordstep', 0, 24999, 41),
        ('TEST - Sneakersy', 'Canvas One', 'Vento', 11, 17999, 42),
        ('TEST - Buty do biegania', 'Pace 4', 'Aerofit', 6, 31999, 40),
        ('TEST - Buty do biegania', 'Pace 4', 'Aerofit', 2, 31999, 41),
        ('TEST - Buty do biegania', 'Pace 4', 'Aerofit', 9, 31999, 42),
        ('TEST - Buty do biegania', 'Tempo Lite', 'Aerofit', 5, 27999, 44),
        ('TEST - Buty trekkingowe', 'Ridge Mid', 'TerraStep', 3, 45999, 41),
        ('TEST - Buty trekkingowe', 'Ridge Mid', 'TerraStep', 7, 45999, 42),
        ('TEST - Buty trekkingowe', 'Ridge Mid', 'TerraStep', 0, 45999, 43),
        ('TEST - Buty trekkingowe', 'Forest Low', 'Nordstep', 1, 35999, 45)
)
INSERT INTO Produkty
    (ID_kategorii, model, marka, stan_magazynowy, cena, rozmiar)
SELECT
    (SELECT MAX(k.ID_kategorii)
     FROM Kategoria AS k
     WHERE k.nazwa_kategorii = d.kategoria),
    d.model, d.marka, d.stan, d.cena, d.rozmiar
FROM dane AS d;