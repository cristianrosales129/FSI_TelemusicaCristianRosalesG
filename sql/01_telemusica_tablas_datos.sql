-- phpMyAdmin SQL Dump
-- version 5.1.0
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 26-11-2026 a las 18:49:02
-- Versión del servidor: 10.4.18-MariaDB
-- Versión de PHP: 8.0.3

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `telemusica`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `artistas`
--

CREATE TABLE `artistas` (
  `idartistas` varchar(10) NOT NULL,
  `nombrea` varchar(100) NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `nacionalidad` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `artistas`
--

INSERT INTO `artistas` (`idartistas`, `nombrea`, `fecha_nacimiento`, `nacionalidad`) VALUES
('ART01', 'Shakira', '1977-02-02', 'Colombiana'),
('ART02', 'Juanes', '1972-08-09', 'Colombiana'),
('ART03', 'Natalia Lafourcade', '1984-02-26', 'Mexicana'),
('ART04', 'Carlos Vives', '1961-08-07', 'Colombiana'),
('ART05', 'Rosalía', '1992-09-25', 'Española'),
('ART06', 'Bad Bunny', '1994-03-10', 'Puertorriqueña'),
('ART07', 'Julieta Venegas', '1970-11-24', 'Mexicana'),
('ART08', 'Jorge Drexler', '1964-09-21', 'Uruguaya'),
('ART09', 'Mon Laferte', '1983-05-02', 'Chilena'),
('ART10', 'Residente', '1978-02-23', 'Puertorriqueña'),
('ART11', 'Vicente Fernández', '1940-02-17', 'Mexicana'),
('ART12', 'El Tri (Álex Lora)', '1952-12-02', 'Mexicana'),
('ART13', 'Cepillín', '1946-02-07', 'Mexicana'),
('ART14', 'Orquesta Sinfónica Nacional de México', '1928-09-01', 'Mexicana');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `canciones`
--

CREATE TABLE `canciones` (
  `idcanciones` varchar(10) NOT NULL,
  `titulo` varchar(100) NOT NULL,
  `autor` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `canciones`
--

INSERT INTO `canciones` (`idcanciones`, `titulo`, `autor`) VALUES
('CAN01', 'Hips Don\'t Lie', 'Shakira Isabel Mebarak'),
('CAN02', 'La Tortura', 'Shakira Isabel Mebarak'),
('CAN03', 'La Camisa Negra', 'Juan Esteban Aristizábal'),
('CAN04', 'A Dios le Pido', 'Juan Esteban Aristizábal'),
('CAN05', 'Hasta la Raíz', 'Natalia Lafourcade'),
('CAN06', 'Nunca es Suficiente', 'Natalia Lafourcade'),
('CAN07', 'La Bicicleta', 'Carlos Vives y Shakira'),
('CAN08', 'Robarte un Beso', 'Carlos Vives'),
('CAN09', 'Malamente', 'Rosalía Vila Tobella'),
('CAN10', 'Despechá', 'Rosalía Vila Tobella'),
('CAN11', 'Tití Me Preguntó', 'Benito Antonio Martínez'),
('CAN12', 'Ojitos Lindos', 'Benito Antonio Martínez'),
('CAN13', 'Limón y Sal', 'Julieta Venegas'),
('CAN14', 'Me Voy', 'Julieta Venegas'),
('CAN15', 'Todo se Transforma', 'Jorge Drexler'),
('CAN16', 'Telefonía', 'Jorge Drexler'),
('CAN17', 'Tu Falta de Querer', 'Norma Monserrat Bustamante'),
('CAN18', 'Amárrame', 'Norma Monserrat Bustamante'),
('CAN19', 'René', 'René Pérez Joglar'),
('CAN20', 'Latinoamérica', 'René Pérez Joglar'),
('CAN21', 'Las Mañanitas', 'Dominio Público / Tradicional Mexicana');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `interpretaciones`
--

CREATE TABLE `interpretaciones` (
  `versiones_idversiones` int(11) NOT NULL,
  `artistas_idartistas` varchar(10) NOT NULL,
  `rol` varchar(45) NOT NULL COMMENT 'principal, colaborador'
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `interpretaciones`
--

INSERT INTO `interpretaciones` (`versiones_idversiones`, `artistas_idartistas`, `rol`) VALUES
(1, 'ART01', 'principal'),
(2, 'ART01', 'principal'),
(3, 'ART01', 'principal'),
(3, 'ART06', 'colaborador'),
(4, 'ART01', 'principal'),
(5, 'ART01', 'principal'),
(5, 'ART04', 'colaborador'),
(6, 'ART02', 'principal'),
(7, 'ART02', 'principal'),
(7, 'ART04', 'colaborador'),
(8, 'ART02', 'principal'),
(9, 'ART02', 'principal'),
(9, 'ART09', 'colaborador'),
(10, 'ART03', 'principal'),
(11, 'ART03', 'principal'),
(12, 'ART03', 'principal'),
(12, 'ART08', 'colaborador'),
(13, 'ART03', 'principal'),
(14, 'ART03', 'principal'),
(14, 'ART07', 'colaborador'),
(15, 'ART01', 'colaborador'),
(15, 'ART04', 'principal'),
(16, 'ART04', 'principal'),
(16, 'ART06', 'colaborador'),
(17, 'ART04', 'principal'),
(18, 'ART04', 'principal'),
(19, 'ART05', 'principal'),
(20, 'ART05', 'principal'),
(21, 'ART05', 'principal'),
(22, 'ART06', 'principal'),
(23, 'ART03', 'colaborador'),
(23, 'ART06', 'principal'),
(24, 'ART07', 'principal'),
(25, 'ART07', 'principal'),
(26, 'ART08', 'principal'),
(27, 'ART08', 'principal'),
(27, 'ART09', 'colaborador'),
(28, 'ART09', 'principal'),
(29, 'ART02', 'colaborador'),
(29, 'ART09', 'principal'),
(30, 'ART10', 'principal'),
(31, 'ART08', 'colaborador'),
(31, 'ART10', 'principal'),
(32, 'ART11', 'principal'),
(33, 'ART12', 'principal'),
(34, 'ART13', 'principal'),
(35, 'ART14', 'principal');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `versiones`
--

CREATE TABLE `versiones` (
  `idversiones` int(11) NOT NULL,
  `genero` varchar(100) NOT NULL,
  `duracion` int(11) NOT NULL COMMENT 'en segundos',
  `canciones_idcanciones` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `versiones`
--

INSERT INTO `versiones` (`idversiones`, `genero`, `duracion`, `canciones_idcanciones`) VALUES
(1, 'Pop Latino', 218, 'CAN01'),
(2, 'Acústica', 205, 'CAN01'),
(3, 'Remix Reggaetón', 240, 'CAN01'),
(4, 'Pop Latino', 212, 'CAN02'),
(5, 'Salsa', 235, 'CAN02'),
(6, 'Pop Rock', 216, 'CAN03'),
(7, 'Cumbia', 225, 'CAN03'),
(8, 'Pop Rock', 205, 'CAN04'),
(9, 'En Vivo', 245, 'CAN04'),
(10, 'Folk Pop', 221, 'CAN05'),
(11, 'Sinfónica', 260, 'CAN05'),
(12, 'Acústica', 215, 'CAN05'),
(13, 'Pop', 236, 'CAN06'),
(14, 'Cumbia', 242, 'CAN06'),
(15, 'Vallenato Pop', 228, 'CAN07'),
(16, 'Remix Urbano', 232, 'CAN07'),
(17, 'Pop Urbano', 194, 'CAN08'),
(18, 'Acústica', 190, 'CAN08'),
(19, 'Flamenco Urbano', 150, 'CAN09'),
(20, 'En Vivo', 185, 'CAN09'),
(21, 'Mambo Pop', 157, 'CAN10'),
(22, 'Dembow', 243, 'CAN11'),
(23, 'Indie Pop', 258, 'CAN12'),
(24, 'Pop Latino', 206, 'CAN13'),
(25, 'Ranchera Pop', 188, 'CAN14'),
(26, 'Canción de Autor', 184, 'CAN15'),
(27, 'Pop Alternativo', 196, 'CAN16'),
(28, 'Balada Rock', 278, 'CAN17'),
(29, 'Cumbia', 207, 'CAN18'),
(30, 'Rap Consciente', 453, 'CAN19'),
(31, 'Hip Hop Folclórico', 298, 'CAN20'),
(32, 'Mariachi', 165, 'CAN21'),
(33, 'Rock', 190, 'CAN21'),
(34, 'Infantil', 145, 'CAN21'),
(35, 'Orquestal', 210, 'CAN21');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `artistas`
--
ALTER TABLE `artistas`
  ADD PRIMARY KEY (`idartistas`);

--
-- Indices de la tabla `canciones`
--
ALTER TABLE `canciones`
  ADD PRIMARY KEY (`idcanciones`);

--
-- Indices de la tabla `interpretaciones`
--
ALTER TABLE `interpretaciones`
  ADD PRIMARY KEY (`versiones_idversiones`,`artistas_idartistas`),
  ADD KEY `fk_versiones_has_artistas_artistas1_idx` (`artistas_idartistas`),
  ADD KEY `fk_versiones_has_artistas_versiones1_idx` (`versiones_idversiones`);

--
-- Indices de la tabla `versiones`
--
ALTER TABLE `versiones`
  ADD PRIMARY KEY (`idversiones`),
  ADD KEY `fk_versiones_canciones1_idx` (`canciones_idcanciones`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `versiones`
--
ALTER TABLE `versiones`
  MODIFY `idversiones` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `interpretaciones`
--
ALTER TABLE `interpretaciones`
  ADD CONSTRAINT `fk_versiones_has_artistas_artistas1` FOREIGN KEY (`artistas_idartistas`) REFERENCES `artistas` (`idartistas`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_versiones_has_artistas_versiones1` FOREIGN KEY (`versiones_idversiones`) REFERENCES `versiones` (`idversiones`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Filtros para la tabla `versiones`
--
ALTER TABLE `versiones`
  ADD CONSTRAINT `fk_versiones_canciones1` FOREIGN KEY (`canciones_idcanciones`) REFERENCES `canciones` (`idcanciones`) ON DELETE NO ACTION ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
