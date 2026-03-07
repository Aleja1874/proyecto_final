SET FOREIGN_KEY_CHECKS=0;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;


DROP TABLE IF EXISTS `familias`;
CREATE TABLE `familias` (
  `id` int NOT NULL,
  `id_usuario` int DEFAULT NULL,
  `nombres` varchar(100) DEFAULT NULL,
  `apellidos` varchar(100) DEFAULT NULL,
  `direccion` varchar(150) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `numero_hijos` int DEFAULT NULL,
  `ingresos_mensuales` decimal(10,2) DEFAULT NULL,
  `celular` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `familias` (`id`, `id_usuario`, `nombres`, `apellidos`, `direccion`, `telefono`, `numero_hijos`, `ingresos_mensuales`, `celular`) VALUES
(1, 1, 'Alejandra', 'esdrftghj', 'dfgbhnjkm,l.ñ-', '', NULL, NULL, '36575858'),
(2, 26, 'Jose', '', NULL, NULL, NULL, NULL, NULL),
(3, 27, 'Fernando', 'Ramirez', NULL, NULL, NULL, NULL, NULL),
(4, 28, 'wJYHTGf', '', NULL, NULL, NULL, NULL, NULL),
(5, 31, 'dadwadaw', '', NULL, NULL, NULL, NULL, NULL),
(6, 32, 'dwadwadwa', '', NULL, NULL, NULL, NULL, NULL),
(7, 33, 'dwadwadwa', '', NULL, NULL, NULL, NULL, NULL),
(8, 34, 'Alejandra', 'Ramirez Rojas', NULL, NULL, NULL, NULL, NULL),
(9, 35, 'dwadadawd', '', NULL, NULL, NULL, NULL, NULL),
(10, 36, 'dwadwadawdawd', '', NULL, NULL, NULL, NULL, NULL),
(11, 37, 'dwadwadawdawd', '', NULL, NULL, NULL, NULL, NULL),
(12, 38, 'Alejandra', 'Ramirez Rojas', NULL, NULL, NULL, NULL, NULL),
(13, 39, 'pepito', 'perez', NULL, NULL, NULL, NULL, NULL),
(14, 40, 'Jeison', 'Benavides', NULL, NULL, NULL, NULL, NULL),
(15, 40, 'Juana', 'Celis', 'dfgbhnjkm,l.ñ-', '608457744', NULL, NULL, '36575858');


ALTER TABLE `familias`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_usuario` (`id_usuario`);


ALTER TABLE `familias`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;


ALTER TABLE `familias`
  ADD CONSTRAINT `familias_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id`);
SET FOREIGN_KEY_CHECKS=1;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
