SET FOREIGN_KEY_CHECKS=0;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;


DROP TABLE IF EXISTS `icbf`;
CREATE TABLE `icbf` (
  `id` int NOT NULL,
  `id_usuario` int DEFAULT NULL,
  `nombre_funcionario` varchar(100) DEFAULT NULL,
  `cargo` varchar(100) DEFAULT NULL,
  `sede` varchar(100) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `icbf` (`id`, `id_usuario`, `nombre_funcionario`, `cargo`, `sede`, `telefono`) VALUES
(1, 8, 'Andrés Felipe Castro', 'Profesional', 'Bogotá', '6019876543'),
(2, 20, 'Carlos Eduardo Ruiz', 'Trabajador Social', 'Bogotá', '6023452222'),
(3, 21, 'Diana Patricia Mora', 'Psicóloga', 'Antioquia', '6034563333'),
(4, 22, 'Fernando López', 'Defensor de Familia', 'Antioquia', '6045674444'),
(5, 23, 'Gloria Inés Ramírez', 'Nutricionista', 'Cundinamarca', '6056785555'),
(6, 24, 'Héctor Fabio Torres', 'Abogado', 'Antioquia', '6067896666');


ALTER TABLE `icbf`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_usuario` (`id_usuario`);


ALTER TABLE `icbf`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;


ALTER TABLE `icbf`
  ADD CONSTRAINT `icbf_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id`);
SET FOREIGN_KEY_CHECKS=1;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
