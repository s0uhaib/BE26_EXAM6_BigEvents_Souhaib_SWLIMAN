-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:8889
-- Erstellungszeit: 06. Dez 2025 um 16:41
-- Server-Version: 8.0.40
-- PHP-Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Datenbank: `BigEvents`
--

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `event`
--

CREATE TABLE `event` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `events_date` datetime NOT NULL,
  `descriiption` varchar(255) DEFAULT NULL,
  `image` varchar(255) NOT NULL,
  `capacity` int NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `address` varchar(255) NOT NULL,
  `events_url` varchar(255) NOT NULL,
  `type` enum('music','sport','movie','theater') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Daten für Tabelle `event`
--

INSERT INTO `event` (`id`, `name`, `events_date`, `descriiption`, `image`, `capacity`, `email`, `phone`, `address`, `events_url`, `type`) VALUES
(79, 'Rock Festival', '2025-12-06 16:01:38', 'Großes Open-Air Musikfestival.', 'https://cdn.pixabay.com/photo/2016/11/29/06/17/audience-1867754_1280.jpg', 50, 'info@rockfest.com', '123456789', 'Hauptstraße 12, 10115 Berlin', 'https://rockfest.com', 'music'),
(80, 'Basketball Cup', '2025-04-10 16:00:00', 'Regionaler Basketball Wettbewerb.', 'https://cdn.pixabay.com/photo/2022/04/09/15/10/basketball-7121617_1280.jpg', 1200, 'sport@cup.de', '01781234567', 'Sportallee 5, 22391 Hamburg', 'https://basketcup.de', 'sport'),
(81, 'Theater Premiere: Hamlet', '2025-02-14 18:00:00', 'Premiere des klassischen Theaterstücks.', 'https://cdn.pixabay.com/photo/2016/11/08/05/41/asia-1807558_1280.jpg', 500, 'tickets@theaterhaus.de', '0304567890', 'Bühnenstraße 7, 50667 Köln', 'https://theaterhaus.de', 'theater'),
(82, 'Jazz Night', '2025-05-02 21:00:00', 'Live Jazz Konzert mit Gästen.', 'https://cdn.pixabay.com/photo/2020/05/25/21/47/nature-5220594_1280.jpg', 250, 'jazz@event.de', '325345252', 'Rheinallee 9, 55116 Mainz', 'www.w.com', 'music'),
(83, 'Marathon Stadtlauf', '2025-09-12 09:00:00', 'Jährlicher Stadtmarathon für Profis & Hobbyläufer.', 'https://cdn.pixabay.com/photo/2021/08/28/13/34/marathon-6580967_1280.jpg', 8000, 'info@marathon.de', '01793334444', 'Startplatz 1, 20095 Hamburg', 'https://marathon.de', 'sport'),
(84, 'Kulturfilm Nacht', '2025-07-03 21:30:00', 'Internationale Kurzfilme im Kulturzentrum.', 'https://cdn.pixabay.com/photo/2019/05/19/10/40/cinema-4213751_1280.jpg', 200, 'kultur@filmnacht.de', '21321321', 'Kulturstr. 19, 70173 Stuttgart', 'https://kulturzentrum.de', 'movie'),
(85, 'Opern Gala', '2025-11-25 19:30:00', 'Große Operngala mit internationalen Stimmen.', 'https://cdn.pixabay.com/photo/2014/01/12/18/40/bathrooms-243009_1280.jpg', 900, 'opern@eventhaus.de', '03099887766', 'Opernallee 2, 01067 Dresden', 'https://operngala.de', 'theater'),
(86, 'Pop Konzert Night', '2025-08-17 20:00:00', 'Sommerkonzert mit Pop-Künstlern.', 'https://cdn.pixabay.com/photo/2017/12/04/17/48/michael-jackson-2997510_1280.jpg', 4000, 'pop@music.de', '1231245', 'Musikweg 11, 40210 Düsseldorf', 'www.pop.com', 'music'),
(87, 'Fußball Benefizspiel', '2025-10-04 15:00:00', 'Benefizspiel zugunsten lokaler Einrichtungen.', 'https://cdn.pixabay.com/photo/2014/10/14/20/24/soccer-488700_1280.jpg', 15000, 'verein@sporthilfe.de', '01511223344', 'Stadionring 3, 44137 Dortmund', 'https://sporthilfe.de', 'sport');

--
-- Indizes der exportierten Tabellen
--

--
-- Indizes für die Tabelle `event`
--
ALTER TABLE `event`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT für exportierte Tabellen
--

--
-- AUTO_INCREMENT für Tabelle `event`
--
ALTER TABLE `event`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=90;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
