-- phpMyAdmin SQL Dump
-- version 4.5.4.1
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Creato il: Mag 24, 2026 alle 16:16
-- Versione del server: 5.7.11
-- Versione PHP: 5.6.18

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `azienda_software`
--

-- --------------------------------------------------------

--
-- Struttura della tabella `assegnazione_progetti`
--

CREATE TABLE `assegnazione_progetti` (
  `id_dipendente` int(11) NOT NULL,
  `id_progetto` int(11) NOT NULL,
  `ore_settimanali` int(11) DEFAULT '40'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dump dei dati per la tabella `assegnazione_progetti`
--

INSERT INTO `assegnazione_progetti` (`id_dipendente`, `id_progetto`, `ore_settimanali`) VALUES
(2, 1, 30),
(2, 2, 10),
(3, 1, 40);

-- --------------------------------------------------------

--
-- Struttura della tabella `dipendenti`
--

CREATE TABLE `dipendenti` (
  `id_dipendente` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `cognome` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `data_assunzione` date NOT NULL,
  `stipendio` decimal(10,2) NOT NULL,
  `id_reparto` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dump dei dati per la tabella `dipendenti`
--

INSERT INTO `dipendenti` (`id_dipendente`, `nome`, `cognome`, `email`, `data_assunzione`, `stipendio`, `id_reparto`) VALUES
(1, 'Mario', 'Rossi', 'mario.rossi@azienda.it', '2022-01-15', '4500.00', 1),
(2, 'Vincenzo', 'Bianchi', 'v.bianchi@azienda.it', '2023-03-01', '2800.00', 2),
(3, 'Sergio', 'Verdi', 's.verdi@azienda.it', '2024-06-10', '2600.00', 2),
(4, 'Michele', 'Neri', 'm.neri@azienda.it', '2025-02-20', '1900.00', 3);

-- --------------------------------------------------------

--
-- Struttura della tabella `progetti`
--

CREATE TABLE `progetti` (
  `id_progetto` int(11) NOT NULL,
  `nome_progetto` varchar(100) NOT NULL,
  `linguaggio_principale` varchar(50) DEFAULT NULL,
  `data_inizio` date NOT NULL,
  `data_consegna` date DEFAULT NULL,
  `budget` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dump dei dati per la tabella `progetti`
--

INSERT INTO `progetti` (`id_progetto`, `nome_progetto`, `linguaggio_principale`, `data_inizio`, `data_consegna`, `budget`) VALUES
(1, 'Piattaforma E-Commerce Cloud', 'Java', '2025-01-10', '2026-08-30', '75000.00'),
(2, 'Applicazione Mobile IoT', 'C++', '2025-11-01', NULL, '43000.00'),
(3, 'Sito Web Aziendale Restyling', 'PHP', '2026-02-15', '2026-05-20', '12000.00');

-- --------------------------------------------------------

--
-- Struttura della tabella `reparti`
--

CREATE TABLE `reparti` (
  `id_reparto` int(11) NOT NULL,
  `nome_reparto` varchar(50) NOT NULL,
  `locazione` varchar(50) DEFAULT 'Sede Centrale'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dump dei dati per la tabella `reparti`
--

INSERT INTO `reparti` (`id_reparto`, `nome_reparto`, `locazione`) VALUES
(1, 'Direzione', 'Ufficio Nord'),
(2, 'Sviluppo Software', 'Open Space Ovest'),
(3, 'Magazzino e Logistica', 'Padiglione Est');

--
-- Indici per le tabelle scaricate
--

--
-- Indici per le tabelle `assegnazione_progetti`
--
ALTER TABLE `assegnazione_progetti`
  ADD PRIMARY KEY (`id_dipendente`,`id_progetto`),
  ADD KEY `id_progetto` (`id_progetto`);

--
-- Indici per le tabelle `dipendenti`
--
ALTER TABLE `dipendenti`
  ADD PRIMARY KEY (`id_dipendente`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `id_reparto` (`id_reparto`);

--
-- Indici per le tabelle `progetti`
--
ALTER TABLE `progetti`
  ADD PRIMARY KEY (`id_progetto`),
  ADD UNIQUE KEY `nome_progetto` (`nome_progetto`);

--
-- Indici per le tabelle `reparti`
--
ALTER TABLE `reparti`
  ADD PRIMARY KEY (`id_reparto`),
  ADD UNIQUE KEY `nome_reparto` (`nome_reparto`);

--
-- AUTO_INCREMENT per le tabelle scaricate
--

--
-- AUTO_INCREMENT per la tabella `dipendenti`
--
ALTER TABLE `dipendenti`
  MODIFY `id_dipendente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT per la tabella `progetti`
--
ALTER TABLE `progetti`
  MODIFY `id_progetto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
--
-- AUTO_INCREMENT per la tabella `reparti`
--
ALTER TABLE `reparti`
  MODIFY `id_reparto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
--
-- Limiti per le tabelle scaricate
--

--
-- Limiti per la tabella `assegnazione_progetti`
--
ALTER TABLE `assegnazione_progetti`
  ADD CONSTRAINT `assegnazione_progetti_ibfk_1` FOREIGN KEY (`id_dipendente`) REFERENCES `dipendenti` (`id_dipendente`) ON DELETE CASCADE,
  ADD CONSTRAINT `assegnazione_progetti_ibfk_2` FOREIGN KEY (`id_progetto`) REFERENCES `progetti` (`id_progetto`) ON DELETE CASCADE;

--
-- Limiti per la tabella `dipendenti`
--
ALTER TABLE `dipendenti`
  ADD CONSTRAINT `dipendenti_ibfk_1` FOREIGN KEY (`id_reparto`) REFERENCES `reparti` (`id_reparto`) ON DELETE SET NULL ON UPDATE CASCADE;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
