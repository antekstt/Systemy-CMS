-- Baza danych: szkola
-- Utworzona dla celów edukacyjnych
-- Data: 2025-01-13

-- Tworzenie bazy danych
CREATE DATABASE IF NOT EXISTS szkola CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE szkola;

-- ===================================
-- Tabela: uczniowie
-- ===================================
CREATE TABLE uczniowie (
    id INT PRIMARY KEY AUTO_INCREMENT,
    imie VARCHAR(50) NOT NULL,
    nazwisko VARCHAR(50) NOT NULL,
    klasa VARCHAR(10) NOT NULL,
    data_urodzenia DATE NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Dodawanie przykładowych uczniów
INSERT INTO uczniowie (imie, nazwisko, klasa, data_urodzenia) VALUES
('Jan', 'Kowalski', '1A', '2010-03-15'),
('Anna', 'Nowak', '1A', '2010-05-22'),
('Piotr', 'Wiśniewski', '2B', '2009-08-10'),
('Maria', 'Wójcik', '2B', '2009-11-30'),
('Tomasz', 'Kowalczyk', '3A', '2008-01-17'),
('Katarzyna', 'Kamińska', '3A', '2008-04-25'),
('Michał', 'Lewandowski', '1B', '2010-07-08'),
('Agnieszka', 'Zielińska', '1B', '2010-09-14'),
('Paweł', 'Szymański', '2A', '2009-06-20'),
('Magdalena', 'Dąbrowska', '2A', '2009-12-05'),
('Krzysztof', 'Mazur', '3B', '2008-02-28'),
('Joanna', 'Krawczyk', '3B', '2008-10-11');

-- ===================================
-- Tabela: nauczyciele
-- ===================================
CREATE TABLE nauczyciele (
    id INT PRIMARY KEY AUTO_INCREMENT,
    imie VARCHAR(50) NOT NULL,
    nazwisko VARCHAR(50) NOT NULL,
    przedmiot VARCHAR(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Dodawanie nauczycieli
INSERT INTO nauczyciele (imie, nazwisko, przedmiot) VALUES
('Adam', 'Nowicki', 'Matematyka'),
('Ewa', 'Bąk', 'Język Polski'),
('Robert', 'Piotrowski', 'Język Angielski'),
('Monika', 'Grabowska', 'Historia'),
('Andrzej', 'Pawłowski', 'Informatyka'),
('Beata', 'Michalska', 'Biologia'),
('Grzegorz', 'Zając', 'Fizyka'),
('Aleksandra', 'Król', 'Chemia');

-- ===================================
-- Tabela: przedmioty
-- ===================================
CREATE TABLE przedmioty (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nazwa VARCHAR(50) NOT NULL,
    nauczyciel_id INT NOT NULL,
    FOREIGN KEY (nauczyciel_id) REFERENCES nauczyciele(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Dodawanie przedmiotów
INSERT INTO przedmioty (nazwa, nauczyciel_id) VALUES
('Matematyka', 1),
('Język Polski', 2),
('Język Angielski', 3),
('Historia', 4),
('Informatyka', 5),
('Biologia', 6),
('Fizyka', 7),
('Chemia', 8);

-- ===================================
-- Tabela: oceny
-- ===================================
CREATE TABLE oceny (
    id INT PRIMARY KEY AUTO_INCREMENT,
    uczen_id INT NOT NULL,
    przedmiot_id INT NOT NULL,
    ocena INT NOT NULL CHECK (ocena BETWEEN 1 AND 6),
    data DATE NOT NULL,
    FOREIGN KEY (uczen_id) REFERENCES uczniowie(id),
    FOREIGN KEY (przedmiot_id) REFERENCES przedmioty(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Dodawanie przykładowych ocen
INSERT INTO oceny (uczen_id, przedmiot_id, ocena, data) VALUES
-- Jan Kowalski (id=1)
(1, 1, 5, '2024-10-15'),
(1, 2, 4, '2024-10-16'),
(1, 3, 6, '2024-10-17'),
(1, 5, 5, '2024-10-18'),
-- Anna Nowak (id=2)
(2, 1, 6, '2024-10-15'),
(2, 2, 5, '2024-10-16'),
(2, 3, 5, '2024-10-17'),
(2, 4, 6, '2024-10-18'),
-- Piotr Wiśniewski (id=3)
(3, 1, 4, '2024-10-15'),
(3, 2, 3, '2024-10-16'),
(3, 5, 5, '2024-10-17'),
(3, 6, 4, '2024-10-18'),
-- Maria Wójcik (id=4)
(4, 1, 5, '2024-10-15'),
(4, 2, 5, '2024-10-16'),
(4, 3, 4, '2024-10-17'),
(4, 6, 5, '2024-10-18'),
-- Tomasz Kowalczyk (id=5)
(5, 1, 3, '2024-10-15'),
(5, 2, 4, '2024-10-16'),
(5, 7, 5, '2024-10-17'),
(5, 8, 4, '2024-10-18'),
-- Katarzyna Kamińska (id=6)
(6, 1, 6, '2024-10-15'),
(6, 2, 6, '2024-10-16'),
(6, 3, 5, '2024-10-17'),
(6, 4, 6, '2024-10-18'),
-- Więcej ocen dla różnorodności
(1, 1, 4, '2024-11-10'),
(2, 1, 5, '2024-11-10'),
(3, 2, 4, '2024-11-11'),
(4, 3, 5, '2024-11-11'),
(5, 5, 3, '2024-11-12'),
(6, 1, 6, '2024-11-12'),
(7, 1, 5, '2024-11-13'),
(8, 2, 4, '2024-11-13'),
(9, 3, 5, '2024-11-14'),
(10, 4, 4, '2024-11-14'),
(11, 5, 3, '2024-11-15'),
(12, 6, 5, '2024-11-15');

-- ===================================
-- Gotowe! Baza danych została utworzona
-- ===================================

-- Przykładowe zapytania do przetestowania:

-- 1. Wyświetl wszystkich uczniów
-- SELECT * FROM uczniowie;

-- 2. Wyświetl oceny wraz z danymi uczniów
-- SELECT u.imie, u.nazwisko, o.ocena, o.data 
-- FROM oceny o 
-- JOIN uczniowie u ON o.uczen_id = u.id;

-- 3. Średnia ocen każdego ucznia
-- SELECT u.imie, u.nazwisko, AVG(o.ocena) as srednia
-- FROM uczniowie u
-- JOIN oceny o ON u.id = o.uczen_id
-- GROUP BY u.id, u.imie, u.nazwisko
-- ORDER BY srednia DESC;

-- 4. Liczba uczniów w każdej klasie
-- SELECT klasa, COUNT(*) as liczba_uczniow 
-- FROM uczniowie 
-- GROUP BY klasa;
