-- Tworzenie bazy danych
CREATE DATABASE IF NOT EXISTS szkola;
USE szkola;

-- Tabela uczniów
CREATE TABLE uczniowie (
    id INT PRIMARY KEY AUTO_INCREMENT,
    imie VARCHAR(50) NOT NULL,
    nazwisko VARCHAR(50) NOT NULL,
    klasa VARCHAR(10) NOT NULL,
    data_urodzenia DATE,
    email VARCHAR(100)
);

-- Tabela nauczycieli
CREATE TABLE nauczyciele (
    id INT PRIMARY KEY AUTO_INCREMENT,
    imie VARCHAR(50) NOT NULL,
    nazwisko VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    data_zatrudnienia DATE
);

-- Tabela przedmiotów
CREATE TABLE przedmioty (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nazwa VARCHAR(100) NOT NULL,
    nauczyciel_id INT,
    FOREIGN KEY (nauczyciel_id) REFERENCES nauczyciele(id)
);

-- Tabela ocen
CREATE TABLE oceny (
    id INT PRIMARY KEY AUTO_INCREMENT,
    uczen_id INT NOT NULL,
    przedmiot_id INT NOT NULL,
    ocena INT NOT NULL CHECK (ocena BETWEEN 1 AND 6),
    data DATE NOT NULL,
    opis VARCHAR(200),
    FOREIGN KEY (uczen_id) REFERENCES uczniowie(id),
    FOREIGN KEY (przedmiot_id) REFERENCES przedmioty(id)
);

-- Tabela klas
CREATE TABLE klasy (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nazwa VARCHAR(10) NOT NULL,
    wychowawca_id INT,
    FOREIGN KEY (wychowawca_id) REFERENCES nauczyciele(id)
);

-- Dodatkowa tabela do ćwiczeń z SELF JOIN
CREATE TABLE znajomi (
    id INT PRIMARY KEY AUTO_INCREMENT,
    uczen1_id INT NOT NULL,
    uczen2_id INT NOT NULL,
    FOREIGN KEY (uczen1_id) REFERENCES uczniowie(id),
    FOREIGN KEY (uczen2_id) REFERENCES uczniowie(id)
);

-- Wstawianie danych do tabeli nauczycieli
INSERT INTO nauczyciele (imie, nazwisko, email, data_zatrudnienia) VALUES
('Anna', 'Kowalska', 'a.kowalska@szkola.pl', '2015-09-01'),
('Piotr', 'Nowak', 'p.nowak@szkola.pl', '2018-03-15'),
('Maria', 'Wiśniewska', 'm.wisniewska@szkola.pl', '2012-11-20'),
('Tomasz', 'Wójcik', 't.wojcik@szkola.pl', '2019-08-25'),
('Katarzyna', 'Kowalczyk', 'k.kowalczyk@szkola.pl', '2016-02-10'),
('Michał', 'Kamiński', 'm.kaminski@szkola.pl', '2014-07-05'),
('Agnieszka', 'Lewandowska', 'a.lewandowska@szkola.pl', '2017-09-01'),
('Robert', 'Zieliński', 'r.zielinski@szkola.pl', '2020-01-15');

-- Wstawianie danych do tabeli uczniów
INSERT INTO uczniowie (imie, nazwisko, klasa, data_urodzenia, email) VALUES
('Jan', 'Kowalski', '1A', '2008-03-15', 'jan.kowalski@szkola.pl'),
('Anna', 'Nowak', '1A', '2008-07-22', 'anna.nowak@szkola.pl'),
('Piotr', 'Wiśniewski', '1A', '2008-11-30', 'piotr.wisniewski@szkola.pl'),
('Maria', 'Dąbrowska', '1A', '2008-05-14', 'maria.dabrowska@szkola.pl'),
('Krzysztof', 'Kołodziej', '1A', '2008-09-08', 'krzysztof.kolodziej@szkola.pl'),

('Tomasz', 'Zając', '1B', '2008-12-03', 'tomasz.zajac@szkola.pl'),
('Magdalena', 'Król', '1B', '2008-04-18', 'magdalena.krol@szkola.pl'),
('Paweł', 'Michalski', '1B', '2008-08-25', 'pawel.michalski@szkola.pl'),
('Joanna', 'Pawlak', '1B', '2008-02-11', 'joanna.pawlak@szkola.pl'),
('Marcin', 'Grabowski', '1B', '2008-06-29', 'marcin.grabowski@szkola.pl'),

('Aleksandra', 'Jankowska', '2A', '2007-01-15', 'aleksandra.jankowska@szkola.pl'),
('Bartosz', 'Mazur', '2A', '2007-10-22', 'bartosz.mazur@szkola.pl'),
('Karolina', 'Krawczyk', '2A', '2007-03-07', 'karolina.krawczyk@szkola.pl'),
('Damian', 'Piotrowski', '2A', '2007-07-14', 'damian.piotrowski@szkola.pl'),
('Natalia', 'Jabłońska', '2A', '2007-11-28', 'natalia.jablonska@szkola.pl'),

('Łukasz', 'Wróbel', '2B', '2007-04-05', 'lukasz.wrobel@szkola.pl'),
('Monika', 'Olszewska', '2B', '2007-09-12', 'monika.olszewska@szkola.pl'),
('Adam', 'Dudek', '2B', '2007-12-19', 'adam.dudek@szkola.pl'),
('Ewa', 'Malinowska', '2B', '2007-02-25', 'ewa.malinowska@szkola.pl'),
('Rafał', 'Sawicki', '2B', '2007-08-08', 'rafal.sawicki@szkola.pl'),

('Michał', 'Walczak', '3A', '2006-05-20', 'michal.walczak@szkola.pl'),
('Kamil', 'Stępień', '3A', '2006-11-03', 'kamil.stepien@szkola.pl'),
('Julia', 'Witkowska', '3A', '2006-03-17', 'julia.witkowska@szkola.pl'),
('Daniel', 'Rutkowski', '3A', '2006-07-24', 'daniel.rutkowski@szkola.pl'),
('Patrycja', 'Sikora', '3A', '2006-01-09', 'patrycja.sikora@szkola.pl'),

('Maciej', 'Baran', '3B', '2006-09-14', 'maciej.baran@szkola.pl'),
('Sylwia', 'Czarnecka', '3B', '2006-12-27', 'sylwia.czarnecka@szkola.pl'),
('Artur', 'Sokołowski', '3B', '2006-04-02', 'artur.sokolowski@szkola.pl'),
('Dominika', 'Szczepańska', '3B', '2006-08-16', 'dominika.szczepanska@szkola.pl'),
('Przemysław', 'Kucharski', '3B', '2006-02-23', 'przemyslaw.kucharski@szkola.pl');

-- Wstawianie danych do tabeli przedmiotów
INSERT INTO przedmioty (nazwa, nauczyciel_id) VALUES
('Matematyka', 1),
('Język polski', 2),
('Język angielski', 3),
('Historia', 4),
('Geografia', 5),
('Biologia', 6),
('Chemia', 7),
('Fizyka', 8),
('Wychowanie fizyczne', 1),
('Informatyka', 2);

-- Wstawianie danych do tabeli klas
INSERT INTO klasy (nazwa, wychowawca_id) VALUES
('1A', 1),
('1B', 2),
('2A', 3),
('2B', 4),
('3A', 5),
('3B', 6);

-- Wstawianie danych do tabeli ocen (dużo danych do ćwiczeń)
INSERT INTO oceny (uczen_id, przedmiot_id, ocena, data, opis) VALUES
-- Oceny dla klasy 1A
(1, 1, 5, '2024-01-15', 'Sprawdzian z algebry'),
(1, 1, 4, '2024-02-10', 'Kartkówka'),
(1, 2, 5, '2024-01-20', 'Wypracowanie'),
(1, 3, 6, '2024-02-05', 'Test gramatyczny'),
(1, 4, 4, '2024-01-25', 'Kolokwium'),

(2, 1, 3, '2024-01-15', 'Sprawdzian z algebry'),
(2, 1, 5, '2024-02-10', 'Kartkówka'),
(2, 2, 4, '2024-01-20', 'Wypracowanie'),
(2, 3, 5, '2024-02-05', 'Test gramatyczny'),
(2, 5, 6, '2024-01-30', 'Projekt'),

(3, 1, 6, '2024-01-15', 'Sprawdzian z algebry'),
(3, 2, 5, '2024-01-20', 'Wypracowanie'),
(3, 3, 4, '2024-02-05', 'Test gramatyczny'),
(3, 6, 5, '2024-02-12', 'Laboratorium'),
(3, 7, 4, '2024-01-28', 'Doświadczenie'),

(4, 1, 4, '2024-01-15', 'Sprawdzian z algebry'),
(4, 2, 3, '2024-01-20', 'Wypracowanie'),
(4, 3, 5, '2024-02-05', 'Test gramatyczny'),
(4, 8, 6, '2024-02-08', 'Eksperyment'),
(4, 9, 5, '2024-01-22', 'Zawody sportowe'),

(5, 1, 5, '2024-01-15', 'Sprawdzian z algebry'),
(5, 2, 4, '2024-01-20', 'Wypracowanie'),
(5, 3, 3, '2024-02-05', 'Test gramatyczny'),
(5, 10, 6, '2024-02-14', 'Projekt programistyczny'),
(5, 4, 5, '2024-01-25', 'Kolokwium'),

-- Oceny dla klasy 1B
(6, 1, 4, '2024-01-15', 'Sprawdzian z algebry'),
(6, 2, 5, '2024-01-20', 'Wypracowanie'),
(6, 3, 6, '2024-02-05', 'Test gramatyczny'),
(6, 4, 4, '2024-01-25', 'Kolokwium'),
(6, 5, 5, '2024-01-30', 'Projekt'),

(7, 1, 3, '2024-01-15', 'Sprawdzian z algebry'),
(7, 2, 4, '2024-01-20', 'Wypracowanie'),
(7, 3, 5, '2024-02-05', 'Test gramatyczny'),
(7, 6, 6, '2024-02-12', 'Laboratorium'),
(7, 7, 4, '2024-01-28', 'Doświadczenie'),

(8, 1, 5, '2024-01-15', 'Sprawdzian z algebry'),
(8, 2, 6, '2024-01-20', 'Wypracowanie'),
(8, 3, 4, '2024-02-05', 'Test gramatyczny'),
(8, 8, 5, '2024-02-08', 'Eksperyment'),
(8, 9, 6, '2024-01-22', 'Zawody sportowe'),

(9, 1, 4, '2024-01-15', 'Sprawdzian z algebry'),
(9, 2, 3, '2024-01-20', 'Wypracowanie'),
(9, 3, 5, '2024-02-05', 'Test gramatyczny'),
(9, 10, 6, '2024-02-14', 'Projekt programistyczny'),
(9, 4, 4, '2024-01-25', 'Kolokwium'),

(10, 1, 6, '2024-01-15', 'Sprawdzian z algebry'),
(10, 2, 5, '2024-01-20', 'Wypracowanie'),
(10, 3, 4, '2024-02-05', 'Test gramatyczny'),
(10, 5, 5, '2024-01-30', 'Projekt'),
(10, 6, 6, '2024-02-12', 'Laboratorium'),

-- Oceny dla klasy 2A
(11, 1, 5, '2024-01-10', 'Sprawdzian z geometrii'),
(11, 2, 4, '2024-01-18', 'Analiza wiersza'),
(11, 3, 6, '2024-02-02', 'Konwersacja'),
(11, 4, 5, '2024-01-22', 'Test z dat'),
(11, 5, 4, '2024-01-28', 'Mapa konturowa'),

(12, 1, 4, '2024-01-10', 'Sprawdzian z geometrii'),
(12, 2, 5, '2024-01-18', 'Analiza wiersza'),
(12, 3, 3, '2024-02-02', 'Konwersacja'),
(12, 6, 6, '2024-02-10', 'Prezentacja'),
(12, 7, 5, '2024-01-26', 'Reakcje chemiczne'),

(13, 1, 6, '2024-01-10', 'Sprawdzian z geometrii'),
(13, 2, 5, '2024-01-18', 'Analiza wiersza'),
(13, 3, 4, '2024-02-02', 'Konwersacja'),
(13, 8, 5, '2024-02-06', 'Zadania z dynamiki'),
(13, 9, 6, '2024-01-20', 'Bieg na czas'),

(14, 1, 3, '2024-01-10', 'Sprawdzian z geometrii'),
(14, 2, 4, '2024-01-18', 'Analiza wiersza'),
(14, 3, 5, '2024-02-02', 'Konwersacja'),
(14, 10, 6, '2024-02-12', 'Algorytmy'),
(14, 4, 4, '2024-01-22', 'Test z dat'),

(15, 1, 5, '2024-01-10', 'Sprawdzian z geometrii'),
(15, 2, 6, '2024-01-18', 'Analiza wiersza'),
(15, 3, 4, '2024-02-02', 'Konwersacja'),
(15, 5, 5, '2024-01-28', 'Mapa konturowa'),
(15, 6, 4, '2024-02-10', 'Prezentacja'),

-- Dodatkowe oceny dla różnorodności
(16, 1, 4, '2024-01-10', 'Sprawdzian z geometrii'),
(17, 2, 5, '2024-01-18', 'Analiza wiersza'),
(18, 3, 6, '2024-02-02', 'Konwersacja'),
(19, 4, 3, '2024-01-22', 'Test z dat'),
(20, 5, 5, '2024-01-28', 'Mapa konturowa'),
(21, 1, 6, '2024-01-10', 'Sprawdzian z geometrii'),
(22, 2, 4, '2024-01-18', 'Analiza wiersza'),
(23, 3, 5, '2024-02-02', 'Konwersacja'),
(24, 4, 6, '2024-01-22', 'Test z dat'),
(25, 5, 4, '2024-01-28', 'Mapa konturowa'),
(26, 1, 3, '2024-01-10', 'Sprawdzian z geometrii'),
(27, 2, 5, '2024-01-18', 'Analiza wiersza'),
(28, 3, 4, '2024-02-02', 'Konwersacja'),
(29, 4, 5, '2024-01-22', 'Test z dat'),
(30, 5, 6, '2024-01-28', 'Mapa konturowa');

-- Wstawianie danych do tabeli znajomi (do ćwiczeń z SELF JOIN)
INSERT INTO znajomi (uczen1_id, uczen2_id) VALUES
(1, 2), (1, 3), (2, 3), (2, 4), (3, 5),
(6, 7), (6, 8), (7, 9), (8, 10), (9, 10),
(11, 12), (11, 13), (12, 14), (13, 15), (14, 15),
(16, 17), (16, 18), (17, 19), (18, 20), (19, 20),
(21, 22), (21, 23), (22, 24), (23, 25), (24, 25),
(26, 27), (26, 28), (27, 29), (28, 30), (29, 30);

-- Tworzenie indeksów dla optymalizacji
CREATE INDEX idx_oceny_uczen_id ON oceny(uczen_id);
CREATE INDEX idx_oceny_przedmiot_id ON oceny(przedmiot_id);
CREATE INDEX idx_oceny_data ON oceny(data);
CREATE INDEX idx_uczniowie_klasa ON uczniowie(klasa);
CREATE INDEX idx_przedmioty_nauczyciel_id ON przedmioty(nauczyciel_id);

-- Widok do łatwego dostępu do danych uczniów z ocenami
CREATE VIEW uczniowie_z_ocenami AS
SELECT 
    u.id,
    u.imie,
    u.nazwisko,
    u.klasa,
    p.nazwa AS przedmiot,
    o.ocena,
    o.data,
    o.opis,
    n.imie AS nauczyciel_imie,
    n.nazwisko AS nauczyciel_nazwisko
FROM uczniowie u
JOIN oceny o ON u.id = o.uczen_id
JOIN przedmioty p ON o.przedmiot_id = p.id
JOIN nauczyciele n ON p.nauczyciel_id = n.id;

-- Widok ze statystykami uczniów
CREATE VIEW statystyki_uczniow AS
SELECT 
    u.id,
    u.imie,
    u.nazwisko,
    u.klasa,
    COUNT(o.id) AS liczba_ocen,
    ROUND(AVG(o.ocena), 2) AS srednia_ocen,
    MIN(o.ocena) AS najnizsza_ocena,
    MAX(o.ocena) AS najwyzsza_ocena
FROM uczniowie u
LEFT JOIN oceny o ON u.id = o.uczen_id
GROUP BY u.id, u.imie, u.nazwisko, u.klasa;

-- Komentarze do tabel dla dokumentacji
ALTER TABLE uczniowie COMMENT = 'Tabela przechowująca dane uczniów';
ALTER TABLE nauczyciele COMMENT = 'Tabela przechowująca dane nauczycieli';
ALTER TABLE przedmioty COMMENT = 'Tabela przechowująca informacje o przedmiotach szkolnych';
ALTER TABLE oceny COMMENT = 'Tabela przechowująca oceny uczniów z poszczególnych przedmiotów';
ALTER TABLE klasy COMMENT = 'Tabela przechowująca informacje o klasach';
ALTER TABLE znajomi COMMENT = 'Tabela do ćwiczeń z SELF JOIN - relacje znajomości między uczniami';

-- Informacja o zakończeniu tworzenia bazy
SELECT 'Baza danych "szkola" została utworzona pomyślnie!' AS status