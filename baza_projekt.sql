-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 07, 2026 at 07:59 PM
-- Wersja serwera: 10.4.32-MariaDB
-- Wersja PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `baza_projekt`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `kategoria`
--

CREATE TABLE `kategoria` (
  `ID_kategorii` int(11) NOT NULL,
  `nazwa_kategorii` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kategoria`
--

INSERT INTO `kategoria` (`ID_kategorii`, `nazwa_kategorii`) VALUES
(1, 'TEST - Sneakersy'),
(2, 'TEST - Buty do biegania'),
(3, 'TEST - Buty trekkingowe'),
(4, 'TEST - Sneakersy'),
(5, 'TEST - Buty do biegania'),
(6, 'TEST - Buty trekkingowe'),
(7, 'TEST - Sneakersy'),
(8, 'TEST - Buty do biegania'),
(9, 'TEST - Buty trekkingowe'),
(10, 'TEST - Sneakersy'),
(11, 'TEST - Buty do biegania'),
(12, 'TEST - Buty trekkingowe'),
(13, 'TEST - Sneakersy'),
(14, 'TEST - Buty do biegania'),
(15, 'TEST - Buty trekkingowe'),
(16, 'TEST - Sneakersy'),
(17, 'TEST - Buty do biegania'),
(18, 'TEST - Buty trekkingowe'),
(19, 'TEST - Sneakersy'),
(20, 'TEST - Buty do biegania'),
(21, 'TEST - Buty trekkingowe');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `pracownicy`
--

CREATE TABLE `pracownicy` (
  `ID_pracownika` int(11) NOT NULL,
  `imię` varchar(50) NOT NULL,
  `nazwisko` varchar(80) NOT NULL,
  `stanowisko` varchar(80) NOT NULL,
  `numer_telefonu` varchar(20) NOT NULL,
  `email` varchar(150) NOT NULL,
  `haslo` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pracownicy`
--

INSERT INTO `pracownicy` (`ID_pracownika`, `imię`, `nazwisko`, `stanowisko`, `numer_telefonu`, `email`, `haslo`) VALUES
(1, 'Admin', 'Gazello', 'Administrator', '500600700', 'admin@gazello.pl', 'AdminGazello2026!');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `produkty`
--

CREATE TABLE `produkty` (
  `ID_produktu` int(11) NOT NULL,
  `ID_kategorii` int(11) NOT NULL,
  `model` varchar(100) NOT NULL,
  `marka` varchar(100) NOT NULL,
  `stan_magazynowy` int(11) NOT NULL,
  `cena` decimal(10,2) NOT NULL,
  `rozmiar` int(11) NOT NULL,
  `zdjecie` varchar(255) NOT NULL DEFAULT '../Site-Imgs/card-example.jpg'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `produkty`
--

INSERT INTO `produkty` (`ID_produktu`, `ID_kategorii`, `model`, `marka`, `stan_magazynowy`, `cena`, `rozmiar`, `zdjecie`) VALUES
(1, 1, 'Canvas One', 'Vento', 11, 17999.00, 42, '../Site-Imgs/eviltung.jpg'),
(2, 1, 'Metro Low', 'Nordstep', 112, 24999.00, 41, '../Site-Imgs/card-example.jpg'),
(3, 1, 'Metro Low', 'Nordstep', 4, 24999.00, 40, '../Site-Imgs/card-example.jpg'),
(4, 1, 'Metro Low', 'Nordstep', 8, 24999.00, 39, '../Site-Imgs/card-example.jpg'),
(5, 2, 'Tempo Lite', 'Aerofit', 0, 27999.00, 44, '../Site-Imgs/card-example.jpg'),
(6, 2, 'Pace 4', 'Aerofit', 6, 31999.00, 42, '../Site-Imgs/card-example.jpg'),
(7, 2, 'Pace 4', 'Aerofit', 2, 31999.00, 41, '../Site-Imgs/card-example.jpg'),
(8, 2, 'Pace 4', 'Aerofit', 6, 31999.00, 40, '../Site-Imgs/card-example.jpg'),
(9, 3, 'Forest Low', 'Nordstep', 1, 35999.00, 45, '../Site-Imgs/card-example.jpg'),
(10, 3, 'Ridge Mid', 'TerraStep', 0, 45999.00, 43, '../Site-Imgs/card-example.jpg'),
(11, 3, 'Ridge Mid', 'TerraStep', 7, 45999.00, 42, '../Site-Imgs/card-example.jpg'),
(12, 3, 'Ridge Mid', 'TerraStep', 2, 45999.00, 41, '../Site-Imgs/card-example.jpg'),
(13, 4, 'Canvas One', 'Vento', 11, 17999.00, 42, '../Site-Imgs/card-example.jpg'),
(14, 4, 'Metro Low', 'Nordstep', 0, 24999.00, 41, '../Site-Imgs/card-example.jpg'),
(15, 4, 'Metro Low', 'Nordstep', 4, 24999.00, 40, '../Site-Imgs/card-example.jpg'),
(16, 4, 'Metro Low', 'Nordstep', 8, 24999.00, 39, '../Site-Imgs/card-example.jpg'),
(17, 5, 'Tempo Lite', 'Aerofit', 5, 27999.00, 44, '../Site-Imgs/card-example.jpg'),
(18, 5, 'Pace 4', 'Aerofit', 9, 31999.00, 42, '../Site-Imgs/card-example.jpg'),
(19, 5, 'Pace 4', 'Aerofit', 2, 31999.00, 41, '../Site-Imgs/card-example.jpg'),
(20, 5, 'Pace 4', 'Aerofit', 6, 31999.00, 40, '../Site-Imgs/card-example.jpg'),
(21, 6, 'Forest Low', 'Nordstep', 1, 35999.00, 45, '../Site-Imgs/card-example.jpg'),
(22, 6, 'Ridge Mid', 'TerraStep', 0, 45999.00, 43, '../Site-Imgs/card-example.jpg'),
(23, 6, 'Ridge Mid', 'TerraStep', 7, 45999.00, 42, '../Site-Imgs/card-example.jpg'),
(24, 6, 'Ridge Mid', 'TerraStep', 3, 45999.00, 41, '../Site-Imgs/card-example.jpg'),
(25, 7, 'Canvas One', 'Vento', 11, 17999.00, 42, '../Site-Imgs/card-example.jpg'),
(26, 7, 'Metro Low', 'Nordstep', 0, 24999.00, 41, '../Site-Imgs/card-example.jpg'),
(27, 7, 'Metro Low', 'Nordstep', 4, 24999.00, 40, '../Site-Imgs/card-example.jpg'),
(28, 7, 'Metro Low', 'Nordstep', 8, 24999.00, 39, '../Site-Imgs/card-example.jpg'),
(29, 8, 'Tempo Lite', 'Aerofit', 5, 27999.00, 44, '../Site-Imgs/card-example.jpg'),
(30, 8, 'Pace 4', 'Aerofit', 9, 31999.00, 42, '../Site-Imgs/card-example.jpg'),
(31, 8, 'Pace 4', 'Aerofit', 2, 31999.00, 41, '../Site-Imgs/card-example.jpg'),
(32, 8, 'Pace 4', 'Aerofit', 6, 31999.00, 40, '../Site-Imgs/card-example.jpg'),
(33, 9, 'Forest Low', 'Nordstep', 1, 35999.00, 45, '../Site-Imgs/card-example.jpg'),
(34, 9, 'Ridge Mid', 'TerraStep', 0, 45999.00, 43, '../Site-Imgs/card-example.jpg'),
(35, 9, 'Ridge Mid', 'TerraStep', 7, 45999.00, 42, '../Site-Imgs/card-example.jpg'),
(36, 9, 'Ridge Mid', 'TerraStep', 3, 45999.00, 41, '../Site-Imgs/card-example.jpg'),
(37, 10, 'Canvas One', 'Vento', 11, 17999.00, 42, '../Site-Imgs/card-example.jpg'),
(38, 10, 'Metro Low', 'Nordstep', 0, 24999.00, 41, '../Site-Imgs/card-example.jpg'),
(39, 10, 'Metro Low', 'Nordstep', 4, 24999.00, 40, '../Site-Imgs/card-example.jpg'),
(40, 10, 'Metro Low', 'Nordstep', 8, 24999.00, 39, '../Site-Imgs/card-example.jpg'),
(41, 11, 'Tempo Lite', 'Aerofit', 5, 27999.00, 44, '../Site-Imgs/card-example.jpg'),
(42, 11, 'Pace 4', 'Aerofit', 9, 31999.00, 42, '../Site-Imgs/card-example.jpg'),
(43, 11, 'Pace 4', 'Aerofit', 2, 31999.00, 41, '../Site-Imgs/card-example.jpg'),
(44, 11, 'Pace 4', 'Aerofit', 6, 31999.00, 40, '../Site-Imgs/card-example.jpg'),
(45, 12, 'Forest Low', 'Nordstep', 1, 35999.00, 45, '../Site-Imgs/card-example.jpg'),
(46, 12, 'Ridge Mid', 'TerraStep', 0, 45999.00, 43, '../Site-Imgs/card-example.jpg'),
(47, 12, 'Ridge Mid', 'TerraStep', 7, 45999.00, 42, '../Site-Imgs/card-example.jpg'),
(48, 12, 'Ridge Mid', 'TerraStep', 3, 45999.00, 41, '../Site-Imgs/card-example.jpg'),
(49, 13, 'Canvas One', 'Vento', 11, 17999.00, 42, '../Site-Imgs/card-example.jpg'),
(50, 13, 'Metro Low', 'Nordstep', 0, 24999.00, 41, '../Site-Imgs/card-example.jpg'),
(51, 13, 'Metro Low', 'Nordstep', 4, 24999.00, 40, '../Site-Imgs/card-example.jpg'),
(52, 13, 'Metro Low', 'Nordstep', 8, 24999.00, 39, '../Site-Imgs/card-example.jpg'),
(53, 14, 'Tempo Lite', 'Aerofit', 4, 27999.00, 44, '../Site-Imgs/card-example.jpg'),
(54, 14, 'Pace 4', 'Aerofit', 9, 31999.00, 42, '../Site-Imgs/card-example.jpg'),
(55, 14, 'Pace 4', 'Aerofit', 2, 31999.00, 41, '../Site-Imgs/card-example.jpg'),
(56, 14, 'Pace 4', 'Aerofit', 6, 31999.00, 40, '../Site-Imgs/card-example.jpg'),
(57, 15, 'Forest Low', 'Nordstep', 1, 35999.00, 45, '../Site-Imgs/card-example.jpg'),
(58, 15, 'Ridge Mid', 'TerraStep', 0, 45999.00, 43, '../Site-Imgs/card-example.jpg'),
(59, 15, 'Ridge Mid', 'TerraStep', 7, 45999.00, 42, '../Site-Imgs/card-example.jpg'),
(60, 15, 'Ridge Mid', 'TerraStep', 3, 45999.00, 41, '../Site-Imgs/card-example.jpg'),
(61, 16, 'Canvas One', 'Vento', 11, 17999.00, 42, '../Site-Imgs/card-example.jpg'),
(62, 16, 'Metro Low', 'Nordstep', 0, 24999.00, 41, '../Site-Imgs/card-example.jpg'),
(63, 16, 'Metro Low', 'Nordstep', 4, 24999.00, 40, '../Site-Imgs/card-example.jpg'),
(64, 16, 'Metro Low', 'Nordstep', 8, 24999.00, 39, '../Site-Imgs/card-example.jpg'),
(65, 17, 'Tempo Lite', 'Aerofit', 5, 27999.00, 44, '../Site-Imgs/card-example.jpg'),
(66, 17, 'Pace 4', 'Aerofit', 8, 31999.00, 42, '../Site-Imgs/card-example.jpg'),
(67, 17, 'Pace 4', 'Aerofit', 2, 31999.00, 41, '../Site-Imgs/card-example.jpg'),
(68, 17, 'Pace 4', 'Aerofit', 6, 31999.00, 40, '../Site-Imgs/card-example.jpg'),
(69, 18, 'Forest Low', 'Nordstep', 1, 35999.00, 45, '../Site-Imgs/card-example.jpg'),
(70, 18, 'Ridge Mid', 'TerraStep', 0, 45999.00, 43, '../Site-Imgs/card-example.jpg'),
(71, 18, 'Ridge Mid', 'TerraStep', 7, 45999.00, 42, '../Site-Imgs/card-example.jpg'),
(72, 18, 'Ridge Mid', 'TerraStep', 3, 45999.00, 41, '../Site-Imgs/card-example.jpg'),
(73, 19, 'Canvas One', 'Vento', 11, 17999.00, 42, '../Site-Imgs/card-example.jpg'),
(74, 19, 'Metro Low', 'Nordstep', 0, 24999.00, 41, '../Site-Imgs/card-example.jpg'),
(75, 19, 'Metro Low', 'Nordstep', 4, 24999.00, 40, '../Site-Imgs/card-example.jpg'),
(76, 19, 'Metro Low', 'Nordstep', 8, 24999.00, 39, '../Site-Imgs/card-example.jpg'),
(77, 20, 'Tempo Lite', 'Aerofit', 5, 27999.00, 44, '../Site-Imgs/card-example.jpg'),
(78, 20, 'Pace 4', 'Aerofit', 9, 31999.00, 42, '../Site-Imgs/card-example.jpg'),
(79, 20, 'Pace 4', 'Aerofit', 1, 31999.00, 41, '../Site-Imgs/card-example.jpg'),
(80, 20, 'Pace 4', 'Aerofit', 6, 31999.00, 40, '../Site-Imgs/card-example.jpg'),
(81, 21, 'Forest Low', 'Nordstep', 1, 35999.00, 45, '../Site-Imgs/card-example.jpg'),
(82, 21, 'Ridge Mid', 'TerraStep', 0, 45999.00, 43, '../Site-Imgs/card-example.jpg'),
(83, 21, 'Ridge Mid', 'TerraStep', 7, 45999.00, 42, '../Site-Imgs/card-example.jpg'),
(84, 21, 'Ridge Mid', 'TerraStep', 3, 45999.00, 41, '../Site-Imgs/card-example.jpg');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `przewoźnicy`
--

CREATE TABLE `przewoźnicy` (
  `ID_Przewoźnika` int(11) NOT NULL,
  `nazwa_firmy` varchar(120) NOT NULL,
  `numer_telefonu` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `przewoźnicy`
--

INSERT INTO `przewoźnicy` (`ID_Przewoźnika`, `nazwa_firmy`, `numer_telefonu`) VALUES
(1, 'InPost Paczkomat 24/7', '722444000'),
(2, 'Orlen Paczka', '801111111'),
(3, 'Kurier InPost', '722444000'),
(4, 'Kurier DPD', '225775555');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `reklamacje`
--

CREATE TABLE `reklamacje` (
  `ID_reklamacji` int(11) NOT NULL,
  `ID_zamowienia` int(11) NOT NULL,
  `ID_uzytkownika` int(11) NOT NULL,
  `produkt_nazwa` varchar(255) DEFAULT NULL,
  `powod` varchar(120) NOT NULL,
  `opis` text NOT NULL,
  `oczekiwanie` varchar(120) NOT NULL,
  `data_zgloszenia` datetime DEFAULT current_timestamp(),
  `status` varchar(60) DEFAULT 'Przyjęta do rozpatrzenia',
  `odpowiedz_sklepu` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reklamacje`
--

INSERT INTO `reklamacje` (`ID_reklamacji`, `ID_zamowienia`, `ID_uzytkownika`, `produkt_nazwa`, `powod`, `opis`, `oczekiwanie`, `data_zgloszenia`, `status`, `odpowiedz_sklepu`) VALUES
(1, 8, 5, 'Aerofit Pace 4 (rozm. 42, 1 szt.)', 'Uszkodzenie przesyłki w transporcie', 'jebać disa', 'Obniżenie ceny / rabat', '2026-12-07 19:26:08', 'Odrzucona', 'Jebać to cie cwelu');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `szczegoly_zamowienia`
--

CREATE TABLE `szczegoly_zamowienia` (
  `ID_szczegolu` int(11) NOT NULL,
  `ID_zamowienia` int(11) NOT NULL,
  `ID_produktu` int(11) NOT NULL,
  `marka` varchar(120) NOT NULL,
  `model` varchar(120) NOT NULL,
  `rozmiar` varchar(40) NOT NULL,
  `ilosc` int(11) NOT NULL,
  `cena_jednostkowa` decimal(10,2) NOT NULL,
  `odbiorca_dane` varchar(255) DEFAULT NULL,
  `rabat_procent` int(11) DEFAULT 0,
  `kwota_rabatu` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `szczegoly_zamowienia`
--

INSERT INTO `szczegoly_zamowienia` (`ID_szczegolu`, `ID_zamowienia`, `ID_produktu`, `marka`, `model`, `rozmiar`, `ilosc`, `cena_jednostkowa`, `odbiorca_dane`, `rabat_procent`, `kwota_rabatu`) VALUES
(7, 8, 6, 'Aerofit', 'Pace 4', '42', 1, 31999.00, 'dsadas 211 (mene12l@obciung.com)', 2, 1559.96),
(8, 8, 12, 'TerraStep', 'Ridge Mid', '41', 1, 45999.00, 'dsadas 211 (mene12l@obciung.com)', 2, 1559.96);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `użytkownicy`
--

CREATE TABLE `użytkownicy` (
  `ID_użytkownika` int(11) NOT NULL,
  `imię` varchar(50) NOT NULL,
  `nazwisko` varchar(80) NOT NULL,
  `email` varchar(150) NOT NULL,
  `hasło` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `użytkownicy`
--

INSERT INTO `użytkownicy` (`ID_użytkownika`, `imię`, `nazwisko`, `email`, `hasło`) VALUES
(5, 'dsadas', '211', 'mene12l@obciung.com', '$2y$10$FPSdgZDBKBmms5x6DvfP7u62DtbOjodKXcmbxvSLNkFuWCnBjDgYu');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `zamówienia`
--

CREATE TABLE `zamówienia` (
  `ID_zamówienia` int(11) NOT NULL,
  `ID_użytkownika` int(11) NOT NULL,
  `ID_pracownika` int(11) DEFAULT NULL,
  `ID_przewoźnika` int(11) NOT NULL,
  `data_zamówienia` datetime NOT NULL,
  `status` varchar(50) NOT NULL,
  `wartość_zamówienia` decimal(10,2) NOT NULL,
  `adres` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `zamówienia`
--

INSERT INTO `zamówienia` (`ID_zamówienia`, `ID_użytkownika`, `ID_pracownika`, `ID_przewoźnika`, `data_zamówienia`, `status`, `wartość_zamówienia`, `adres`) VALUES
(8, 5, NULL, 1, '2026-12-07 19:25:27', 'Opłacone (BLIK)', 76438.04, 'dsaxz');

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `kategoria`
--
ALTER TABLE `kategoria`
  ADD PRIMARY KEY (`ID_kategorii`);

--
-- Indeksy dla tabeli `pracownicy`
--
ALTER TABLE `pracownicy`
  ADD PRIMARY KEY (`ID_pracownika`);

--
-- Indeksy dla tabeli `produkty`
--
ALTER TABLE `produkty`
  ADD PRIMARY KEY (`ID_produktu`),
  ADD KEY `FK_Produkty_Kategoria` (`ID_kategorii`);

--
-- Indeksy dla tabeli `przewoźnicy`
--
ALTER TABLE `przewoźnicy`
  ADD PRIMARY KEY (`ID_Przewoźnika`);

--
-- Indeksy dla tabeli `reklamacje`
--
ALTER TABLE `reklamacje`
  ADD PRIMARY KEY (`ID_reklamacji`);

--
-- Indeksy dla tabeli `szczegoly_zamowienia`
--
ALTER TABLE `szczegoly_zamowienia`
  ADD PRIMARY KEY (`ID_szczegolu`);

--
-- Indeksy dla tabeli `użytkownicy`
--
ALTER TABLE `użytkownicy`
  ADD PRIMARY KEY (`ID_użytkownika`);

--
-- Indeksy dla tabeli `zamówienia`
--
ALTER TABLE `zamówienia`
  ADD PRIMARY KEY (`ID_zamówienia`),
  ADD KEY `FK_Zamówienia_Użytkownicy` (`ID_użytkownika`),
  ADD KEY `FK_Zamówienia_Pracownicy` (`ID_pracownika`),
  ADD KEY `FK_Zamówienia_Przewoźnicy` (`ID_przewoźnika`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `kategoria`
--
ALTER TABLE `kategoria`
  MODIFY `ID_kategorii` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `pracownicy`
--
ALTER TABLE `pracownicy`
  MODIFY `ID_pracownika` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `produkty`
--
ALTER TABLE `produkty`
  MODIFY `ID_produktu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=128;

--
-- AUTO_INCREMENT for table `przewoźnicy`
--
ALTER TABLE `przewoźnicy`
  MODIFY `ID_Przewoźnika` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `reklamacje`
--
ALTER TABLE `reklamacje`
  MODIFY `ID_reklamacji` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `szczegoly_zamowienia`
--
ALTER TABLE `szczegoly_zamowienia`
  MODIFY `ID_szczegolu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `użytkownicy`
--
ALTER TABLE `użytkownicy`
  MODIFY `ID_użytkownika` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `zamówienia`
--
ALTER TABLE `zamówienia`
  MODIFY `ID_zamówienia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `produkty`
--
ALTER TABLE `produkty`
  ADD CONSTRAINT `FK_Produkty_Kategoria` FOREIGN KEY (`ID_kategorii`) REFERENCES `kategoria` (`ID_kategorii`);

--
-- Constraints for table `zamówienia`
--
ALTER TABLE `zamówienia`
  ADD CONSTRAINT `FK_Zamówienia_Pracownicy` FOREIGN KEY (`ID_pracownika`) REFERENCES `pracownicy` (`ID_pracownika`),
  ADD CONSTRAINT `FK_Zamówienia_Przewoźnicy` FOREIGN KEY (`ID_przewoźnika`) REFERENCES `przewoźnicy` (`ID_Przewoźnika`),
  ADD CONSTRAINT `FK_Zamówienia_Użytkownicy` FOREIGN KEY (`ID_użytkownika`) REFERENCES `użytkownicy` (`ID_użytkownika`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
