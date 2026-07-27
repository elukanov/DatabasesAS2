-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: historicalstemdatabase_final
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `country`
--

DROP TABLE IF EXISTS `country`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `country` (
  `CountryID` int NOT NULL AUTO_INCREMENT,
  `CountryName` varchar(100) NOT NULL,
  PRIMARY KEY (`CountryID`),
  UNIQUE KEY `CountryName` (`CountryName`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `country`
--

LOCK TABLES `country` WRITE;
/*!40000 ALTER TABLE `country` DISABLE KEYS */;
INSERT INTO `country` VALUES (1,'Britain'),(2,'Egypt'),(3,'France'),(4,'Germany'),(12,'Iran'),(5,'Italy'),(6,'Japan'),(7,'Poland'),(8,'Russia'),(9,'Serbia'),(10,'Sweden'),(11,'USA');
/*!40000 ALTER TABLE `country` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event`
--

DROP TABLE IF EXISTS `event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event` (
  `EventID` int NOT NULL AUTO_INCREMENT,
  `EventName` varchar(200) NOT NULL,
  `EventDate` date NOT NULL,
  `Description` text,
  `RequiresTicket` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`EventID`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event`
--

LOCK TABLES `event` WRITE;
/*!40000 ALTER TABLE `event` DISABLE KEYS */;
INSERT INTO `event` VALUES (1,'Women in STEM: Pioneers of Mathematics','2026-09-15','A lecture exploring the contributions of pioneering women mathematicians.',1),(2,'Women Who Changed Computing','2026-10-10','An event celebrating influential women who shaped the development of computing.',1),(3,'Discovering the Secrets of DNA','2026-11-05','A lecture exploring the scientific discoveries surrounding DNA and molecular biology.',1),(4,'The History of Women in Science','2026-12-01','A special event celebrating the achievements of women in STEM throughout history.',0);
/*!40000 ALTER TABLE `event` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eventroom`
--

DROP TABLE IF EXISTS `eventroom`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eventroom` (
  `EventID` int NOT NULL,
  `RoomID` int NOT NULL,
  PRIMARY KEY (`EventID`,`RoomID`),
  KEY `IX_EventRoom_RoomID` (`RoomID`),
  CONSTRAINT `FK_EventRoom_Event` FOREIGN KEY (`EventID`) REFERENCES `event` (`EventID`),
  CONSTRAINT `FK_EventRoom_Room` FOREIGN KEY (`RoomID`) REFERENCES `room` (`RoomID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eventroom`
--

LOCK TABLES `eventroom` WRITE;
/*!40000 ALTER TABLE `eventroom` DISABLE KEYS */;
INSERT INTO `eventroom` VALUES (1,1),(2,2),(3,3),(4,4);
/*!40000 ALTER TABLE `eventroom` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eventspeaker`
--

DROP TABLE IF EXISTS `eventspeaker`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eventspeaker` (
  `EventID` int NOT NULL,
  `HistoricalFigureID` int NOT NULL,
  PRIMARY KEY (`EventID`,`HistoricalFigureID`),
  KEY `IX_EventSpeaker_HistoricalFigureID` (`HistoricalFigureID`),
  CONSTRAINT `FK_EventSpeaker_Event` FOREIGN KEY (`EventID`) REFERENCES `event` (`EventID`),
  CONSTRAINT `FK_EventSpeaker_Figure` FOREIGN KEY (`HistoricalFigureID`) REFERENCES `historicalfigure` (`HistoricalFigureID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eventspeaker`
--

LOCK TABLES `eventspeaker` WRITE;
/*!40000 ALTER TABLE `eventspeaker` DISABLE KEYS */;
INSERT INTO `eventspeaker` VALUES (2,1),(1,2),(3,3),(4,4),(3,5),(1,14),(2,15),(3,16),(2,21),(1,25);
/*!40000 ALTER TABLE `eventspeaker` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eventtopic`
--

DROP TABLE IF EXISTS `eventtopic`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eventtopic` (
  `EventID` int NOT NULL,
  `HistoricalFigureID` int NOT NULL,
  PRIMARY KEY (`EventID`,`HistoricalFigureID`),
  KEY `IX_EventTopic_HistoricalFigureID` (`HistoricalFigureID`),
  CONSTRAINT `FK_EventTopic_Event` FOREIGN KEY (`EventID`) REFERENCES `event` (`EventID`),
  CONSTRAINT `FK_EventTopic_Figure` FOREIGN KEY (`HistoricalFigureID`) REFERENCES `historicalfigure` (`HistoricalFigureID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eventtopic`
--

LOCK TABLES `eventtopic` WRITE;
/*!40000 ALTER TABLE `eventtopic` DISABLE KEYS */;
INSERT INTO `eventtopic` VALUES (2,1),(1,2),(3,3),(4,4),(3,5),(4,6),(4,7),(1,14),(2,15),(3,16),(4,19),(4,20),(2,21),(1,25);
/*!40000 ALTER TABLE `eventtopic` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `historicalfigure`
--

DROP TABLE IF EXISTS `historicalfigure`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historicalfigure` (
  `HistoricalFigureID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(150) NOT NULL,
  `BirthYear` int NOT NULL,
  `DeathYear` int DEFAULT NULL,
  `CountryID` int NOT NULL,
  `Biography` text,
  PRIMARY KEY (`HistoricalFigureID`),
  KEY `IX_HistoricalFigure_CountryID` (`CountryID`),
  CONSTRAINT `FK_HistoricalFigure_Country` FOREIGN KEY (`CountryID`) REFERENCES `country` (`CountryID`),
  CONSTRAINT `CK_HistoricalFigure_Years` CHECK (((`DeathYear` is null) or (`DeathYear` >= `BirthYear`)))
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historicalfigure`
--

LOCK TABLES `historicalfigure` WRITE;
/*!40000 ALTER TABLE `historicalfigure` DISABLE KEYS */;
INSERT INTO `historicalfigure` VALUES (1,'Augusta Ada King (Lovelace)',1815,1852,1,'Augusta Ada King, Countess of Lovelace, was a British mathematician and computer scientist accredited with the first published computer algorithm. She also suggested that it would be possible for computers to do more than simple calculations, perhaps even write music.'),(2,'Mary Cartwright',1900,1998,1,'In 1936 Mary Cartwright became Director of Studies in Mathematics at Girton College, Cambridge. Working with Littlewood, she found solutions to problems involving differential equations that emerged when modelling radio and RADAR signals. These observations would later contribute to Chaos Theory. She was the first woman to receive the Sylvester Medal, to serve on the Council of the Royal Society, to be President of the Mathematical Association, and to be President of the London Mathematical Society.'),(3,'Rosalind Franklin',1920,1958,1,'Rosalind Franklin graduated from the University of Cambridge with a degree in Natural Sciences. In 1942 she worked for The British Coal Utilisation Research Association (BCURA), where she discovered the link between the molecular structure of various types of coal and their physical properties. She was later awarded a PhD from Cambridge for this work. Her work on coal included refining X-ray crystallography techniques that she later applied to DNA, identifying two types of DNA and noting the helix-like structure of one of them in 1951.'),(4,'Hertha Ayrton',1854,1923,1,'In 1899 Hertha Ayrton became the first woman to present her own paper in front of the Institution of Electrical Engineers (IEE) on the interaction of oxygen and carbon rods in arc lighting, shortly after becoming the first female member of the IEE. In 1901 the Royal Society refused to let her read her follow-up paper The Mechanism of the Electric Arc, instead being presented by John Perry. Similarly, in Cambridge she passed the Mathematical Tripos exam but was not allowed to be awarded a degree because she was a woman.'),(5,'Dorothy Hodgkin',1910,1994,1,'Dorothy Hodgkin was the third woman to win a Nobel Prize in Chemistry for her determinations by X-ray techniques of the structures of important biochemical substances. She confirmed the structure of penicillin and discovered the structures of Vitamin B12 and insulin. She was a Fellow of the Royal Society and President of the International Union of Crystallography.'),(6,'Hypatia Alexandria',360,415,2,'Hypatia is the earliest female mathematician whose life is reasonably well documented. She was born between 350 and 370 AD and lived her life in Hellenised Egypt. She was regarded as the leading mathematician and astronomer in the known world during her lifetime and taught many leading philosophers and mathematicians in the Greek Empire. She continued her father\'s work in preserving older Greek science texts and updating many of them by correcting mathematical models. She is also the last attested member of the Alexandrian Museum.'),(7,'Émilie du Châtelet',1706,1749,3,'Known as much for her philosophy as for her science, Émilie du Châtelet was one of the key figures in the French Enlightenment. She was widely known for her translation into French of Isaac Newton\'s Principia. Her commentary included the notion of conservation of energy derived from the principles of mechanics Newton set forth. She advocated that energy was distinct from momentum and established the basis for kinetic energy.'),(8,'Marie-Sophie Germain',1776,1831,3,'Marie-Sophie Germain was a French mathematician. She began a correspondence with Adrien-Marie Legendre under the male pseudonym M Le Blanc, fearful of society\'s attitude towards female scientists. Legendre was impressed with her work and became her mentor. She later corresponded with Carl Friedrich Gauss, again under a male pseudonym. Marie-Sophie made significant contributions to number theory, Fermat\'s Last Theorem and elasticity theory.'),(9,'Irène Joliot-Curie',1897,1956,3,'Irène Joliot-Curie, daughter of Marie Curie, won the Nobel Prize in Chemistry for the discovery of artificial radioactivity. Alongside her husband, she identified the positron and neutron, discovered an accurate measurement of the neutron mass, and pioneered work into nuclear fission. She worked on France\'s first nuclear reactor.'),(10,'Yvonne Choquet-Bruhat',1923,NULL,3,'Yvonne Choquet-Bruhat was a French mathematician and physicist. She worked with Albert Einstein and proved the local existence and uniqueness of the vacuum Einstein equations, which began the field of study in dynamics in General Relativity. She showed that there were solutions to the Yang-Mills, Higgs, and Spinor Field Equations in 3+1 dimensions and pioneered work on supergravity.'),(11,'Emmy Noether',1882,1935,4,'Described as the most significant creative mathematical genius thus far produced by Albert Einstein, Emmy Noether was a mathematician whose work showing how laws of conservation were derived from laws of symmetry solved a problem with Einstein\'s mathematics in the theory of relativity. She created theoretical groundwork for the Standard Model of Particle Physics.'),(12,'Ida Noddack',1896,1978,4,'Nominated three times for a Nobel Prize in Chemistry for the discovery of rhenium and masurium, Ida Noddack was a German physicist and chemist. Her work investigating and refuting Enrico Fermi\'s chemical proofs in 1934 instead proposed that elements could break down into non-neighbouring elements. Her hypothesis was later supported by research leading to the discovery of nuclear fission.'),(13,'Maria Goeppert Mayer',1906,1972,4,'Maria Goeppert Mayer was a German theoretical physicist who worked on the Manhattan Project with Edward Teller. Her doctoral work looked at the possibility of two-photon absorption by atoms. She was awarded a Nobel Prize in Physics for her model of the structure of nuclear shells, a prize she shared with Johannes Hans Daniel Jensen and Eugene Wigner.'),(14,'Maria Gaetana Agnesi',1718,1799,4,'Maria Agnesi was the first woman to publish an original mathematics book in her own name and the first woman appointed as a mathematics professor at a university in 1750. Her book Analytical Institutions for the Use of Italian Youth was regarded as an important introduction to Euler and covered differential and integral calculus.'),(15,'Fumiko Yonezawa',1938,2019,6,'Fumiko Yonezawa was a Japanese theoretical physicist. She created computer visualisations of the amorphous structures of semiconductors and liquid metals. In 1996 she became the first female President of the Physical Society of Japan and was awarded the Saruhashi Prize and a L\'Oréal-UNESCO Award for Women in Science.'),(16,'Marie Skłodowska Curie',1867,1934,7,'Marie Curie was the first woman to win a Nobel Prize and one of only four people to win two Nobel Prizes. Born in Poland, Marie moved to Paris for an undergraduate degree in physics, chemistry and mathematics, later completing a PhD. Marie established the foundation for the modern theory of radioactivity. She discovered two new elements, radium and polonium, and pioneered work into radiotherapy for cancer.'),(17,'Julia Lermontova',1846,1919,8,'Julia Lermontova was a Russian chemist. She is known as the first Russian female doctor in chemistry and the third woman to have been given a doctorate in Europe. She studied at the Universities of Heidelberg and Berlin before receiving her doctorate from the University of Göttingen in 1874. She was inducted into the Russian Chemical Society in 1875. Her research included work on 2-methyl-2-butenoic acid and petroleum research.'),(18,'Mileva Marić',1875,1948,9,'Mileva Marić Einstein was a Serbian physicist, mathematician and first wife of Albert Einstein. She attended Zurich Polytechnic alongside her future husband but was denied her diploma. She is the subject of ongoing debate regarding how much she worked with Einstein during 1905 and how much she supported his work during their marriage.'),(19,'Sophia Brahe',1559,1643,10,'Sophia Brahe was a Danish noblewoman and horticulturalist with knowledge of astronomy, chemistry and medicine. She assisted her brother Tycho Brahe with his astronomical observations. Their work provided highly accurate measurements of planetary positions before the invention of the telescope. Sophia\'s work contributed to data that was later passed to Johannes Kepler and helped lay groundwork for Isaac Newton.'),(20,'Maria Christina Bruhn',1732,1808,10,'In 1773 Maria Christina Bruhn entered a competition commissioned by the Swedish Army and King Gustav III to create moisture- and fire-proof storage canisters for artillery shells. She continued testing canisters with the Swedish Cadet Force until 1780. In 1786 the Swedish College of War awarded her the prize and recognition for inventing safe canisters.'),(21,'Grace Hopper',1906,1992,11,'Grace Hopper was an American computer scientist and United States Navy rear admiral. One of the first programmers of the Harvard Mark I computer, she was a pioneer of computer programming and invented one of the first linkers. She popularised the idea of machine-independent programming languages, which led to the development of COBOL. Hopper earned a PhD in mathematics from Yale University and was a professor of mathematics at Vassar College.'),(22,'Stephanie Kwolek',1923,2014,11,'Stephanie Kwolek worked for DuPont between 1946 and 1986, where she discovered the first synthetic fibre of exceptional strength and stiffness named poly-paraphenylene terephthalamide, more commonly known as Kevlar. She became the first woman to win the Lavoisier Medal and received awards from the American Institute of Chemists and the American Chemical Society.'),(23,'Katherine Johnson',1918,2020,11,'Katherine Johnson was an American mathematician whose calculations of orbital mechanics as a NASA employee were critical to the success of the first and subsequent U.S. crewed spaceflights. She was involved in the Mercury project and calculated rendezvous paths for the Apollo Lunar Module and command module for the moon landings. She worked for NASA from 1953 to 1986.'),(24,'Mary Jackson',1921,1944,11,'Mary Jackson was an American mathematician and aerospace engineer at the National Advisory Committee for Aeronautics, which in 1958 was succeeded by the National Aeronautics and Space Administration. Jackson worked as an engineer in several NASA divisions and was a named author on technical papers for NACA and NASA. Her work on aircraft aerodynamics improved the performance of US planes and assisted in the design of US spacecraft.'),(25,'Sofya Kovalevskaya',1850,1891,8,'Sofya Kovalevskaya was the first woman to gain a modern doctorate, with her dissertation covering partial differential equations, the dynamics of Saturn\'s rings and elliptic integrals. She provided results for local existence and uniqueness for analytic partial differential equations associated with Cauchy initial value problems, now known as the Cauchy-Kovalevskaya theorem. In 1889 she was appointed as a full professor, the first woman to hold such a position.'),(26,'Maryam Mirzakhani',1977,2017,12,'In 2014, Maryam Mirzakhani became the first woman and first Iranian to win the Fields Medal, an award given to leading mathematicians under 40. The committee cited her work on the dynamics and geometry of Riemann surfaces and their moduli spaces. She was also the first Iranian woman to receive a gold medal in the International Mathematical Olympiad.');
/*!40000 ALTER TABLE `historicalfigure` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `historicalfigurefield`
--

DROP TABLE IF EXISTS `historicalfigurefield`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historicalfigurefield` (
  `HistoricalFigureID` int NOT NULL,
  `ResearchFieldID` int NOT NULL,
  PRIMARY KEY (`HistoricalFigureID`,`ResearchFieldID`),
  KEY `IX_HistoricalFigureField_ResearchFieldID` (`ResearchFieldID`),
  CONSTRAINT `FK_HistoricalFigureField_Field` FOREIGN KEY (`ResearchFieldID`) REFERENCES `researchfield` (`ResearchFieldID`),
  CONSTRAINT `FK_HistoricalFigureField_Figure` FOREIGN KEY (`HistoricalFigureID`) REFERENCES `historicalfigure` (`HistoricalFigureID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historicalfigurefield`
--

LOCK TABLES `historicalfigurefield` WRITE;
/*!40000 ALTER TABLE `historicalfigurefield` DISABLE KEYS */;
INSERT INTO `historicalfigurefield` VALUES (1,1),(2,1),(4,1),(6,1),(7,1),(8,1),(10,1),(11,1),(14,1),(18,1),(23,1),(24,1),(25,1),(26,1),(1,2),(15,2),(21,2),(3,3),(5,3),(3,4),(4,4),(7,4),(8,4),(9,4),(10,4),(11,4),(12,4),(13,4),(15,4),(16,4),(18,4),(4,5),(24,5),(5,6),(9,6),(12,6),(16,6),(17,6),(19,6),(20,6),(22,6),(6,7),(19,7),(19,8);
/*!40000 ALTER TABLE `historicalfigurefield` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `historicalfigureorganisation`
--

DROP TABLE IF EXISTS `historicalfigureorganisation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historicalfigureorganisation` (
  `HistoricalFigureID` int NOT NULL,
  `OrganisationID` int NOT NULL,
  `RelationshipType` varchar(100) NOT NULL,
  PRIMARY KEY (`HistoricalFigureID`,`OrganisationID`),
  KEY `IX_HistoricalFigureOrganisation_OrganisationID` (`OrganisationID`),
  CONSTRAINT `FK_HistoricalFigureOrganisation_Figure` FOREIGN KEY (`HistoricalFigureID`) REFERENCES `historicalfigure` (`HistoricalFigureID`),
  CONSTRAINT `FK_HistoricalFigureOrganisation_Organisation` FOREIGN KEY (`OrganisationID`) REFERENCES `organisation` (`OrganisationID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historicalfigureorganisation`
--

LOCK TABLES `historicalfigureorganisation` WRITE;
/*!40000 ALTER TABLE `historicalfigureorganisation` DISABLE KEYS */;
INSERT INTO `historicalfigureorganisation` VALUES (3,1,'Worked For'),(3,4,'Studied At'),(4,2,'Member Of'),(4,3,'Associated With'),(4,4,'Studied At'),(5,3,'Fellow Of'),(6,13,'Member Of'),(17,10,'Studied At'),(17,11,'Member Of'),(18,12,'Studied At'),(20,14,'Reported Work To'),(20,15,'Worked With'),(20,16,'Received Recognition From'),(21,8,'Studied At'),(21,9,'Professor At'),(22,5,'Worked For'),(23,6,'Worked For'),(24,6,'Worked For'),(24,7,'Worked For');
/*!40000 ALTER TABLE `historicalfigureorganisation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `historicalfigurerelationship`
--

DROP TABLE IF EXISTS `historicalfigurerelationship`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historicalfigurerelationship` (
  `RelationshipID` int NOT NULL AUTO_INCREMENT,
  `HistoricalFigureID` int NOT NULL,
  `PersonID` int NOT NULL,
  `RelationshipType` varchar(100) NOT NULL,
  PRIMARY KEY (`RelationshipID`),
  UNIQUE KEY `UQ_HistoricalFigureRelationship` (`HistoricalFigureID`,`PersonID`,`RelationshipType`),
  KEY `FK_HistoricalFigureRelationship_Person` (`PersonID`),
  CONSTRAINT `FK_HistoricalFigureRelationship_Figure` FOREIGN KEY (`HistoricalFigureID`) REFERENCES `historicalfigure` (`HistoricalFigureID`),
  CONSTRAINT `FK_HistoricalFigureRelationship_Person` FOREIGN KEY (`PersonID`) REFERENCES `person` (`PersonID`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historicalfigurerelationship`
--

LOCK TABLES `historicalfigurerelationship` WRITE;
/*!40000 ALTER TABLE `historicalfigurerelationship` DISABLE KEYS */;
INSERT INTO `historicalfigurerelationship` VALUES (1,2,6,'Worked With'),(2,4,5,'Associated With'),(3,7,2,'Worked On Theories Of'),(4,8,3,'Worked With'),(5,8,4,'Corresponded With'),(6,9,9,'Worked With'),(7,12,7,'Challenged Work Of'),(8,12,8,'Research Influenced By'),(9,12,10,'Research Influenced By'),(10,12,11,'Research Influenced By'),(11,12,12,'Research Influenced By'),(12,13,13,'Worked With'),(13,13,14,'Shared Nobel Prize With'),(14,13,15,'Shared Nobel Prize With'),(15,16,16,'Worked With'),(16,16,17,'Worked With'),(17,18,1,'Worked With'),(18,19,18,'Worked With');
/*!40000 ALTER TABLE `historicalfigurerelationship` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `organisation`
--

DROP TABLE IF EXISTS `organisation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `organisation` (
  `OrganisationID` int NOT NULL AUTO_INCREMENT,
  `OrganisationName` varchar(200) NOT NULL,
  PRIMARY KEY (`OrganisationID`),
  UNIQUE KEY `OrganisationName` (`OrganisationName`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `organisation`
--

LOCK TABLES `organisation` WRITE;
/*!40000 ALTER TABLE `organisation` DISABLE KEYS */;
INSERT INTO `organisation` VALUES (13,'Alexandrian Museum'),(5,'DuPont'),(2,'Institution of Electrical Engineers (IEE)'),(7,'National Advisory Committee for Aeronautics (NACA)'),(6,'National Aeronautics and Space Administration (NASA)'),(3,'Royal Society'),(14,'Royal Swedish Academy of Sciences (KVA)'),(11,'Russian Chemical Society'),(15,'Swedish Cadet Force'),(16,'Swedish College of War'),(1,'The British Coal Utilisation Research Association (BCURA)'),(4,'University of Cambridge'),(10,'University of Göttingen'),(9,'Vassar College'),(8,'Yale University'),(12,'Zurich Polytechnic');
/*!40000 ALTER TABLE `organisation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `person`
--

DROP TABLE IF EXISTS `person`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `person` (
  `PersonID` int NOT NULL AUTO_INCREMENT,
  `PersonName` varchar(150) NOT NULL,
  PRIMARY KEY (`PersonID`),
  UNIQUE KEY `PersonName` (`PersonName`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `person`
--

LOCK TABLES `person` WRITE;
/*!40000 ALTER TABLE `person` DISABLE KEYS */;
INSERT INTO `person` VALUES (3,'Adrien-Marie Legendre'),(1,'Albert Einstein'),(4,'Carl Friedrich Gauss'),(13,'Edward Teller'),(7,'Enrico Fermi'),(15,'Eugene Wigner'),(9,'Frédéric Joliot-Curie'),(12,'Fritz Strassmann'),(17,'Henri Becquerel'),(8,'Irène Joliot-Curie'),(2,'Isaac Newton'),(6,'J. E. Littlewood'),(14,'Johannes Hans Daniel Jensen'),(5,'John Perry'),(11,'Otto Hahn'),(10,'Pavle Savić'),(16,'Pierre Curie'),(18,'Tycho Brahe');
/*!40000 ALTER TABLE `person` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `researchfield`
--

DROP TABLE IF EXISTS `researchfield`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `researchfield` (
  `ResearchFieldID` int NOT NULL AUTO_INCREMENT,
  `FieldName` varchar(100) NOT NULL,
  PRIMARY KEY (`ResearchFieldID`),
  UNIQUE KEY `FieldName` (`FieldName`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `researchfield`
--

LOCK TABLES `researchfield` WRITE;
/*!40000 ALTER TABLE `researchfield` DISABLE KEYS */;
INSERT INTO `researchfield` VALUES (7,'Astronomy'),(3,'Biology'),(6,'Chemistry'),(2,'Computing'),(5,'Engineering'),(1,'Mathematics'),(8,'Medicine'),(4,'Physics');
/*!40000 ALTER TABLE `researchfield` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room`
--

DROP TABLE IF EXISTS `room`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room` (
  `RoomID` int NOT NULL AUTO_INCREMENT,
  `RoomName` varchar(100) NOT NULL,
  `RoomType` varchar(20) NOT NULL,
  PRIMARY KEY (`RoomID`),
  UNIQUE KEY `RoomName` (`RoomName`),
  CONSTRAINT `CK_Room_RoomType` CHECK ((`RoomType` in (_utf8mb4'Lecture',_utf8mb4'Event')))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room`
--

LOCK TABLES `room` WRITE;
/*!40000 ALTER TABLE `room` DISABLE KEYS */;
INSERT INTO `room` VALUES (1,'Main Lecture Hall','Lecture'),(2,'Science Auditorium','Lecture'),(3,'STEM Exhibition Room','Event'),(4,'Historical Science Room','Event');
/*!40000 ALTER TABLE `room` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ticket`
--

DROP TABLE IF EXISTS `ticket`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket` (
  `TicketID` int NOT NULL AUTO_INCREMENT,
  `EventID` int NOT NULL,
  `TicketPrice` decimal(10,2) NOT NULL,
  `TicketType` varchar(50) NOT NULL,
  `IsAvailable` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`TicketID`),
  KEY `IX_Ticket_EventID` (`EventID`),
  CONSTRAINT `FK_Ticket_Event` FOREIGN KEY (`EventID`) REFERENCES `event` (`EventID`),
  CONSTRAINT `CK_Ticket_Price` CHECK ((`TicketPrice` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ticket`
--

LOCK TABLES `ticket` WRITE;
/*!40000 ALTER TABLE `ticket` DISABLE KEYS */;
INSERT INTO `ticket` VALUES (1,1,15.00,'Standard',1),(2,1,10.00,'Student',1),(3,2,20.00,'Standard',1),(4,2,12.00,'Student',1),(5,3,18.00,'Standard',1),(6,3,10.00,'Student',1),(7,3,0.00,'Under 12',1);
/*!40000 ALTER TABLE `ticket` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-27  1:46:21
