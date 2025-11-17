-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 17-11-2025 a las 16:10:25
-- Versión del servidor: 10.4.28-MariaDB
-- Versión de PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `secretaria_salud`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auh`
--

CREATE TABLE `auh` (
  `id_auh` int(11) NOT NULL COMMENT 'AUTO_INCREMENT',
  `nombre` varchar(11) NOT NULL,
  `apellido` varchar(222) NOT NULL,
  `dni` int(222) NOT NULL,
  `fecha_nac` date NOT NULL,
  `domicilio` varchar(222) NOT NULL,
  `localidad` int(222) NOT NULL,
  `localidad_registro` int(11) NOT NULL,
  `sede` varchar(222) NOT NULL,
  `telefono` varchar(222) NOT NULL,
  `gmail` varchar(222) NOT NULL,
  `fecha_registro` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auh`
--

INSERT INTO `auh` (`id_auh`, `nombre`, `apellido`, `dni`, `fecha_nac`, `domicilio`, `localidad`, `localidad_registro`, `sede`, `telefono`, `gmail`, `fecha_registro`) VALUES
(1, '0', 'Diaz', 42124532, '2025-10-01', 'casa 123', 8, 0, 'palermo', '121212', 'gmail@casa.com', '2025-10-20 12:04:45'),
(2, '0', 'banana', 34234, '2025-10-02', 'cece', 16, 0, 'plaaza', '34343', 'kukardo@gmail.com', '2025-10-20 12:04:45'),
(3, '0', 'MARRABELLO', 35754276, '2025-10-24', 'MNA 24 LOTE 4 ', 14, 0, 'asa', '01123117443', 'ignaciocarde@gmail.com', '2025-10-20 12:04:45'),
(4, '0', 'MARRABELLO', 35754276, '2025-10-24', 'MNA 24 LOTE 4 ', 14, 0, 'asa', '01123117443', 'ignaciocarde@gmail.com', '2025-10-20 12:04:45'),
(5, 'Melisa', 'ROLDAN', 42124532, '2025-10-12', 'asda', 15, 0, 'asdad', '01123117443', 'ignaciocarde@gmail.com', '2025-10-20 12:04:45'),
(6, 'Melisa', 'kukooooo', 123123132, '2025-10-17', 'NUEVA YORK 11940', 7, 0, 'qwerty', '23123', 'kuka@gmail.com', '2025-10-20 12:04:45'),
(7, 'Melisa', 'kukooooo', 123123132, '2025-10-17', 'NUEVA YORK 11940', 7, 0, 'qwerty', '23123', 'kuka@gmail.com', '2025-10-20 12:04:45'),
(8, 'jade', 'cordoba', 123234234, '2025-10-03', 'MNA 24 LOTE 4', 3, 0, 'plaza', '3458345893', 'kukatirapiedras@gmail.com', '2025-10-20 12:04:45'),
(9, 'jade', 'cordoba', 123234234, '2025-10-03', 'MNA 24 LOTE 4', 3, 0, 'plaza', '3458345893', 'kukatirapiedras@gmail.com', '2025-10-20 12:04:45'),
(10, 'Micaela', 'ROLDAN', 42124532, '2025-10-06', 'MNA 20 LOTE 16', 16, 0, 'dad', 'd23123', 'cami@gmail.com', '2025-10-20 12:04:45'),
(11, 'agustina', 'gramajo', 12123, '2025-11-27', 'csaasa', 15, 13, 'asdasd', '45345', 'asdasd@gmail.com', '2025-11-12 09:55:02');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cargo`
--

CREATE TABLE `cargo` (
  `id_cargo` int(11) NOT NULL,
  `cargo` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish2_ci;

--
-- Volcado de datos para la tabla `cargo`
--

INSERT INTO `cargo` (`id_cargo`, `cargo`) VALUES
(1, 'Administrador'),
(2, 'Promotor');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estadisticas`
--

CREATE TABLE `estadisticas` (
  `id` int(11) NOT NULL,
  `tipo` enum('semanal','mensual','anual') NOT NULL,
  `periodo` varchar(20) NOT NULL,
  `tipo_estudio` varchar(50) NOT NULL,
  `localidad` varchar(100) DEFAULT NULL,
  `total` int(11) NOT NULL,
  `fecha_generacion` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `estadisticas`
--

INSERT INTO `estadisticas` (`id`, `tipo`, `periodo`, `tipo_estudio`, `localidad`, `total`, `fecha_generacion`) VALUES
(1, 'semanal', '', 'presion', NULL, 1, '2025-11-17 09:46:39'),
(2, 'semanal', '2001-W01', 'presion', NULL, 1, '2025-11-17 09:46:39'),
(3, 'semanal', '2023-W06', 'presion', NULL, 2, '2025-11-17 09:46:39'),
(4, 'semanal', '2023-W40', 'presion', NULL, 1, '2025-11-17 09:46:39'),
(5, 'semanal', '2023-W41', 'presion', NULL, 15, '2025-11-17 09:46:39'),
(6, 'semanal', '2025-W36', 'presion', NULL, 1, '2025-11-17 09:46:39'),
(7, 'semanal', '2025-W37', 'presion', NULL, 1, '2025-11-17 09:46:39'),
(8, 'semanal', '2025-W39', 'presion', NULL, 1, '2025-11-17 09:46:39'),
(9, 'semanal', '2025-W40', 'presion', NULL, 1, '2025-11-17 09:46:39'),
(10, 'semanal', '2025-W37', 'glucemia', NULL, 2, '2025-11-17 09:46:39'),
(11, 'semanal', '2025-W41', 'glucemia', NULL, 1, '2025-11-17 09:46:39'),
(12, 'semanal', '2025-W37', 'sangre_oculta', NULL, 1, '2025-11-17 09:46:39'),
(13, 'semanal', '2025-W38', 'sangre_oculta', NULL, 1, '2025-11-17 09:46:39'),
(14, 'semanal', '2025-W41', 'sangre_oculta', NULL, 2, '2025-11-17 09:46:39'),
(15, 'semanal', '2025-W43', 'sangre_oculta', NULL, 1, '2025-11-17 09:46:39'),
(16, 'semanal', '2025-W40', 'sifilis', NULL, 2, '2025-11-17 09:46:39'),
(17, 'semanal', '2025-W41', 'vih', NULL, 2, '2025-11-17 09:46:39'),
(18, 'semanal', '2025-W41', 'vph', NULL, 2, '2025-11-17 09:46:39'),
(19, 'semanal', '2025-W43', 'auh', NULL, 10, '2025-11-17 09:46:39'),
(20, 'semanal', '2025-W46', 'auh', NULL, 1, '2025-11-17 09:46:39'),
(32, 'mensual', '', 'presion', NULL, 1, '2025-11-17 09:46:40'),
(33, 'mensual', '2001-01', 'presion', NULL, 1, '2025-11-17 09:46:40'),
(34, 'mensual', '2023-02', 'presion', NULL, 2, '2025-11-17 09:46:40'),
(35, 'mensual', '2023-10', 'presion', NULL, 16, '2025-11-17 09:46:40'),
(36, 'mensual', '2025-09', 'presion', NULL, 3, '2025-11-17 09:46:40'),
(37, 'mensual', '2025-10', 'presion', NULL, 1, '2025-11-17 09:46:40'),
(38, 'mensual', '2025-09', 'glucemia', NULL, 2, '2025-11-17 09:46:40'),
(39, 'mensual', '2025-10', 'glucemia', NULL, 1, '2025-11-17 09:46:40'),
(40, 'mensual', '2025-09', 'sangre_oculta', NULL, 2, '2025-11-17 09:46:40'),
(41, 'mensual', '2025-10', 'sangre_oculta', NULL, 3, '2025-11-17 09:46:40'),
(42, 'mensual', '2025-10', 'sifilis', NULL, 2, '2025-11-17 09:46:40'),
(43, 'mensual', '2025-10', 'vih', NULL, 2, '2025-11-17 09:46:40'),
(44, 'mensual', '2025-10', 'vph', NULL, 2, '2025-11-17 09:46:40'),
(45, 'mensual', '2025-10', 'auh', NULL, 10, '2025-11-17 09:46:40'),
(46, 'mensual', '2025-11', 'auh', NULL, 1, '2025-11-17 09:46:40'),
(47, 'anual', '', 'presion', NULL, 1, '2025-11-17 09:46:40'),
(48, 'anual', '2001', 'presion', NULL, 1, '2025-11-17 09:46:40'),
(49, 'anual', '2023', 'presion', NULL, 18, '2025-11-17 09:46:40'),
(50, 'anual', '2025', 'presion', NULL, 4, '2025-11-17 09:46:40'),
(51, 'anual', '2025', 'glucemia', NULL, 3, '2025-11-17 09:46:40'),
(52, 'anual', '2025', 'sangre_oculta', NULL, 5, '2025-11-17 09:46:40'),
(53, 'anual', '2025', 'sifilis', NULL, 2, '2025-11-17 09:46:40'),
(54, 'anual', '2025', 'vih', NULL, 2, '2025-11-17 09:46:40'),
(55, 'anual', '2025', 'vph', NULL, 2, '2025-11-17 09:46:40'),
(56, 'anual', '2025', 'auh', NULL, 11, '2025-11-17 09:46:40');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `glucemia`
--

CREATE TABLE `glucemia` (
  `id_glucemia` int(11) NOT NULL,
  `id_paciente` int(11) NOT NULL,
  `sede` varchar(50) NOT NULL,
  `localidad` varchar(50) NOT NULL,
  `estado` tinyint(1) NOT NULL,
  `derivacion` varchar(30) NOT NULL,
  `observacion` text NOT NULL,
  `fecha` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish2_ci;

--
-- Volcado de datos para la tabla `glucemia`
--

INSERT INTO `glucemia` (`id_glucemia`, `id_paciente`, `sede`, `localidad`, `estado`, `derivacion`, `observacion`, `fecha`) VALUES
(1, 37, 'ad', 'da', 0, 'Si', 'asasd', '2025-10-11'),
(2, 54, 'asdasd', '15', 0, 'Si', 'asdasd', '2025-09-10'),
(3, 49, 'pepe', '1', 0, 'Si', 'asd', '2025-09-10');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `localidades_la_matanza`
--

CREATE TABLE `localidades_la_matanza` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `localidades_la_matanza`
--

INSERT INTO `localidades_la_matanza` (`id`, `nombre`) VALUES
(1, '20 de Junio'),
(2, 'Aldo Bonzi'),
(3, 'Ciudad Celina'),
(4, 'Ciudad Evita'),
(5, 'González Catán'),
(6, 'Gregorio de Laferrere'),
(7, 'Isidro Casanova'),
(8, 'La Tablada'),
(9, 'Lomas del Mirador'),
(10, 'Rafael Castillo'),
(11, 'Ramos Mejía'),
(12, 'San Justo'),
(13, 'Tapiales'),
(14, 'Villa Luzuriaga'),
(15, 'Villa Madero'),
(16, 'Virrey del Pino');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mamografia`
--

CREATE TABLE `mamografia` (
  `id_mamografia` int(11) NOT NULL,
  `id_paciente` int(11) NOT NULL,
  `observacion` text NOT NULL,
  `turno` varchar(30) NOT NULL,
  `sede` varchar(222) NOT NULL,
  `estado` tinyint(1) NOT NULL,
  `derivacion` tinyint(1) NOT NULL,
  `localidad` int(222) NOT NULL,
  `fecha` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish2_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pacientes`
--

CREATE TABLE `pacientes` (
  `id_paciente` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `dni` varchar(10) NOT NULL,
  `celular` int(30) NOT NULL,
  `genero` varchar(30) NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `correo_electronico` varchar(100) NOT NULL,
  `localidad` int(11) DEFAULT NULL,
  `localidad_op` int(11) DEFAULT NULL,
  `domicilio` varchar(50) NOT NULL,
  `obra_social` varchar(10) NOT NULL,
  `fecha_registro` date NOT NULL DEFAULT curdate()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish2_ci;

--
-- Volcado de datos para la tabla `pacientes`
--

INSERT INTO `pacientes` (`id_paciente`, `nombre`, `apellido`, `dni`, `celular`, `genero`, `fecha_nacimiento`, `correo_electronico`, `localidad`, `localidad_op`, `domicilio`, `obra_social`, `fecha_registro`) VALUES
(35, 'Norma', 'Pereira', '12345066', 1157225992, 'Femenino', '1954-07-01', '@', 12, 0, 'Montanesas 3963', 'Si', '2025-09-22'),
(36, 'Silvia', 'Narracci', '10395407', 1169378964, 'Femenino', '1952-09-24', '@', 11, 0, 'Bolivar 2470', 'No', '2025-09-22'),
(37, 'Jacinto ', 'Catriel', '8215436', 0, 'Masculino', '1951-08-24', '@jose', 11, 0, 'Nicaragua 222', 'No', '2025-09-22'),
(38, 'Juan', 'Sosa', '7785312', 1151757346, 'Masculino', '1947-03-22', '@', 7, 0, 'Los andes 3691', 'Si', '2025-09-22'),
(39, 'Aldo', 'Tevez', '13282772', 11622626, 'Masculino', '1956-08-30', '@', 7, 0, 'Albarellos 5256', 'Si', '2025-09-22'),
(40, 'Aminda ', 'Jallasi ', '94209834', 1123103005, 'Femenino', '1975-02-08', '@', 0, 0, 'Eduardo Bunje 48', 'No', '2025-09-22'),
(41, 'Silvia ', 'Huallpacuiza', '95814503', 1123010892, 'Femenino', '1992-05-19', '@', 0, 0, 'Canada 1476', 'No', '2025-09-22'),
(42, 'Lidia ', 'Gonzalez ', '16783517', 1167081470, 'Femenino', '1962-03-11', '@', 12, 0, 'Guatemala 4656', 'Si', '2025-09-22'),
(43, 'Veronica ', 'Turca ', '45275536', 1162606370, 'Femenino', '1955-07-03', '@', 0, 0, 'J.M.De rosas 11 de julio ', 'No', '2025-09-22'),
(44, 'Juana', 'Colque', '44283988', 0, 'Femenino', '1986-03-03', '@', 0, 0, 'Mza 10 casa 20 sn ', 'No', '2025-09-22'),
(45, 'Francisca ', 'Pongo', '94470256', 1134777256, 'Femenino', '1974-12-03', '@', 0, 0, 'G.merou sn ', 'No', '2025-09-22'),
(46, 'Paulina ', 'Mamani ', '95763901', 1136665534, 'Femenino', '1984-03-02', '@', 0, 0, 'Anamariag. 3678', 'No', '2025-09-22'),
(47, 'Dionisia ', 'Martinez', '94283426', 1168693571, 'Femenino', '1962-12-08', '@', 0, 0, 'El quebracho 900', 'No', '2025-09-22'),
(48, 'lautarro', 'suarrez', '23', 2147483647, 'Femenino', '2025-09-05', 'lauticra@gmail.com', 0, 0, 'nose', 'Si', '2025-09-22'),
(49, 'rafael', 'castillo', '12312313', 123123, 'Masculino', '2025-09-18', 'gogogo@gmail.com', 11, 13, 'gogogo', 'Si', '2025-09-22'),
(50, 'kevin', 'gomez', '12123123', 123123, 'Masculino', '2025-09-01', 'deaaa@gmail.com', 2, 2, 'costa', 'Si', '2025-09-22'),
(51, 'jose ', 'mamani', '234556', 121212, 'Femenino', '2025-09-15', 'josemamon@gmail.com', 13, 14, 'casa', 'Si', '2025-09-22'),
(52, 'jose', 'vargas', '1212323', 12123123, 'Masculino', '2025-09-02', 'vargas@gmail.com', 10, 1, 'pepe', 'Si', '2025-09-22'),
(53, 'jose', 'vargas', '23123123', 123123123, 'Masculino', '2025-09-02', 'vargas@gmail.com', 2, 5, 'pepe', 'Si', '2025-09-22'),
(54, 'pepe', 'vargas', '2312312312', 123123123, 'Femenino', '2025-09-02', 'vargas@gmail.com', 15, 14, 'asd', 'Si', '2025-09-22');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `presion`
--

CREATE TABLE `presion` (
  `id_precion` int(11) NOT NULL,
  `id_paciente` int(11) NOT NULL,
  `sede` varchar(50) NOT NULL,
  `localidad` varchar(50) NOT NULL,
  `estado` varchar(30) NOT NULL,
  `derivacion` varchar(30) NOT NULL,
  `observacion` text NOT NULL,
  `fecha` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish2_ci;

--
-- Volcado de datos para la tabla `presion`
--

INSERT INTO `presion` (`id_precion`, `id_paciente`, `sede`, `localidad`, `estado`, `derivacion`, `observacion`, `fecha`) VALUES
(1, 0, '6', 'Laferrere', '170-180', 'No', 'Controlado', '2023-10-11'),
(2, 0, '9', 'Laferrere', '170-180', 'No', 'Controlado', '2023-10-12'),
(3, 3, '8', '', '170-180', 'No', 'Controlado', '2023-10-11'),
(4, 3, '3', 'Laferrere', '80', 'No', 'Control', '2001-01-01'),
(5, 3, '10', 'Lafe', '90', 'Si', 'uashgbu', '2023-10-12'),
(6, 3, '11', 'Gonzalez Catan', '180-190', 'No', 'Controlado', '2023-10-02'),
(7, 35, 'Plaza San Justo', 'San Justo', '14/6', 'No', 'Hta', '2023-10-11'),
(8, 36, 'Plaza San Justo ', 'San justo', '13/8', 'No', '-', '2023-10-11'),
(9, 37, 'Plaza San justo', 'San justo', '13/6', 'No', 'Hta', '2023-10-11'),
(10, 38, 'Plaza San justo', 'San justo', '14/7', 'No', '-', '2023-10-11'),
(11, 39, 'Plaza San justo', 'San justo', '14/8', 'No', '-\r\n', '2023-10-11'),
(12, 40, 'Plaza San Justo', 'San justo', '13/9', 'No', '-', '2023-10-11'),
(13, 41, 'Plaza San justo', 'San justo ', '12/8', 'No', '-', '2023-10-11'),
(14, 42, 'Plaza San justo ', 'San justo ', '12/8', 'No', '-', '2023-02-11'),
(15, 43, 'Plaza San justo', 'San justo', '11/6', 'No', '-', '2023-02-11'),
(16, 44, 'Plaza San justo ', 'San justo ', '11/6', 'No', '-', '2023-10-11'),
(17, 45, 'Plaza San justo', 'San justo', '11/8', 'No', '-', '2023-10-11'),
(18, 46, 'Plaza San justo', 'San justo', '12/7', 'No', '-', '2023-10-11'),
(19, 47, 'Plaza San Justo', 'San justo ', '13/8', 'No', '-', '2023-10-11'),
(20, 36, 'jose c paz', 'bs a', 'as', 'Si', 'as', '2025-09-04'),
(21, 36, 'ad', 'ad', 'ad', 'Si', 'adad', '123123-12-12'),
(22, 44, 'asdasd', 'asdasd', 'asdasd', 'Si', 'dasdasd', '2025-10-01'),
(23, 54, 'plaza', '1', 'asdas', 'Si', 'asd', '2025-09-12'),
(24, 49, 'PEPE', '3', 'WASE', 'Si', 'FS', '2025-09-27');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sangre_oculta`
--

CREATE TABLE `sangre_oculta` (
  `id_sangre` int(11) NOT NULL,
  `id_paciente` int(11) NOT NULL,
  `estado` tinyint(1) NOT NULL,
  `fecha` date NOT NULL,
  `derivacion` tinyint(1) NOT NULL,
  `observacion` text NOT NULL,
  `localidad` int(222) NOT NULL,
  `sede` varchar(222) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish2_ci;

--
-- Volcado de datos para la tabla `sangre_oculta`
--

INSERT INTO `sangre_oculta` (`id_sangre`, `id_paciente`, `estado`, `fecha`, `derivacion`, `observacion`, `localidad`, `sede`) VALUES
(50, 49, 0, '2025-09-17', 0, 'asdasd', 0, 'asdasd'),
(51, 49, 0, '2025-09-09', 0, 'asdasd', 15, 'asdasd'),
(52, 49, 1, '2025-10-11', 0, 'rtert', 13, '0'),
(53, 49, 1, '2025-10-10', 0, 'xcv', 15, '1'),
(54, 49, 1, '2025-10-21', 1, 'sdf', 15, 'sdfsdf');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sifilis`
--

CREATE TABLE `sifilis` (
  `id_sifilis` int(11) NOT NULL,
  `id_paciente` int(11) NOT NULL,
  `estado` tinyint(1) NOT NULL,
  `observacion` text NOT NULL,
  `derivacion` varchar(30) NOT NULL,
  `sede` varchar(222) NOT NULL,
  `localidad` int(222) NOT NULL,
  `fecha` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish2_ci;

--
-- Volcado de datos para la tabla `sifilis`
--

INSERT INTO `sifilis` (`id_sifilis`, `id_paciente`, `estado`, `observacion`, `derivacion`, `sede`, `localidad`, `fecha`) VALUES
(38, 49, 0, 'ertert', 'No', '0', 16, '0000-00-00'),
(39, 49, 0, 'qweqwe', 'Si', '0', 15, '0000-00-00'),
(40, 49, 0, 'asdasd', 'Si', 'daasd', 14, '2025-10-01'),
(41, 49, 0, 'asdasd', 'Si', 'asdasd', 15, '2025-10-01');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id_usuario` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `usuario` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `id_cargo` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish2_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id_usuario`, `nombre`, `apellido`, `usuario`, `password`, `id_cargo`) VALUES
(1, 'Secretaria ', 'Salud', 'secretaria', 'salud', 1),
(3, 'Geronimo', 'Ricardes', 'gero', '1234', 2),
(5, 'Lorenzo', 'Ferreyra', 'lolo', 'ferrey', 1),
(7, 'Gonzalo', 'Romano', 'Gonza', 'Romano', 1),
(8, 'Ayrton', 'Practicas', 'ayrton', '9090', 1),
(10, 'Rocio', 'Montaño', 'rocio', 'montaño', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vacunas`
--

CREATE TABLE `vacunas` (
  `id_vacuna` int(11) NOT NULL,
  `calendario` int(11) NOT NULL,
  `covid` int(11) NOT NULL,
  `antigripal` int(11) NOT NULL,
  `pv20` int(11) NOT NULL,
  `fiebre_amarrilla` int(11) NOT NULL,
  `doble_viral` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vih`
--

CREATE TABLE `vih` (
  `id_vih` int(11) NOT NULL,
  `id_paciente` int(11) NOT NULL,
  `estado` tinyint(1) NOT NULL,
  `observacion` text NOT NULL,
  `derivacion` varchar(30) NOT NULL,
  `sede` varchar(222) NOT NULL,
  `localidad` int(222) NOT NULL,
  `fecha` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish2_ci;

--
-- Volcado de datos para la tabla `vih`
--

INSERT INTO `vih` (`id_vih`, `id_paciente`, `estado`, `observacion`, `derivacion`, `sede`, `localidad`, `fecha`) VALUES
(25, 49, 0, 'sdasd', 'Si', 'casa', 1, '2025-10-06'),
(26, 49, 0, 'addad', 'Si', 'seded', 1, '2025-10-06');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vph`
--

CREATE TABLE `vph` (
  `id_vph` int(11) NOT NULL,
  `id_paciente` int(11) NOT NULL,
  `estado` tinyint(1) NOT NULL,
  `fecha` text NOT NULL,
  `observacion` text NOT NULL,
  `derivacion` tinyint(1) NOT NULL,
  `localidad` int(222) NOT NULL,
  `sede` varchar(222) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish2_ci;

--
-- Volcado de datos para la tabla `vph`
--

INSERT INTO `vph` (`id_vph`, `id_paciente`, `estado`, `fecha`, `observacion`, `derivacion`, `localidad`, `sede`) VALUES
(1, 49, 1, '2025-10-06', 'gg', 0, 4, 'ggg'),
(2, 49, 1, '2025-10-06', 'ada', 0, 2, 'asd');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `auh`
--
ALTER TABLE `auh`
  ADD PRIMARY KEY (`id_auh`);

--
-- Indices de la tabla `cargo`
--
ALTER TABLE `cargo`
  ADD PRIMARY KEY (`id_cargo`);

--
-- Indices de la tabla `estadisticas`
--
ALTER TABLE `estadisticas`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `glucemia`
--
ALTER TABLE `glucemia`
  ADD PRIMARY KEY (`id_glucemia`);

--
-- Indices de la tabla `localidades_la_matanza`
--
ALTER TABLE `localidades_la_matanza`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `mamografia`
--
ALTER TABLE `mamografia`
  ADD PRIMARY KEY (`id_mamografia`);

--
-- Indices de la tabla `pacientes`
--
ALTER TABLE `pacientes`
  ADD PRIMARY KEY (`id_paciente`),
  ADD UNIQUE KEY `dni` (`dni`);

--
-- Indices de la tabla `presion`
--
ALTER TABLE `presion`
  ADD PRIMARY KEY (`id_precion`);

--
-- Indices de la tabla `sangre_oculta`
--
ALTER TABLE `sangre_oculta`
  ADD PRIMARY KEY (`id_sangre`);

--
-- Indices de la tabla `sifilis`
--
ALTER TABLE `sifilis`
  ADD PRIMARY KEY (`id_sifilis`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id_usuario`),
  ADD KEY `id_cargo` (`id_cargo`);

--
-- Indices de la tabla `vih`
--
ALTER TABLE `vih`
  ADD PRIMARY KEY (`id_vih`),
  ADD KEY `fk_vih_paciente` (`id_paciente`);

--
-- Indices de la tabla `vph`
--
ALTER TABLE `vph`
  ADD PRIMARY KEY (`id_vph`),
  ADD KEY `fk_vph_paciente` (`id_paciente`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `auh`
--
ALTER TABLE `auh`
  MODIFY `id_auh` int(11) NOT NULL AUTO_INCREMENT COMMENT 'AUTO_INCREMENT', AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `cargo`
--
ALTER TABLE `cargo`
  MODIFY `id_cargo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `estadisticas`
--
ALTER TABLE `estadisticas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- AUTO_INCREMENT de la tabla `glucemia`
--
ALTER TABLE `glucemia`
  MODIFY `id_glucemia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `localidades_la_matanza`
--
ALTER TABLE `localidades_la_matanza`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `mamografia`
--
ALTER TABLE `mamografia`
  MODIFY `id_mamografia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `pacientes`
--
ALTER TABLE `pacientes`
  MODIFY `id_paciente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT de la tabla `presion`
--
ALTER TABLE `presion`
  MODIFY `id_precion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de la tabla `sangre_oculta`
--
ALTER TABLE `sangre_oculta`
  MODIFY `id_sangre` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT de la tabla `sifilis`
--
ALTER TABLE `sifilis`
  MODIFY `id_sifilis` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `vih`
--
ALTER TABLE `vih`
  MODIFY `id_vih` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT de la tabla `vph`
--
ALTER TABLE `vph`
  MODIFY `id_vph` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `mamografia`
--
ALTER TABLE `mamografia`
  ADD CONSTRAINT `fk_mamografia_paciente` FOREIGN KEY (`id_mamografia`) REFERENCES `pacientes` (`id_paciente`) ON DELETE CASCADE,
  ADD CONSTRAINT `mamografia_ibfk_1` FOREIGN KEY (`id_mamografia`) REFERENCES `pacientes` (`id_paciente`);

--
-- Filtros para la tabla `sangre_oculta`
--
ALTER TABLE `sangre_oculta`
  ADD CONSTRAINT `sangre_oculta_ibfk_1` FOREIGN KEY (`id_sangre`) REFERENCES `pacientes` (`id_paciente`) ON DELETE CASCADE;

--
-- Filtros para la tabla `sifilis`
--
ALTER TABLE `sifilis`
  ADD CONSTRAINT `fk_sifilis_pacientes` FOREIGN KEY (`id_sifilis`) REFERENCES `pacientes` (`id_paciente`) ON DELETE CASCADE,
  ADD CONSTRAINT `sifilis_ibfk_1` FOREIGN KEY (`id_sifilis`) REFERENCES `pacientes` (`id_paciente`);

--
-- Filtros para la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD CONSTRAINT `usuario_ibfk_1` FOREIGN KEY (`id_cargo`) REFERENCES `cargo` (`id_cargo`);

--
-- Filtros para la tabla `vih`
--
ALTER TABLE `vih`
  ADD CONSTRAINT `fk_vih_paciente` FOREIGN KEY (`id_paciente`) REFERENCES `pacientes` (`id_paciente`);

--
-- Filtros para la tabla `vph`
--
ALTER TABLE `vph`
  ADD CONSTRAINT `fk_vph_paciente` FOREIGN KEY (`id_paciente`) REFERENCES `pacientes` (`id_paciente`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
