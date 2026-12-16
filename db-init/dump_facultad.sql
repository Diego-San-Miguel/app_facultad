/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-13.0.2-MariaDB, for Linux (x86_64)
--
-- Host: 195.183.0.206    Database: Facultad2
-- ------------------------------------------------------
-- Server version	13.0.2-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Current Database: `Facultad2`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `Facultad2` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;

USE `Facultad2`;

--
-- Table structure for table `asignatura`
--

DROP TABLE IF EXISTS `asignatura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `asignatura` (
  `nombre` varchar(255) NOT NULL,
  `cuatrimestre` enum('1','2') DEFAULT NULL,
  `creditos` int(11) NOT NULL,
  `caracter` enum('obligatoria','optativa') DEFAULT NULL,
  `idAsignatura` char(5) NOT NULL,
  `curso` int(11) NOT NULL,
  `coordinador` varchar(5) NOT NULL,
  PRIMARY KEY (`idAsignatura`),
  KEY `curso` (`curso`),
  KEY `coordinador` (`coordinador`),
  CONSTRAINT `1` FOREIGN KEY (`curso`) REFERENCES `curso` (`idCurso`),
  CONSTRAINT `2` FOREIGN KEY (`coordinador`) REFERENCES `profesor` (`idProfesor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asignatura`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `asignatura` WRITE;
/*!40000 ALTER TABLE `asignatura` DISABLE KEYS */;
INSERT INTO `asignatura` VALUES
('Algebra lineal','2',6,'obligatoria','AS001',1,'PR001'),
('Análisis exploratorio de datos','1',6,'obligatoria','AS002',1,'PR002'),
('Análisis matemático','1',6,'obligatoria','AS003',1,'PR003'),
('Fundamentos de computadores y sistemas operativos','2',6,'obligatoria','AS004',1,'PR004'),
('Fundamentos de organización de empresas','1',6,'obligatoria','AS005',1,'PR005'),
('Fundamentos de programación','1',6,'obligatoria','AS006',1,'PR004'),
('Matemáticas discretas','1',6,'obligatoria','AS007',1,'PR003'),
('Modelos estadísticos para la toma de decisiones I','2',6,'obligatoria','AS008',1,'PR008'),
('Programación','2',6,'obligatoria','AS009',1,'PR004'),
('Proyecto I. Comprensión parcial de datos y lenguajes formales','1',8,'obligatoria','AS010',1,'PR001'),
('Adquisición y transmisión de datos','1',6,'obligatoria','AS011',2,'PR004'),
('Bases de datos','1',6,'obligatoria','AS012',2,'PR002'),
('Comportamiento económico y social','1',6,'obligatoria','AS013',2,'PR006'),
('Estructuras de datos','1',6,'obligatoria','AS014',2,'PR002'),
('Gestión de datos','2',6,'obligatoria','AS015',2,'PR002'),
('Modelado discreto y teoría de la información','2',6,'obligatoria','AS016',2,'PR007'),
('Modelos descriptivos y predictivos I','2',6,'obligatoria','AS017',2,'PR008'),
('Modelos estadísticos para la toma de decisiones II','1',6,'obligatoria','AS018',2,'PR008'),
('Proyecto II. Integración y preparación de datos','2',6,'obligatoria','AS019',2,'PR009'),
('Seguridad de los datos','2',6,'obligatoria','AS020',2,'PR004'),
('Algorítmica','2',6,'obligatoria','AS021',3,'PR001'),
('Economía digital','1',6,'obligatoria','AS022',3,'PR006'),
('Evaluación','2',6,'obligatoria','AS023',3,'PR007'),
('Infraestrutura para el procesamiento de datos','1',6,'obligatoria','AS024',3,'PR009'),
('Lenguaje natural y recuperación de la información','2',6,'obligatoria','AS025',3,'PR009'),
('Modelado y simulación continuos','2',6,'obligatoria','AS026',3,'PR010'),
('Modelos descriptivos y predictivos II','1',6,'obligatoria','AS027',3,'PR008'),
('Proyecto III. Analisis de datos','2',6,'obligatoria','AS028',3,'PR010'),
('Representación del conocimiento y razonamiento','1',6,'obligatoria','AS029',3,'PR011'),
('Visualización','1',6,'obligatoria','AS030',3,'PR010'),
('Gestión de proyectos','1',5,'obligatoria','AS031',4,'PR005'),
('Marco profesional','1',5,'obligatoria','AS032',4,'PR006'),
('Optimización','1',6,'obligatoria','AS033',4,'PR015'),
('Técnicas escalables en aprendizaje automático','1',6,'obligatoria','AS034',4,'PR024'),
('Trabajo Fin de Grado','2',12,'obligatoria','AS035',4,'PR036'),
('Alemán académico y profesional A1','1',5,'optativa','AS036',4,'PR020'),
('Alemán académico y profesional A2','2',5,'optativa','AS037',4,'PR020'),
('Alemán académico y profesional B1','1',5,'optativa','AS038',4,'PR020'),
('Alemán académico y profesional B2','2',5,'optativa','AS039',4,'PR020'),
('Análisis de datos en entornos industriales','1',5,'optativa','AS040',4,'PR002'),
('Análisis de imágenes y vídeos','1',5,'optativa','AS041',4,'PR021'),
('Análisis de mercados y aplicaciones financieras','1',5,'optativa','AS042',4,'PR005'),
('Análisis de redes sociales','1',5,'optativa','AS043',4,'PR002'),
('Analítica de datos en educació','1',5,'optativa','AS044',4,'PR002'),
('Analítica de datos en seguridad','1',5,'optativa','AS045',4,'PR002'),
('Bases de datos avanzadas y distribuidas','1',5,'optativa','AS046',4,'PR016'),
('Biomedical data science','1',5,'optativa','AS047',4,'PR026'),
('Business Analytics','2',5,'optativa','AS048',4,'PR005'),
('Cibermetría','2',5,'optativa','AS049',4,'PR004'),
('Estructuas de datos y algoritmos escalables','2',5,'optativa','AS050',4,'PR002'),
('Français scientifique et technique - B1','1',5,'optativa','AS051',4,'PR027'),
('Francés académico y profesional A1','1',5,'optativa','AS052',4,'PR027'),
('Francés académico y profesional A2','2',5,'optativa','AS053',4,'PR027'),
('Frances académico y profesional B1','1',5,'optativa','AS054',4,'PR027'),
('Frances académico y profesional B2','2',5,'optativa','AS055',4,'PR027'),
('Gestion clínica y de servicios de salud','2',5,'optativa','AS056',4,'PR011'),
('Gestión de datos científicos en salud','2',5,'optativa','AS057',4,'PR015'),
('Gestión de datos en logística y cadenas de suministro','2',5,'optativa','AS058',4,'PR002'),
('Inglés B2','1',5,'optativa','AS059',4,'PR030'),
('Intercambio Académico I','1',3,'optativa','AS060',4,'PR031'),
('Intercambio Académico II','1',3,'optativa','AS061',4,'PR031'),
('Intercambio Académico III','2',3,'optativa','AS062',4,'PR031'),
('Intercambio Académico IV','2',3,'optativa','AS063',4,'PR031'),
('Intercambio Académico V','2',3,'optativa','AS064',4,'PR031'),
('Intercambio Académico VI','1',5,'optativa','AS065',4,'PR031'),
('Intercambio Académico VII','1',5,'optativa','AS066',4,'PR031'),
('Intercambio Académico VIII','2',5,'optativa','AS067',4,'PR031'),
('Intercambio Académico IX','2',5,'optativa','AS068',4,'PR031'),
('Intercambio Académico X','1',6,'optativa','AS069',4,'PR031'),
('Intercambio Académico XI','2',6,'optativa','AS070',4,'PR031'),
('Italiano académico y profesional A1','1',5,'optativa','AS071',4,'PR029'),
('Marketing','2',5,'optativa','AS072',4,'PR005'),
('Modelos de programación para computación de datos','2',5,'optativa','AS073',4,'PR004'),
('Procesamiento y análisis de biosecuencias','2',5,'optativa','AS074',4,'PR025'),
('Programación para Internet de las Cosas (IoT)','2',5,'optativa','AS075',4,'PR004'),
('Sistemas de información empresarial','2',5,'optativa','AS076',4,'PR005'),
('Sistemas inteligentes de transporte','2',5,'optativa','AS077',4,'PR006'),
('Técnicas de previsión','2',5,'optativa','AS078',4,'PR006'),
('Tratamiento de datos geoespaciales','2',5,'optativa','AS079',4,'PR002'),
('Tratamiento de la infromación en IoT','2',5,'optativa','AS080',4,'PR033'),
('Visualización interactiva','2',5,'optativa','AS081',4,'PR015'),
('Inglés C1','1',5,'optativa','AS082',4,'PR034'),
('Inglés C2','2',5,'optativa','AS083',4,'PR034'),
('Fundamentos de tratamiento de datos para Data Science','1',6,'obligatoria','AS084',5,'PR002'),
('Modelos y aprendizaje estadístico','1',6,'obligatoria','AS085',5,'PR008'),
('Aprendizaje automático aplicado (Machine Learning)','1',6,'obligatoria','AS086',5,'PR036'),
('Minería de texto y procesamiento del lenguaje natural (PNL)','1',6,'obligatoria','AS087',5,'PR036'),
('Inteligencia de negocio y visualización','1',6,'obligatoria','AS088',5,'PR036'),
('Infraestructura Big Data','2',6,'obligatoria','AS089',5,'PR036'),
('Almacenamiento e integración de datos','2',6,'obligatoria','AS090',5,'PR022'),
('Valor y contexto de la analítica big data','2',6,'obligatoria','AS091',5,'PR022'),
('Aplicaciones analíticas. Casos Practicos','2',6,'obligatoria','AS092',5,'PR022'),
('Trabajo Fin de Master','2',6,'obligatoria','AS093',5,'PR010'),
('Curso de metodologías ágiles','2',6,'optativa','AS094',5,'PR010'),
('Técnicas y metodología de la minería de datos (SEMMA)','1',0,'optativa','AS095',6,'PR002'),
('Gestión y explotación de almacenes de datos','1',0,'optativa','AS096',6,'PR002'),
('Redes neuronales y algoritmos genéticos','1',0,'optativa','AS097',6,'PR037'),
('Gestión de relaciones con el cliente CRM','2',0,'optativa','AS098',6,'PR005'),
('Inteligencia de negocio y cuadro de mando integral','2',0,'optativa','AS099',6,'PR005'),
('Compiladores y lenguajes formales','1',9,'optativa','AS101',7,'PR009');
/*!40000 ALTER TABLE `asignatura` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `curso`
--

DROP TABLE IF EXISTS `curso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `curso` (
  `nombreDescriptivo` varchar(255) NOT NULL,
  `nAsignaturas` int(11) NOT NULL,
  `idCurso` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`idCurso`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `curso`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `curso` WRITE;
/*!40000 ALTER TABLE `curso` DISABLE KEYS */;
INSERT INTO `curso` VALUES
('Primero',10,1),
('Segundo',10,2),
('Tercero',10,3),
('Cuarto',53,4),
('Master',11,5),
('Doctorado',6,6),
('Post-Doctoral',13,7),
('Post-Doct2',9,8);
/*!40000 ALTER TABLE `curso` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `impartir`
--

DROP TABLE IF EXISTS `impartir`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `impartir` (
  `idProfesor` varchar(255) NOT NULL,
  `idAsignatura` varchar(255) NOT NULL,
  PRIMARY KEY (`idProfesor`,`idAsignatura`),
  KEY `idAsignatura` (`idAsignatura`),
  CONSTRAINT `fk_impartir_profesor` FOREIGN KEY (`idProfesor`) REFERENCES `profesor` (`idProfesor`),
  CONSTRAINT `fk_impartir_asignatura` FOREIGN KEY (`idAsignatura`) REFERENCES `asignatura` (`idAsignatura`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `impartir`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `impartir` WRITE;
/*!40000 ALTER TABLE `impartir` DISABLE KEYS */;
INSERT INTO `impartir` VALUES
('PR001','AS001'),
('PR008','AS001'),
('PR029','AS001'),
('PR002','AS002'),
('PR033','AS002'),
('PR046','AS002'),
('PR002','AS003'),
('PR003','AS003'),
('PR026','AS003'),
('PR003','AS004'),
('PR004','AS004'),
('PR014','AS004'),
('PR005','AS005'),
('PR035','AS005'),
('PR046','AS005'),
('PR002','AS006'),
('PR004','AS006'),
('PR014','AS006'),
('PR003','AS007'),
('PR011','AS007'),
('PR021','AS007'),
('PR008','AS008'),
('PR013','AS008'),
('PR048','AS008');
/*!40000 ALTER TABLE `impartir` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `profesor`
--

DROP TABLE IF EXISTS `profesor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `profesor` (
  `nif` varchar(9) DEFAULT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellido1` varchar(50) NOT NULL,
  `apellido2` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `direccion` varchar(100) NOT NULL,
  `cp` int(11) NOT NULL,
  `municipio` varchar(50) NOT NULL,
  `provincia` varchar(50) NOT NULL,
  `categoria` enum('Catedráticos de Universidad','Titulares Universidad','Catedráticos de Escuela Universitaria','Titulares de Escuela Universitaria','Eméritos','Contratados Doctores','Contratados Doctores Interinos','Asociados','Asociado Interino','Ayudantes Doctores','Otros Investigadores Doctores','PDI predoctoral') DEFAULT NULL,
  `idProfesor` char(5) NOT NULL,
  PRIMARY KEY (`idProfesor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `profesor`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `profesor` WRITE;
/*!40000 ALTER TABLE `profesor` DISABLE KEYS */;
INSERT INTO `profesor` VALUES
('34417139B','Juan','Infante','Fraidiñas','juan.infante.fraidias@ucm.com','Calle de los Almendros , 86',28070,'Las Rozas','Madrid','Asociados','PR001'),
('52479077P','David','Serna','Balmori','david.serna.balmori@ucm.com','Calle Abarejo , 44',28017,'Brea de Tajo','Madrid','Titulares Universidad','PR002'),
('84277383X','Josefa','Pedraza','Travez','josefa.pedraza.travez@ucm.com','Calle Abogados de Atocha , 145',28035,'El Molar','Madrid','Contratados Doctores','PR003'),
('72702217A','Jose Antonio','Belda','Leno','jose.antonio.belda.leno@ucm.com','Calle de Ayamonte , 186',28080,'Pezuela de las Torres','Madrid','Titulares Universidad','PR004'),
('75239553F','Jose Luis','Barragan','Usategui','jose.luis.barragan.usategui@ucm.com','Travesia del Almendro , 97',28038,'Robledillo de la Jara','Madrid','Catedráticos de Escuela Universitaria','PR005'),
('81953461Y','Francisco Javier','Reig','Amills','francisco.javier.reig.amills@ucm.com','Calle de la Albericia , 134',28071,'Colmenarejo','Madrid','Contratados Doctores Interinos','PR006'),
('18598553N','Ana Maria','De Diego','Bocigas','ana.maria.de.diego.bocigas@ucm.com','Avenida de los Andes , 188',28030,'Prádena del Rincón','Madrid','PDI predoctoral','PR007'),
('72252271H','Carlos','Fuertes','Carulla','carlos.fuertes.carulla@ucm.com','Calle Águeda , 26',28046,'Velilla de San Antonio','Madrid','Catedráticos de Escuela Universitaria','PR008'),
('70631063C','Daniel','Aguado','Pastrana','daniel.aguado.pastrana@ucm.com','Calle de Antoñita Jiménez , 122',28041,'Talamanca de Jarama','Madrid','Catedráticos de Universidad','PR009'),
('15794042W','Maria Dolores','Espino','Zamudio','maria.dolores.espino.zamudio@ucm.com','Calle del Arroyo de la Elipa , 189',28034,'San Martín de la Vega','Madrid','Titulares Universidad','PR010'),
('86245635W','Maria Pilar','Valderrama','Urquiaga','maria.pilar.valderrama.urquiaga@ucm.com','Calle Alisios , 150',28006,'Chapinería','Madrid','Catedráticos de Escuela Universitaria','PR011'),
('83153833C','Miguel','Fuentes','Andreu','miguel.fuentes.andreu@ucm.com','Calle de la Alcoholera , 12',28080,'Pozuelo del Rey','Madrid','Contratados Doctores Interinos','PR012'),
('55710808P','Maria Teresa','Pico','Zoyo','maria.teresa.pico.zoyo@ucm.com','Calle de Arenas de Iguña , 17',28080,'Algete','Madrid','Ayudantes Doctores','PR013'),
('52041463T','Ana','Andujar','Popovici','ana.andujar.popovici@ucm.com','Calle de las Aguas , 61',28035,'Cabanillas de la Sierra','Madrid','Otros Investigadores Doctores','PR014'),
('81703794T','Rafael','Murcia','Petrov','rafael.murcia.petrov@ucm.com','Calle Almendro , 53',28012,'Tielmes','Madrid','PDI predoctoral','PR015'),
('36742399V','Jose Manuel','Antolin','Diranzo','jose.manuel.antolin.diranzo@ucm.com','Calle Azabache , 190',28012,'Piñuécar-Gandullas','Madrid','Catedráticos de Universidad','PR016'),
('33150418J','Pedro','Calderon','Domenech','pedro.calderon.domenech@ucm.com','Carretera de Alpedrete , 104',28008,'Ciempozuelos','Madrid','Contratados Doctores','PR017'),
('82285639Q','Laura','Bueno','Sobreira','laura.bueno.sobreira@ucm.com','Calle de los Árboles , 198',28039,'Cabanillas de la Sierra','Madrid','Catedráticos de Escuela Universitaria','PR018'),
('37497894I','Francisca','Smith','Mafla','francisca.smith.mafla@ucm.com','Calle del Arco , 149',28029,'Moralzarzal','Madrid','Otros Investigadores Doctores','PR019'),
('34744580Y','Antonia','Vara','Esarte','antonia.vara.esarte@ucm.com','Calle de Alba de Tormes , 123',28030,'Valdemoro','Madrid','Contratados Doctores','PR020'),
('25542059S','Alejandro','Piã‘A','Ivars','alejandro.piã‘a.ivars@ucm.com','Calle Alfonso X El Sabio , 199',28008,'Colmenar de Oreja','Madrid','Catedráticos de Escuela Universitaria','PR021'),
('71976482V','Dolores','Amoros','Cases','dolores.amoros.cases@ucm.com','Calle de las Acacias , 109',28048,'Manzanares el Real','Madrid','Catedráticos de Universidad','PR022'),
('76471428I','Antonio','Quero','Atienza','antonio.quero.atienza@ucm.com','Vereda de las Arboledas , 89',28015,'Sevilla la Nueva','Madrid','Catedráticos de Universidad','PR023'),
('57354131X','Jose','Valera','Bardal','jose.valera.bardal@ucm.com','Calle de la Alegría , 82',28034,'Villa del Prado','Madrid','Titulares Universidad','PR024'),
('21841380T','Maria Carmen','Palacios','Cholvi','maria.carmen.palacios.cholvi@ucm.com','Calle Apolo , 32',28083,'Meco','Madrid','Otros Investigadores Doctores','PR025'),
('86751787V','Maria','Lucena','Nebra','maria.lucena.nebra@ucm.com','Calle Arroyo de los Berros , 31',28046,'Moraleja de Enmedio','Madrid','Catedráticos de Escuela Universitaria','PR026'),
('35634129C','Manuel','Falcon','Zendoia','manuel.falcon.zendoia@ucm.com','Calle de Aguileñas , 65',28041,'Mejorada del Campo','Madrid','Titulares de Escuela Universitaria','PR027'),
('67157773L','Francisco','Cid','Lubiano','francisco.cid.lubiano@ucm.com','Travesia Antón , 55',28045,'Madrid','Madrid','Asociado Interino','PR028'),
('34163047Q','Carmen','Pino','Holgueras','carmen.pino.holgueras@ucm.com','Calle de Alcalá de Guadaira , 170',28048,'Rozas de Puerto Real','Madrid','Titulares de Escuela Universitaria','PR029'),
('78969666B','Juan','Perera','Chao','juan.perera.chao@ucm.com','Calle del Arroyo , 34',28009,'Pinilla del Valle','Madrid','Asociados','PR030'),
('15480959Q','David','Galindo','Chirila','david.galindo.chirila@ucm.com','Calle de Asunción Cuestablanca , 40',28040,'La Cabrera','Madrid','Asociado Interino','PR031'),
('76367475V','Josefa','Villena','Hombrados','josefa.villena.hombrados@ucm.com','Calle de Alonso de Mendoza , 161',28043,'Boadilla del Monte','Madrid','PDI predoctoral','PR032'),
('64389449W','Jose Antonio','Bonilla','Abello','jose.antonio.bonilla.abello@ucm.com','Calle de Albalate del Arzobispo , 51',28016,'Navalafuente','Madrid','Ayudantes Doctores','PR033'),
('47783567D','Jose Luis','Yague','Liern','jose.luis.yague.liern@ucm.com','Calle Atocha , 133',28023,'Puebla de la Sierra','Madrid','Ayudantes Doctores','PR034'),
('13616538V','Javier','Exposito','Orejuela','javier.exposito.orejuela@ucm.com','Calle los Acebos , 138',28086,'Valdemaqueda','Madrid','Titulares Universidad','PR035'),
('78722469N','Isabel','Chaves','Cantisano','isabel.chaves.cantisano@ucm.com','Calle de Alcudia , 14',28006,'San Fernando de Henares','Madrid','Catedráticos de Escuela Universitaria','PR036'),
('45405804R','Jesus','Cerezo','Esquer','jesus.cerezo.esquer@ucm.com','Calle Armonía , 61',28087,'Robledo de Chavela','Madrid','Contratados Doctores','PR037'),
('25187565W','Francisco Javier','Aguilera','Pavlova','francisco.javier.aguilera.pavlova@ucm.com','Calle Acacia , 53',28014,'Boadilla del Monte','Madrid','Catedráticos de Universidad','PR038'),
('19655057F','Ana Maria','Guillen','Bembibre','ana.maria.guillen.bembibre@ucm.com','Pasaje Almendro del Paular , 167',28071,'Puentes Viejas','Madrid','Catedráticos de Universidad','PR039'),
('29987297T','Carlos','De Las Heras','Orrego','carlos.de.las.heras.orrego@ucm.com','Calle del Alcalde Ramón del Yerro Ordóñez , 135',28011,'El Molar','Madrid','Eméritos','PR040'),
('22835810F','Daniel','De La Rosa','Gaudes','daniel.de.la.rosa.gaudes@ucm.com','Calle del Alcalde Pablo Durán y Pérez de Castro , 2',28050,'Fuentidueña de Tajo','Madrid','Ayudantes Doctores','PR041'),
('63215069W','Maria Dolores','Casanova','Ocasar','maria.dolores.casanova.ocasar@ucm.com','Calle de las Arenas , 161',28083,'Braojos de la Sierra','Madrid','Contratados Doctores Interinos','PR042'),
('83480230A','Maria Pilar','Bejarano','De La Piedad','maria.pilar.bejarano.de.la.piedad@ucm.com','Calle Aldea del Fresno , 105',28071,'Coslada','Madrid','Contratados Doctores Interinos','PR043'),
('19206079I','Miguel','Silva','Rose','miguel.silva.rose@ucm.com','Calle de Asunción , 173',28049,'Bustarviejo','Madrid','Asociado Interino','PR044'),
('66989687K','Maria Teresa','Valderrama','Ruperez','maria.teresa.valderrama.ruperez@ucm.com','Plaza de Antonio Chenel Antoñete , 152',28014,'Lozoyuela-Navas-Sieteiglesias','Madrid','Titulares Universidad','PR045'),
('47970524A','Ana','Padron','Balada','ana.padron.balada@ucm.com','Calle de Argentona , 179',28002,'Boadilla del Monte','Madrid','Titulares Universidad','PR046'),
('76965754O','Rafael','Figueroa','Casal','rafael.figueroa.casal@ucm.com','Calle de la Aeronave , 37',28004,'Colmenarejo','Madrid','PDI predoctoral','PR047'),
('48034341Q','Jose Manuel','Nevado','Veras','jose.manuel.nevado.veras@ucm.com','Calle Arlanza , 170',28001,'Ajalvir','Madrid','Catedráticos de Universidad','PR048'),
('23000000T','Carlos','Fuente','Martín','cfm@facultad.es','calle Anchas',28008,'Madrid','Madrid','Catedráticos de Universidad','PR050');
/*!40000 ALTER TABLE `profesor` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Dumping routines for database 'Facultad2'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-12-10 12:25:17
