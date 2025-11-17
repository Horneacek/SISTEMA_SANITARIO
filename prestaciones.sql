-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 17-11-2025 a las 16:10:34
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
-- Base de datos: `prestaciones`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `biblioteca`
--

CREATE TABLE `biblioteca` (
  `id` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `fecha` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `biblioteca_files`
--

CREATE TABLE `biblioteca_files` (
  `id` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `fecha` date NOT NULL,
  `file_path` varchar(512) NOT NULL,
  `rows_count` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `biblioteca_files`
--

INSERT INTO `biblioteca_files` (`id`, `nombre`, `fecha`, `file_path`, `rows_count`, `created_at`) VALUES
(5, 'Andre', '1111-02-12', 'storage/biblioteca/andre_1111-02-12_20251006_155224.csv', 1, '2025-10-06 13:52:24');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `biblioteca_snapshot`
--

CREATE TABLE `biblioteca_snapshot` (
  `id` int(11) NOT NULL,
  `biblioteca_id` int(11) NOT NULL,
  `data` mediumtext NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `operativo`
--

CREATE TABLE `operativo` (
  `id` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `barrio` varchar(50) NOT NULL,
  `localidad` varchar(50) NOT NULL,
  `glucemia` int(10) NOT NULL,
  `mamografia` int(10) NOT NULL,
  `toma_presion` int(10) NOT NULL,
  `auh` int(10) NOT NULL,
  `v_antigripal` int(10) NOT NULL,
  `v_calendario` int(10) NOT NULL,
  `v_covid` int(10) NOT NULL,
  `pos_vih` int(10) NOT NULL,
  `pos_sifilis` int(10) NOT NULL,
  `antirrabica_perros` int(10) NOT NULL,
  `antirrabica_gatos` int(10) NOT NULL,
  `castracion` int(10) NOT NULL,
  `imp_colocados` int(10) NOT NULL,
  `imp_retirados` int(10) NOT NULL,
  `autonoma_vph` int(10) NOT NULL,
  `evacopa` int(10) NOT NULL,
  `dengue_manzanas` int(10) NOT NULL,
  `dengue_casas` int(10) NOT NULL,
  `dengue_personas` int(10) NOT NULL,
  `dengue_febriles` int(10) NOT NULL,
  `dengue_criaderos` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `operativo`
--

INSERT INTO `operativo` (`id`, `fecha`, `barrio`, `localidad`, `glucemia`, `mamografia`, `toma_presion`, `auh`, `v_antigripal`, `v_calendario`, `v_covid`, `pos_vih`, `pos_sifilis`, `antirrabica_perros`, `antirrabica_gatos`, `castracion`, `imp_colocados`, `imp_retirados`, `autonoma_vph`, `evacopa`, `dengue_manzanas`, `dengue_casas`, `dengue_personas`, `dengue_febriles`, `dengue_criaderos`) VALUES
(34, '2025-10-06', 'Plaza San Justo', 'CIUDAD EVITA', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0),
(35, '2025-11-05', 'barrio esperanza', 'Virrey del Pino', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `operativos`
--

CREATE TABLE `operativos` (
  `id` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `localidad` varchar(100) NOT NULL,
  `barrio` varchar(100) NOT NULL,
  `nombre` varchar(150) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `operativos`
--

INSERT INTO `operativos` (`id`, `fecha`, `localidad`, `barrio`, `nombre`, `created_at`) VALUES
(1, '2025-09-24', 'Gonzalez Catan', 'tizon', NULL, '2025-09-24 13:44:29'),
(2, '2025-09-24', 'Gonzalez Catan', 'esperanza', NULL, '2025-09-24 15:42:11'),
(3, '2025-09-29', 'Ciudad Evita', 'Plaza Catan', NULL, '2025-09-29 15:57:31'),
(4, '2025-10-01', 'CIUDAD EVITA', 'Club 25 de mayo', NULL, '2025-10-01 12:59:02'),
(5, '2025-10-01', 'CIUDAD EVITA', 'Plaza Catan', NULL, '2025-10-01 13:12:49'),
(6, '2025-11-05', 'San Justo', 'barrio esperanza', NULL, '2025-11-05 13:38:58'),
(7, '2025-11-12', 'virrey del pino', 'barrio esperanza', NULL, '2025-11-12 13:20:16'),
(8, '2025-11-17', 'Gonzalez Catan', 'dd', NULL, '2025-11-17 14:04:08'),
(9, '2025-11-17', 'Gonzalez Catan', 'barrio esperanza', NULL, '2025-11-17 14:54:50'),
(10, '2025-11-17', 'd', 'barrio esperanza', NULL, '2025-11-17 14:55:21');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `promotor`
--

CREATE TABLE `promotor` (
  `id` int(11) NOT NULL,
  `usuario` varchar(50) NOT NULL,
  `contrasena` varchar(50) NOT NULL,
  `dni` int(8) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

--
-- Volcado de datos para la tabla `promotor`
--

INSERT INTO `promotor` (`id`, `usuario`, `contrasena`, `dni`, `nombre`, `apellido`) VALUES
(1, 'juli', 'julidiaz', 35754276, 'Julieta', 'Diaz'),
(4, 'thiago36c', '1234', 47792457, 'thiago', 'franco');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rvacunas`
--

CREATE TABLE `rvacunas` (
  `id_vacuna` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `rvacunas`
--

INSERT INTO `rvacunas` (`id_vacuna`, `nombre`) VALUES
(1, 'Antigripal'),
(2, 'Calendario'),
(3, 'PV Adultos'),
(4, 'Covid'),
(6, 'Fiebre Amarilla'),
(7, 'Doble Viral');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `seccion1`
--

CREATE TABLE `seccion1` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `fecha` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `dni` int(8) NOT NULL,
  `fecha_nac` date NOT NULL,
  `email` varchar(100) NOT NULL,
  `telefono` int(10) NOT NULL,
  `fecha` date NOT NULL,
  `barrio` varchar(50) NOT NULL,
  `localidad` varchar(50) NOT NULL,
  `operativo` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id`, `nombre`, `apellido`, `dni`, `fecha_nac`, `email`, `telefono`, `fecha`, `barrio`, `localidad`, `operativo`) VALUES
(57, 'andre', 'Perez', 42124532, '0121-12-01', 'ignaciocarde@gmail.com', 1123117443, '2025-10-06', 'Plaza San Justo', 'CIUDAD EVITA', 'dengue_manzanas'),
(58, 'facundo', 'tototo', 52757, '2025-10-31', 'nacholoose@gmail.com', 1127358113, '2025-11-05', 'barrio esperanza', 'Virrey del Pino', 'evacopa');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vacunados`
--

CREATE TABLE `vacunados` (
  `id` int(11) NOT NULL,
  `dni` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `vacuna` varchar(50) NOT NULL,
  `fecha` date NOT NULL,
  `localidad` varchar(100) NOT NULL,
  `barrio` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `operativo_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `vacunados`
--

INSERT INTO `vacunados` (`id`, `dni`, `nombre`, `apellido`, `vacuna`, `fecha`, `localidad`, `barrio`, `created_at`, `operativo_id`) VALUES
(9, 47792457, 'thiago', 'franco', 'calendario', '2025-09-24', 'Gonzalez Catan', 'esperanza', '2025-09-24 15:42:11', 2),
(10, 47783123, 'lucas', 'acosta', 'calendario', '2025-09-24', 'Gonzalez Catan', 'esperanza', '2025-09-24 15:44:18', 2),
(14, 52757, 'facundo', 'tototo', 'calendario', '2025-11-05', 'San Justo', 'barrio esperanza', '2025-11-05 13:38:58', 6),
(15, 12458569, 'joaquin', 'tototo', 'calendario', '2025-11-12', 'virrey del pino', 'barrio esperanza', '2025-11-12 13:20:16', 7),
(16, 0, 's', 's', 'covid', '2025-11-17', 'Gonzalez Catan', 'dd', '2025-11-17 14:04:08', 8),
(17, 52757, 'facundo', 'tototo', 'd_viral', '2025-11-17', 'Gonzalez Catan', 'barrio esperanza', '2025-11-17 14:54:50', 9),
(18, 12458569, 'joaquin', 'tototo', 'f_amarilla', '2025-11-17', 'd', 'barrio esperanza', '2025-11-17 14:55:21', 10);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vacunas`
--

CREATE TABLE `vacunas` (
  `id` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `barrio` varchar(50) NOT NULL,
  `localidad` varchar(50) NOT NULL,
  `v_antigripal` int(1) NOT NULL,
  `v_calendario` int(1) NOT NULL,
  `v_covid` int(1) NOT NULL,
  `pv_adultos` int(1) NOT NULL,
  `f_amarilla` int(1) NOT NULL,
  `d_viral` int(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `vacunas`
--

INSERT INTO `vacunas` (`id`, `fecha`, `barrio`, `localidad`, `v_antigripal`, `v_calendario`, `v_covid`, `pv_adultos`, `f_amarilla`, `d_viral`) VALUES
(7, '2025-09-24', 'esperanza', 'Gonzalez Catan', 0, 2, 0, 0, 0, 0),
(11, '2025-11-05', 'barrio esperanza', 'San Justo', 0, 1, 0, 0, 0, 0),
(12, '2025-11-12', 'barrio esperanza', 'virrey del pino', 0, 1, 0, 0, 0, 0),
(13, '2025-11-17', 'dd', 'Gonzalez Catan', 0, 0, 1, 0, 0, 0),
(14, '2025-11-17', 'barrio esperanza', 'Gonzalez Catan', 0, 0, 0, 0, 0, 1),
(15, '2025-11-17', 'barrio esperanza', 'd', 0, 0, 0, 0, 1, 0);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `biblioteca`
--
ALTER TABLE `biblioteca`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `biblioteca_files`
--
ALTER TABLE `biblioteca_files`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_nombre_fecha` (`nombre`,`fecha`);

--
-- Indices de la tabla `biblioteca_snapshot`
--
ALTER TABLE `biblioteca_snapshot`
  ADD PRIMARY KEY (`id`),
  ADD KEY `biblioteca_id` (`biblioteca_id`);

--
-- Indices de la tabla `operativo`
--
ALTER TABLE `operativo`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id` (`id`),
  ADD KEY `fecha` (`fecha`,`barrio`,`localidad`),
  ADD KEY `fecha_2` (`fecha`,`barrio`,`localidad`),
  ADD KEY `fecha_3` (`fecha`,`barrio`,`localidad`);

--
-- Indices de la tabla `operativos`
--
ALTER TABLE `operativos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_operativo` (`fecha`,`localidad`,`barrio`),
  ADD KEY `idx_fecha` (`fecha`);

--
-- Indices de la tabla `promotor`
--
ALTER TABLE `promotor`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `rvacunas`
--
ALTER TABLE `rvacunas`
  ADD PRIMARY KEY (`id_vacuna`);

--
-- Indices de la tabla `seccion1`
--
ALTER TABLE `seccion1`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `vacunados`
--
ALTER TABLE `vacunados`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_vacunado` (`dni`,`fecha`,`vacuna`),
  ADD KEY `idx_fecha` (`fecha`),
  ADD KEY `idx_dni` (`dni`),
  ADD KEY `idx_operativo` (`operativo_id`);

--
-- Indices de la tabla `vacunas`
--
ALTER TABLE `vacunas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id` (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `biblioteca`
--
ALTER TABLE `biblioteca`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `biblioteca_files`
--
ALTER TABLE `biblioteca_files`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `biblioteca_snapshot`
--
ALTER TABLE `biblioteca_snapshot`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `operativo`
--
ALTER TABLE `operativo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT de la tabla `operativos`
--
ALTER TABLE `operativos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `promotor`
--
ALTER TABLE `promotor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `rvacunas`
--
ALTER TABLE `rvacunas`
  MODIFY `id_vacuna` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `seccion1`
--
ALTER TABLE `seccion1`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- AUTO_INCREMENT de la tabla `vacunados`
--
ALTER TABLE `vacunados`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de la tabla `vacunas`
--
ALTER TABLE `vacunas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `biblioteca_snapshot`
--
ALTER TABLE `biblioteca_snapshot`
  ADD CONSTRAINT `fk_bib_snap` FOREIGN KEY (`biblioteca_id`) REFERENCES `biblioteca` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `vacunados`
--
ALTER TABLE `vacunados`
  ADD CONSTRAINT `fk_vacunados_operativo` FOREIGN KEY (`operativo_id`) REFERENCES `operativos` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
