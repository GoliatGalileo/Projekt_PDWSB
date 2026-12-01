-- Kategoria definition

CREATE TABLE Kategoria (
	ID_kategorii INTEGER NOT NULL,
	nazwa_kategorii TEXT NOT NULL,
	CONSTRAINT ID_kategorii PRIMARY KEY (ID_kategorii)
);


-- Pracownicy definition

CREATE TABLE Pracownicy (
	ID_pracownika INTEGER NOT NULL,
	imię TEXT NOT NULL,
	nazwisko TEXT NOT NULL,
	stanowisko TEXT NOT NULL,
	numer_telefonu INTEGER NOT NULL,
	email ANY NOT NULL,
	CONSTRAINT ID_pracownika PRIMARY KEY (ID_pracownika)
);


-- Przewoźnicy definition

CREATE TABLE Przewoźnicy (
	ID_Przewoźnika INTEGER NOT NULL,
	nazwa_firmy TEXT NOT NULL,
	numer_telefonu INTEGER NOT NULL,
	CONSTRAINT Przewoźnicy_PK PRIMARY KEY (ID_Przewoźnika)
);


-- Użytkownicy definition

CREATE TABLE Użytkownicy (
	ID_użytkownika INTEGER NOT NULL,
	imię TEXT NOT NULL,
	nazwisko TEXT NOT NULL,
	email ANY NOT NULL,
	hasło ANY(10) NOT NULL,
	CONSTRAINT ID_użytkownika PRIMARY KEY (ID_użytkownika)
);


-- Produkty definition

CREATE TABLE Produkty (
	ID_produktu INTEGER NOT NULL,
	ID_kategorii INTEGER NOT NULL,
	model TEXT NOT NULL,
	marka TEXT NOT NULL,
	stan_magazynowy INTEGER NOT NULL,
	cena INTEGER NOT NULL,
	rozmiar INTEGER NOT NULL,
	CONSTRAINT ID_produktu PRIMARY KEY (ID_produktu),
	CONSTRAINT Produkty_Kategoria_FK FOREIGN KEY (ID_kategorii) REFERENCES Kategoria(ID_kategorii)
);


-- Zamówienia definition

CREATE TABLE Zamówienia (
	ID_zamówienia INTEGER NOT NULL,
	ID_użytkownika INTEGER NOT NULL,
	ID_pracownika INTEGER,
	ID_przewoźnika INTEGER NOT NULL,
	data_zamówienia TEXT NOT NULL,
	status TEXT NOT NULL,
	wartość_zamówienia INTEGER NOT NULL,
	adres TEXT NOT NULL,
	CONSTRAINT ID_zamówienia PRIMARY KEY (ID_zamówienia),
	CONSTRAINT FK_Zamówienia_Użytkownicy FOREIGN KEY (ID_użytkownika) REFERENCES Użytkownicy(ID_użytkownika),
	CONSTRAINT Zamówienia_Pracownicy_FK FOREIGN KEY (ID_pracownika) REFERENCES Pracownicy(ID_pracownika),
	CONSTRAINT Zamówienia_Przewoźnicy_FK FOREIGN KEY (ID_przewoźnika) REFERENCES Przewoźnicy(ID_Przewoźnika)
);


-- Reklamacje definition

CREATE TABLE Reklamacje (
	ID_reklamacji INTEGER NOT NULL,
	ID_zamówienia INTEGER NOT NULL,
	ID_pracownika INTEGER NOT NULL,
	ID_przewoźnika INTEGER NOT NULL,
	status_reklamacji TEXT NOT NULL,
	powód TEXT NOT NULL,
	typ_reklamacji INTEGER NOT NULL,
	CONSTRAINT ID_reklamacji PRIMARY KEY (ID_reklamacji),
	CONSTRAINT FK_Reklamacje_Pracownicy FOREIGN KEY (ID_pracownika) REFERENCES Pracownicy(ID_pracownika),
	CONSTRAINT Reklamacje_Zamówienia_FK FOREIGN KEY (ID_zamówienia) REFERENCES Zamówienia(ID_zamówienia),
	CONSTRAINT Reklamacje_Przewoźnicy_FK FOREIGN KEY (ID_przewoźnika) REFERENCES Przewoźnicy(ID_Przewoźnika)
);


-- Szczegóły_Zamówienia definition

CREATE TABLE Szczegóły_Zamówienia (
	ID_szczegółu INTEGER NOT NULL,
	ID_zamówienia INTEGER NOT NULL,
	ID_produktu INTEGER NOT NULL,
	ilość INTEGER NOT NULL,
	cena_w_dniu_zakupu INTEGER NOT NULL,
	CONSTRAINT ID_szczegółu PRIMARY KEY (ID_szczegółu),
	CONSTRAINT Szczegóły_Zamówienia_Zamówienia_FK FOREIGN KEY (ID_zamówienia) REFERENCES Zamówienia(ID_zamówienia),
	CONSTRAINT Szczegóły_Zamówienia_Produkty_FK FOREIGN KEY (ID_produktu) REFERENCES Produkty(ID_produktu)
);