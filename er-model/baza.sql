-- --------------------------------------------------------
-- Strežnik:                     127.0.0.1
-- Verzija strežnika:            10.4.32-MariaDB - mariadb.org binary distribution
-- Operacijski sistem strežnika: Win64
-- HeidiSQL Različica:           12.12.0.7122
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for izposoja_kolesa
DROP DATABASE IF EXISTS `izposoja_kolesa`;
CREATE DATABASE IF NOT EXISTS `izposoja_kolesa` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `izposoja_kolesa`;

-- Dumping structure for tabela izposoja_kolesa.izposoja
DROP TABLE IF EXISTS `izposoja`;
CREATE TABLE IF NOT EXISTS `izposoja` (
  `ID` int(11) NOT NULL,
  `DatumUraOd` datetime DEFAULT NULL,
  `DatumUraDo` datetime DEFAULT NULL,
  `KoloID` int(11) DEFAULT NULL,
  `ZaposleniID` int(11) DEFAULT NULL,
  `StrankaID` int(11) DEFAULT NULL,
  `CenaNaDan` double DEFAULT NULL,
  `CenaNaUro` double DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `FK_izposoja_zaposleni` (`ZaposleniID`),
  KEY `FK_izposoja_kolo` (`KoloID`),
  KEY `FK_izposoja_stranka` (`StrankaID`),
  CONSTRAINT `FK_izposoja_kolo` FOREIGN KEY (`KoloID`) REFERENCES `kolo` (`ID`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `FK_izposoja_stranka` FOREIGN KEY (`StrankaID`) REFERENCES `stranka` (`ID`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `FK_izposoja_zaposleni` FOREIGN KEY (`ZaposleniID`) REFERENCES `zaposleni` (`ID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table izposoja_kolesa.izposoja: ~0 rows (približno)

-- Dumping structure for tabela izposoja_kolesa.kolo
DROP TABLE IF EXISTS `kolo`;
CREATE TABLE IF NOT EXISTS `kolo` (
  `ID` int(11) NOT NULL,
  `Model` varchar(50) DEFAULT NULL,
  `SpolID` int(11) DEFAULT NULL,
  `VelikostID` int(11) DEFAULT NULL,
  `VrstaID` int(11) DEFAULT NULL,
  `ZnamkaID` int(11) DEFAULT NULL,
  `CenaNaDan` double DEFAULT NULL,
  `CenaNaUro` double DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `FK_kolo_spol` (`SpolID`),
  KEY `FK_kolo_velikost` (`VelikostID`),
  KEY `FK_kolo_vrsta` (`VrstaID`),
  KEY `FK_kolo_znamka` (`ZnamkaID`),
  CONSTRAINT `FK_kolo_spol` FOREIGN KEY (`SpolID`) REFERENCES `spol` (`ID`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `FK_kolo_velikost` FOREIGN KEY (`VelikostID`) REFERENCES `velikost` (`ID`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `FK_kolo_vrsta` FOREIGN KEY (`VrstaID`) REFERENCES `vrsta` (`ID`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `FK_kolo_znamka` FOREIGN KEY (`ZnamkaID`) REFERENCES `znamka` (`ID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table izposoja_kolesa.kolo: ~0 rows (približno)

-- Dumping structure for tabela izposoja_kolesa.spol
DROP TABLE IF EXISTS `spol`;
CREATE TABLE IF NOT EXISTS `spol` (
  `ID` int(11) NOT NULL,
  `Naziv` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table izposoja_kolesa.spol: ~0 rows (približno)

-- Dumping structure for tabela izposoja_kolesa.stranka
DROP TABLE IF EXISTS `stranka`;
CREATE TABLE IF NOT EXISTS `stranka` (
  `ID` int(11) NOT NULL,
  `Ime` varchar(50) DEFAULT NULL,
  `Priimek` varchar(50) DEFAULT NULL,
  `Kontakt` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table izposoja_kolesa.stranka: ~0 rows (približno)

-- Dumping structure for tabela izposoja_kolesa.velikost
DROP TABLE IF EXISTS `velikost`;
CREATE TABLE IF NOT EXISTS `velikost` (
  `ID` int(11) NOT NULL,
  `Naziv` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table izposoja_kolesa.velikost: ~0 rows (približno)

-- Dumping structure for tabela izposoja_kolesa.vrsta
DROP TABLE IF EXISTS `vrsta`;
CREATE TABLE IF NOT EXISTS `vrsta` (
  `ID` int(11) NOT NULL,
  `Naziv` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table izposoja_kolesa.vrsta: ~0 rows (približno)

-- Dumping structure for tabela izposoja_kolesa.zaposleni
DROP TABLE IF EXISTS `zaposleni`;
CREATE TABLE IF NOT EXISTS `zaposleni` (
  `ID` int(11) NOT NULL,
  `Ime` varchar(50) DEFAULT NULL,
  `Priimek` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table izposoja_kolesa.zaposleni: ~0 rows (približno)

-- Dumping structure for tabela izposoja_kolesa.znamka
DROP TABLE IF EXISTS `znamka`;
CREATE TABLE IF NOT EXISTS `znamka` (
  `ID` int(11) NOT NULL,
  `Naziv` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table izposoja_kolesa.znamka: ~0 rows (približno)

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
