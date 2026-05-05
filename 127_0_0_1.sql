-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 05-05-2026 a las 05:27:08
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8 COLLATE utf8_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__bookmark`
--

CREATE TABLE `pma__bookmark` (
  `id` int(10) UNSIGNED NOT NULL,
  `dbase` varchar(255) NOT NULL DEFAULT '',
  `user` varchar(255) NOT NULL DEFAULT '',
  `label` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `query` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Bookmarks';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__central_columns`
--

CREATE TABLE `pma__central_columns` (
  `db_name` varchar(64) NOT NULL,
  `col_name` varchar(64) NOT NULL,
  `col_type` varchar(64) NOT NULL,
  `col_length` text DEFAULT NULL,
  `col_collation` varchar(64) NOT NULL,
  `col_isNull` tinyint(1) NOT NULL,
  `col_extra` varchar(255) DEFAULT '',
  `col_default` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Central list of columns';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__column_info`
--

CREATE TABLE `pma__column_info` (
  `id` int(5) UNSIGNED NOT NULL,
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `column_name` varchar(64) NOT NULL DEFAULT '',
  `comment` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `mimetype` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `transformation` varchar(255) NOT NULL DEFAULT '',
  `transformation_options` varchar(255) NOT NULL DEFAULT '',
  `input_transformation` varchar(255) NOT NULL DEFAULT '',
  `input_transformation_options` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Column information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__designer_settings`
--

CREATE TABLE `pma__designer_settings` (
  `username` varchar(64) NOT NULL,
  `settings_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Settings related to Designer';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__export_templates`
--

CREATE TABLE `pma__export_templates` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL,
  `export_type` varchar(10) NOT NULL,
  `template_name` varchar(64) NOT NULL,
  `template_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved export templates';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__favorite`
--

CREATE TABLE `pma__favorite` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Favorite tables';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__history`
--

CREATE TABLE `pma__history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db` varchar(64) NOT NULL DEFAULT '',
  `table` varchar(64) NOT NULL DEFAULT '',
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp(),
  `sqlquery` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='SQL history for phpMyAdmin';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__navigationhiding`
--

CREATE TABLE `pma__navigationhiding` (
  `username` varchar(64) NOT NULL,
  `item_name` varchar(64) NOT NULL,
  `item_type` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Hidden items of navigation tree';

--
-- Volcado de datos para la tabla `pma__navigationhiding`
--

INSERT INTO `pma__navigationhiding` (`username`, `item_name`, `item_type`, `db_name`, `table_name`) VALUES
('root', 'views', 'group', 'information_schema', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__pdf_pages`
--

CREATE TABLE `pma__pdf_pages` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `page_nr` int(10) UNSIGNED NOT NULL,
  `page_descr` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='PDF relation pages for phpMyAdmin';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__recent`
--

CREATE TABLE `pma__recent` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Recently accessed tables';

--
-- Volcado de datos para la tabla `pma__recent`
--

INSERT INTO `pma__recent` (`username`, `tables`) VALUES
('root', '[{\"db\":\"tareas_app\",\"table\":\"medicos\"},{\"db\":\"tareas_app\",\"table\":\"especialidades\"},{\"db\":\"task_manager_db\",\"table\":\"user\"},{\"db\":\"tareas_app\",\"table\":\"usuarios\"},{\"db\":\"tareas_app\",\"table\":\"tareas\"},{\"db\":\"turnos_medicos_db\",\"table\":\"user\"}]');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__relation`
--

CREATE TABLE `pma__relation` (
  `master_db` varchar(64) NOT NULL DEFAULT '',
  `master_table` varchar(64) NOT NULL DEFAULT '',
  `master_field` varchar(64) NOT NULL DEFAULT '',
  `foreign_db` varchar(64) NOT NULL DEFAULT '',
  `foreign_table` varchar(64) NOT NULL DEFAULT '',
  `foreign_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Relation table';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__savedsearches`
--

CREATE TABLE `pma__savedsearches` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `search_name` varchar(64) NOT NULL DEFAULT '',
  `search_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved searches';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__table_coords`
--

CREATE TABLE `pma__table_coords` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `pdf_page_number` int(11) NOT NULL DEFAULT 0,
  `x` float UNSIGNED NOT NULL DEFAULT 0,
  `y` float UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table coordinates for phpMyAdmin PDF output';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__table_info`
--

CREATE TABLE `pma__table_info` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `display_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__table_uiprefs`
--

CREATE TABLE `pma__table_uiprefs` (
  `username` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `prefs` text NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Tables'' UI preferences';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__tracking`
--

CREATE TABLE `pma__tracking` (
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `version` int(10) UNSIGNED NOT NULL,
  `date_created` datetime NOT NULL,
  `date_updated` datetime NOT NULL,
  `schema_snapshot` text NOT NULL,
  `schema_sql` text DEFAULT NULL,
  `data_sql` longtext DEFAULT NULL,
  `tracking` set('UPDATE','REPLACE','INSERT','DELETE','TRUNCATE','CREATE DATABASE','ALTER DATABASE','DROP DATABASE','CREATE TABLE','ALTER TABLE','RENAME TABLE','DROP TABLE','CREATE INDEX','DROP INDEX','CREATE VIEW','ALTER VIEW','DROP VIEW') DEFAULT NULL,
  `tracking_active` int(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Database changes tracking for phpMyAdmin';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__userconfig`
--

CREATE TABLE `pma__userconfig` (
  `username` varchar(64) NOT NULL,
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `config_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User preferences storage for phpMyAdmin';

--
-- Volcado de datos para la tabla `pma__userconfig`
--

INSERT INTO `pma__userconfig` (`username`, `timevalue`, `config_data`) VALUES
('root', '2026-05-05 03:25:09', '{\"Console\\/Mode\":\"collapse\",\"lang\":\"es\"}');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__usergroups`
--

CREATE TABLE `pma__usergroups` (
  `usergroup` varchar(64) NOT NULL,
  `tab` varchar(64) NOT NULL,
  `allowed` enum('Y','N') NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User groups with configured menu items';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__users`
--

CREATE TABLE `pma__users` (
  `username` varchar(64) NOT NULL,
  `usergroup` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Users and their assignments to user groups';

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `pma__central_columns`
--
ALTER TABLE `pma__central_columns`
  ADD PRIMARY KEY (`db_name`,`col_name`);

--
-- Indices de la tabla `pma__column_info`
--
ALTER TABLE `pma__column_info`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `db_name` (`db_name`,`table_name`,`column_name`);

--
-- Indices de la tabla `pma__designer_settings`
--
ALTER TABLE `pma__designer_settings`
  ADD PRIMARY KEY (`username`);

--
-- Indices de la tabla `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_user_type_template` (`username`,`export_type`,`template_name`);

--
-- Indices de la tabla `pma__favorite`
--
ALTER TABLE `pma__favorite`
  ADD PRIMARY KEY (`username`);

--
-- Indices de la tabla `pma__history`
--
ALTER TABLE `pma__history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`,`db`,`table`,`timevalue`);

--
-- Indices de la tabla `pma__navigationhiding`
--
ALTER TABLE `pma__navigationhiding`
  ADD PRIMARY KEY (`username`,`item_name`,`item_type`,`db_name`,`table_name`);

--
-- Indices de la tabla `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  ADD PRIMARY KEY (`page_nr`),
  ADD KEY `db_name` (`db_name`);

--
-- Indices de la tabla `pma__recent`
--
ALTER TABLE `pma__recent`
  ADD PRIMARY KEY (`username`);

--
-- Indices de la tabla `pma__relation`
--
ALTER TABLE `pma__relation`
  ADD PRIMARY KEY (`master_db`,`master_table`,`master_field`),
  ADD KEY `foreign_field` (`foreign_db`,`foreign_table`);

--
-- Indices de la tabla `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_savedsearches_username_dbname` (`username`,`db_name`,`search_name`);

--
-- Indices de la tabla `pma__table_coords`
--
ALTER TABLE `pma__table_coords`
  ADD PRIMARY KEY (`db_name`,`table_name`,`pdf_page_number`);

--
-- Indices de la tabla `pma__table_info`
--
ALTER TABLE `pma__table_info`
  ADD PRIMARY KEY (`db_name`,`table_name`);

--
-- Indices de la tabla `pma__table_uiprefs`
--
ALTER TABLE `pma__table_uiprefs`
  ADD PRIMARY KEY (`username`,`db_name`,`table_name`);

--
-- Indices de la tabla `pma__tracking`
--
ALTER TABLE `pma__tracking`
  ADD PRIMARY KEY (`db_name`,`table_name`,`version`);

--
-- Indices de la tabla `pma__userconfig`
--
ALTER TABLE `pma__userconfig`
  ADD PRIMARY KEY (`username`);

--
-- Indices de la tabla `pma__usergroups`
--
ALTER TABLE `pma__usergroups`
  ADD PRIMARY KEY (`usergroup`,`tab`,`allowed`);

--
-- Indices de la tabla `pma__users`
--
ALTER TABLE `pma__users`
  ADD PRIMARY KEY (`username`,`usergroup`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pma__column_info`
--
ALTER TABLE `pma__column_info`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pma__history`
--
ALTER TABLE `pma__history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  MODIFY `page_nr` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- Base de datos: `superclasico_db`
--
CREATE DATABASE IF NOT EXISTS `superclasico_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `superclasico_db`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `comment`
--

CREATE TABLE `comment` (
  `id` int(11) NOT NULL,
  `text` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `taskId` int(11) NOT NULL,
  `userId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `comment`
--

INSERT INTO `comment` (`id`, `text`, `createdAt`, `taskId`, `userId`) VALUES
(2, 'Queda poco para terminar el trabajo', '2026-02-27 21:40:57.412', 4, 3),
(4, 'Lo necesitas con urgencia?', '2026-02-27 22:27:43.532', 4, 3),
(5, 'No hay apuro!! Tengo tiempo de sobra 👍', '2026-03-03 03:34:21.606', 4, 8);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `task`
--

CREATE TABLE `task` (
  `id` int(11) NOT NULL,
  `title` varchar(191) NOT NULL,
  `description` varchar(191) NOT NULL,
  `status` varchar(191) NOT NULL DEFAULT 'PENDING',
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `bossId` int(11) NOT NULL,
  `employeeId` int(11) DEFAULT NULL,
  `dueDate` datetime(3) DEFAULT NULL,
  `priority` varchar(191) NOT NULL DEFAULT 'NORMAL'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `task`
--

INSERT INTO `task` (`id`, `title`, `description`, `status`, `createdAt`, `bossId`, `employeeId`, `dueDate`, `priority`) VALUES
(4, 'Controlar stock', 'Revisar cantidades disponibles y avisar cuando falte mercadería.', 'ACCEPTED', '2025-12-23 06:05:17.980', 3, 9, NULL, 'NORMAL');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `email` varchar(191) NOT NULL,
  `password` varchar(191) DEFAULT NULL,
  `name` varchar(191) DEFAULT NULL,
  `role` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `user`
--

INSERT INTO `user` (`id`, `email`, `password`, `name`, `role`) VALUES
(1, 'boss@company.com', '123', 'Mr. Boss', 'BOSS'),
(2, 'employee@company.com', '123', 'John Doe', 'EMPLOYEE'),
(3, 'valentinosalvi20@gmail.com', '$2b$10$efWEiIjMJ0IlZhlHnw8p/.0DIMdkz8omdDdSPgTTaqfEkUbgZyODa', 'Valentino Salvi', 'BOSS'),
(4, 'claudio53@gmail.com', '$2b$10$xBd5J1LhKtUgEZ15gefpjecQH2v/FoqOBtihRJ5mJ/GdkrPDlYZO2', 'Claudio', 'EMPLOYEE'),
(5, 'German92@gmail.com', '$2b$10$xD9SdxWdOtF7TEotLjMK5.gtI9VSzJ7C3/J9/kLhuUHAh0CS3fikC', 'German', 'EMPLOYEE'),
(6, 'Martin15000@gmail.com', '$2b$10$QPFgZpGnCBIW8YmUsaaOtevlUd6eK/k29Q1vPONYA74r.ve7nJYWq', 'Martin', 'EMPLOYEE'),
(7, 'empleador1@gmail.com', '$2b$10$PE7/cYgzs1B70ujGaAQNe.rUQHZWfuIsZwN3vR7lyzCQwiNC1FEN2', 'Juan Pablo', 'EMPLOYEE'),
(8, 'cliente1@gmail.com', '$2b$10$L1SbN87L.W8Eg36A6qFOOukcHvDYv981.oYPDPbKXGgP5l8Vo6eN2', 'Cliente 1', 'CLIENT'),
(9, 'empleador2@gmail.com', '$2b$10$XRSNx.4nHUfF69ySP2USau2qijUT4PQT1O08zJqO4If0iB8QZQbce', 'Empleador 2', 'EMPLOYEE'),
(10, 'lautaromelillo26@gmail.com', '$2b$10$dFzUszxmPrG7Juus4Z7vVOn.2uzby7.EY/YfKXus39p1aKoocj.jq', 'Renato Salvi', 'EMPLOYEE'),
(11, 'paciente1@gmail.com', '$2b$10$fwvzbqnVshR.mWDTz7mJ2.98zfQ0.gqOulteV5jc1/rhxNqV1QKwm', 'Paciente Gustavo', 'EMPLOYEE'),
(12, 'medico1@gmail.com', '$2b$10$/fAawas3o6.W8yZltv5rpe.DuTPwuWa7xGSVqGo/pz4l.ZPdzl2le', 'Medico Gutierrez', 'EMPLOYEE'),
(13, 'medico2@gmail.com', '$2b$10$a5Dw4CenJrCWFRl.Yx4zT.RiPzlUJrRNJ7CDp5uK38ZXXRbUUJ4n6', 'Medico Javier', 'EMPLOYEE'),
(14, 'paciente2@gmail.com', '$2b$10$admPE5CTiy/istqb769xGOCpk9dX4QbbFYNZLVicVJhEOaqGGZiaG', 'Paciente Mariela', 'EMPLOYEE'),
(15, 'medica3@gmail.com', '$2b$10$nLRuL87oFyFkdyXlHEi3Z.HhMrOPJE6jCt9rB1oqcVkxglNr/epU.', 'Medica Paola', 'EMPLOYEE'),
(16, 'pacientesantiago', '$2b$10$mM50cnbyYh.uWl54ghMHfe13kVylF7FgGEmOQ4745.1mAv.tgpPL6', 'Paciente Santiago', 'EMPLOYEE'),
(17, 'paciente4@gmail.com', '$2b$10$PloNFYzQebThS3uaj9gjXuSLryzdGPRTwTXU6fH1T6JJCbQEiJkDC', 'Paciente Tadeo', 'EMPLOYEE'),
(18, 'medico7@gmail.com', '$2b$10$X/Ly.L775bm1bQq.j0jYreSh3VGh32gCZj66uwJZgO6IbGghftXXe', 'Medico Renato', 'EMPLOYEE'),
(19, 'paciente10@gmail.com', '$2b$10$ttLQH20iZqvmzeAqdpZ05OENVN340umyqQ5j7cb51NihRXfL.Vy56', 'Paciente10', 'EMPLOYEE');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `comment`
--
ALTER TABLE `comment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Comment_taskId_fkey` (`taskId`),
  ADD KEY `Comment_userId_fkey` (`userId`);

--
-- Indices de la tabla `task`
--
ALTER TABLE `task`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Task_bossId_fkey` (`bossId`),
  ADD KEY `Task_employeeId_fkey` (`employeeId`);

--
-- Indices de la tabla `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `User_email_key` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `comment`
--
ALTER TABLE `comment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `task`
--
ALTER TABLE `task`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT de la tabla `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `comment`
--
ALTER TABLE `comment`
  ADD CONSTRAINT `Comment_taskId_fkey` FOREIGN KEY (`taskId`) REFERENCES `task` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `Comment_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `user` (`id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `task`
--
ALTER TABLE `task`
  ADD CONSTRAINT `Task_bossId_fkey` FOREIGN KEY (`bossId`) REFERENCES `user` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `Task_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
--
-- Base de datos: `tareas_app`
--
CREATE DATABASE IF NOT EXISTS `tareas_app` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `tareas_app`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `especialidades`
--

CREATE TABLE `especialidades` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `especialidades`
--

INSERT INTO `especialidades` (`id`, `nombre`) VALUES
(3, 'Cardiología'),
(1, 'Clínica médica'),
(4, 'Dermatología'),
(5, 'Ginecología'),
(2, 'Pediatría'),
(6, 'Traumatología');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `medicos`
--

CREATE TABLE `medicos` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `especialidad_id` int(11) NOT NULL,
  `duracion_turno` int(11) DEFAULT 20,
  `horario_inicio` time DEFAULT '08:00:00',
  `horario_fin` time DEFAULT '16:00:00',
  `dias_atencion` varchar(50) DEFAULT '1,2,3,4,5',
  `es_guardia` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `medicos`
--

INSERT INTO `medicos` (`id`, `usuario_id`, `especialidad_id`, `duracion_turno`, `horario_inicio`, `horario_fin`, `dias_atencion`, `es_guardia`) VALUES
(1, 1, 1, 20, '08:00:00', '16:00:00', '1,2,3,4,5', 0),
(2, 2, 2, 20, '08:00:00', '16:00:00', '1,2,3,4,5', 0),
(3, 3, 3, 20, '08:00:00', '16:00:00', '1,2,3,4,5', 0),
(4, 4, 5, 20, '08:00:00', '16:00:00', '1,2,3,4,5', 0),
(5, 5, 6, 20, '08:00:00', '16:00:00', '1,2,3,4,5', 0),
(6, 6, 4, 20, '08:00:00', '16:00:00', '1,2,3,4,5', 0),
(7, 7, 1, 20, '00:00:00', '23:59:59', '0,1,2,3,4,5,6', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `turnos`
--

CREATE TABLE `turnos` (
  `id` int(11) NOT NULL,
  `paciente_id` int(11) NOT NULL,
  `medico_id` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `hora` time NOT NULL,
  `motivo` text DEFAULT NULL,
  `estado` enum('pendiente','confirmado','cancelado','finalizado') DEFAULT 'pendiente',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `turnos`
--

INSERT INTO `turnos` (`id`, `paciente_id`, `medico_id`, `fecha`, `hora`, `motivo`, `estado`, `created_at`) VALUES
(2, 8, 3, '2026-05-20', '15:40:00', 'Dolor en el pecho', 'cancelado', '2026-05-05 02:19:57'),
(3, 8, 4, '2026-09-22', '08:00:00', 'Control rutinario', 'confirmado', '2026-05-05 02:23:19'),
(4, 8, 1, '2026-05-20', '08:40:00', 'Control rutinario', 'confirmado', '2026-05-05 02:27:44'),
(5, 10, 6, '2026-05-14', '11:00:00', 'irritación en la piel', 'pendiente', '2026-05-05 02:44:19'),
(6, 10, 3, '2026-05-13', '09:40:00', 'Control rutinario', 'pendiente', '2026-05-05 02:50:34'),
(7, 8, 2, '2026-05-21', '11:40:00', 'Control rutinario', 'pendiente', '2026-05-05 03:07:53');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `rol` enum('admin','medico','paciente') DEFAULT 'paciente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `username`, `password`, `nombre`, `email`, `rol`) VALUES
(1, 'Clínico', '123', 'Dr. Clínico', NULL, 'medico'),
(2, 'Pediatra', '123', 'Dra. Pediatra', NULL, 'medico'),
(3, 'Cardiólogo', '123', 'Dr. Cardiólogo', NULL, 'medico'),
(4, 'Ginecólogo', '123', 'Dra. Ginecólogo', NULL, 'medico'),
(5, 'Traumatólogo', '123', 'Dr. Traumatólogo', NULL, 'medico'),
(6, 'Dermatólogo', '123', 'Dra. Dermatólogo', NULL, 'medico'),
(7, 'Guardia', '123', 'Dr. Guardia', NULL, 'medico'),
(8, 'paciente', '123', 'Paciente de Prueba', NULL, 'paciente'),
(9, 'Renato Salvi', '123', 'Renato Lautaro Salvi Melillo', 'lautaromelillo26@gmail.com', 'admin'),
(10, 'Tomas Montes', '123', 'Tomas Montes ', 'tomasmontes@gmail.com', 'paciente');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `especialidades`
--
ALTER TABLE `especialidades`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `medicos`
--
ALTER TABLE `medicos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `especialidad_id` (`especialidad_id`);

--
-- Indices de la tabla `turnos`
--
ALTER TABLE `turnos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `paciente_id` (`paciente_id`),
  ADD KEY `medico_id` (`medico_id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `especialidades`
--
ALTER TABLE `especialidades`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `medicos`
--
ALTER TABLE `medicos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `turnos`
--
ALTER TABLE `turnos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `medicos`
--
ALTER TABLE `medicos`
  ADD CONSTRAINT `medicos_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `medicos_ibfk_2` FOREIGN KEY (`especialidad_id`) REFERENCES `especialidades` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `turnos`
--
ALTER TABLE `turnos`
  ADD CONSTRAINT `turnos_ibfk_1` FOREIGN KEY (`paciente_id`) REFERENCES `usuarios` (`id`),
  ADD CONSTRAINT `turnos_ibfk_2` FOREIGN KEY (`medico_id`) REFERENCES `medicos` (`id`);
--
-- Base de datos: `task_manager_db`
--
CREATE DATABASE IF NOT EXISTS `task_manager_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `task_manager_db`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `appointment`
--

CREATE TABLE `appointment` (
  `id` int(11) NOT NULL,
  `dateTime` datetime(3) NOT NULL,
  `status` varchar(191) NOT NULL DEFAULT 'PENDING',
  `reason` text DEFAULT NULL,
  `patientId` int(11) NOT NULL,
  `doctorId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `availability`
--

CREATE TABLE `availability` (
  `id` int(11) NOT NULL,
  `dayOfWeek` int(11) NOT NULL,
  `startTime` varchar(191) NOT NULL,
  `endTime` varchar(191) NOT NULL,
  `doctorId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `email` varchar(191) NOT NULL,
  `password` varchar(191) DEFAULT NULL,
  `name` varchar(191) DEFAULT NULL,
  `role` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `_prisma_migrations`
--

CREATE TABLE `_prisma_migrations` (
  `id` varchar(36) NOT NULL,
  `checksum` varchar(64) NOT NULL,
  `finished_at` datetime(3) DEFAULT NULL,
  `migration_name` varchar(255) NOT NULL,
  `logs` text DEFAULT NULL,
  `rolled_back_at` datetime(3) DEFAULT NULL,
  `started_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `applied_steps_count` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `_prisma_migrations`
--

INSERT INTO `_prisma_migrations` (`id`, `checksum`, `finished_at`, `migration_name`, `logs`, `rolled_back_at`, `started_at`, `applied_steps_count`) VALUES
('1f0ef058-4c05-49a2-a83c-efa2a9667fd3', 'de049be7370498b7bb0452d2d6a84ac2d3ea37c1615f5cbb48cb7c0d6d24f7ec', '2026-03-03 16:13:34.169', '20260303161333_init_medical_system', NULL, NULL, '2026-03-03 16:13:33.898', 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `appointment`
--
ALTER TABLE `appointment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Appointment_patientId_fkey` (`patientId`),
  ADD KEY `Appointment_doctorId_fkey` (`doctorId`);

--
-- Indices de la tabla `availability`
--
ALTER TABLE `availability`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `Availability_doctorId_dayOfWeek_startTime_endTime_key` (`doctorId`,`dayOfWeek`,`startTime`,`endTime`);

--
-- Indices de la tabla `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `User_email_key` (`email`);

--
-- Indices de la tabla `_prisma_migrations`
--
ALTER TABLE `_prisma_migrations`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `appointment`
--
ALTER TABLE `appointment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `availability`
--
ALTER TABLE `availability`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `appointment`
--
ALTER TABLE `appointment`
  ADD CONSTRAINT `Appointment_doctorId_fkey` FOREIGN KEY (`doctorId`) REFERENCES `user` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `Appointment_patientId_fkey` FOREIGN KEY (`patientId`) REFERENCES `user` (`id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `availability`
--
ALTER TABLE `availability`
  ADD CONSTRAINT `Availability_doctorId_fkey` FOREIGN KEY (`doctorId`) REFERENCES `user` (`id`) ON UPDATE CASCADE;
--
-- Base de datos: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
--
-- Base de datos: `turnos_medicos_db`
--
CREATE DATABASE IF NOT EXISTS `turnos_medicos_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `turnos_medicos_db`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `appointment`
--

CREATE TABLE `appointment` (
  `id` int(11) NOT NULL,
  `dateTime` datetime(3) NOT NULL,
  `status` varchar(191) NOT NULL DEFAULT 'PENDING',
  `reason` text DEFAULT NULL,
  `patientId` int(11) NOT NULL,
  `doctorId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `appointment`
--

INSERT INTO `appointment` (`id`, `dateTime`, `status`, `reason`, `patientId`, `doctorId`, `createdAt`) VALUES
(1, '2026-10-27 13:00:00.000', 'PENDING', 'Pubalgia', 2, 7, '2026-03-31 05:50:36.549'),
(2, '2026-05-12 15:00:00.000', 'PENDING', 'Dolor en la garganta', 2, 10, '2026-03-31 05:52:01.851'),
(3, '2026-04-29 18:00:00.000', 'PENDING', 'Dolor de cabeza ', 2, 8, '2026-03-31 05:52:27.254'),
(4, '2031-01-07 20:30:00.000', 'PENDING', 'Dolor de abdomen', 2, 11, '2026-03-31 05:53:03.864'),
(5, '2026-10-26 19:00:00.000', 'ATTENDED', 'esguince de tobillo ', 2, 9, '2026-03-31 05:53:52.208'),
(6, '2026-10-01 12:00:00.000', 'PENDING', 'dolor en el pecho', 3, 7, '2026-03-31 05:55:21.972'),
(7, '2029-05-28 16:00:00.000', 'PENDING', 'Dolor en la rodilla ', 3, 8, '2026-03-31 05:57:06.532'),
(8, '2026-05-06 19:00:00.000', 'PENDING', 'problemas cardiacos', 3, 11, '2026-03-31 05:57:29.645'),
(9, '2026-05-06 16:00:00.000', 'PENDING', 'contusión en la cabeza', 4, 7, '2026-03-31 05:58:49.634'),
(10, '2026-08-26 18:00:00.000', 'PENDING', 'problemas respiratorios ', 4, 10, '2026-03-31 05:59:16.615'),
(11, '2026-08-04 15:00:00.000', 'PENDING', 'Corte en la cara', 4, 11, '2026-03-31 06:00:11.817'),
(12, '2026-05-07 12:00:00.000', 'PENDING', 'Dolor de espalda', 5, 8, '2026-03-31 06:00:55.686'),
(13, '2026-11-16 16:00:00.000', 'PENDING', 'problemas hepaticos', 5, 11, '2026-03-31 06:01:36.396'),
(14, '2026-11-25 19:00:00.000', 'PENDING', 'Desmayo repentino', 5, 9, '2026-03-31 06:02:09.040'),
(16, '2026-04-28 19:30:00.000', 'PENDING', 'dolor en la panza', 6, 8, '2026-03-31 06:03:05.393'),
(17, '2026-09-20 12:00:00.000', 'PENDING', 'vomito y mareos', 6, 11, '2026-03-31 06:03:24.940'),
(18, '2030-04-29 12:00:00.000', 'PENDING', 'Dolor de panza \n', 2, 10, '2026-03-31 06:39:28.074'),
(19, '2026-05-12 17:30:00.000', 'PENDING', 'Dolor de panza', 4, 10, '2026-03-31 18:11:45.945'),
(21, '2026-04-08 14:00:00.000', 'PENDING', 'Dolor agudo en el pecho ', 4, 11, '2026-03-31 18:17:32.675'),
(22, '2035-06-11 14:00:00.000', 'CANCELLED', 'Mareos y dolor intenso en la cabeza', 2, 9, '2026-03-31 18:26:25.624'),
(23, '2029-06-19 18:00:00.000', 'PENDING', 'cancer', 2, 7, '2026-03-31 18:29:17.834');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `availability`
--

CREATE TABLE `availability` (
  `id` int(11) NOT NULL,
  `dayOfWeek` int(11) NOT NULL,
  `startTime` varchar(191) NOT NULL,
  `endTime` varchar(191) NOT NULL,
  `doctorId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `availability`
--

INSERT INTO `availability` (`id`, `dayOfWeek`, `startTime`, `endTime`, `doctorId`) VALUES
(44, 1, '09:00', '18:00', 7),
(43, 2, '09:00', '18:00', 7),
(40, 3, '09:00', '18:00', 7),
(41, 4, '09:00', '18:00', 7),
(42, 5, '09:00', '18:00', 7),
(58, 1, '09:00', '18:00', 8),
(59, 2, '09:00', '18:00', 8),
(62, 3, '09:00', '18:00', 8),
(60, 4, '09:00', '18:00', 8),
(61, 5, '09:00', '18:00', 8),
(67, 1, '09:00', '18:00', 9),
(68, 2, '09:00', '18:00', 9),
(69, 3, '09:00', '18:00', 9),
(70, 4, '09:00', '18:00', 9),
(71, 5, '09:00', '18:00', 9),
(80, 1, '09:00', '18:00', 10),
(76, 2, '09:00', '18:00', 10),
(77, 3, '09:00', '18:00', 10),
(78, 4, '09:00', '18:00', 10),
(79, 5, '09:00', '18:00', 10),
(49, 1, '09:00', '18:00', 11),
(50, 2, '09:00', '18:00', 11),
(51, 3, '09:00', '18:00', 11),
(52, 4, '09:00', '18:00', 11),
(53, 5, '09:00', '18:00', 11);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `email` varchar(191) NOT NULL,
  `password` varchar(191) DEFAULT NULL,
  `name` varchar(191) DEFAULT NULL,
  `role` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `approved` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `user`
--

INSERT INTO `user` (`id`, `email`, `password`, `name`, `role`, `createdAt`, `approved`) VALUES
(1, 'lautaromelillo26@gmail.com', '$2b$10$vqnQTp70Fjls1oCmakcRpe5Pwig9O8qMXAo6WxQkQFHPgSUE8iZN.', 'Renato Salvi', 'ADMIN', '2026-03-31 05:35:51.839', 1),
(2, 'paciente1@gmail.com', '$2b$10$FiBon.HYMh4H3tPVuT5.8.5JTbZdgH9vM/Ih8IwIoDTdedLbxxPd2', 'Paciente 1', 'PATIENT', '2026-03-31 05:36:50.462', 1),
(3, 'paciente2@gmail.com', '$2b$10$q044ll0A3xnjKAOVj4Be.OqcG4rosKG7QoiBNH2yILxPukF3lf7Zq', 'Paciente 2', 'PATIENT', '2026-03-31 05:37:18.296', 1),
(4, 'paciente3@gmail.com', '$2b$10$AusddpiroEDJkyGQFy9EYuM2pRIt5SW99GePRp3zE2Dv1CjBruhFW', 'Paciente 3', 'PATIENT', '2026-03-31 05:37:40.183', 1),
(5, 'paciente4@gmail.com', '$2b$10$RY65BSKk0M5OeBrRoefzS.L3UGw3iv1ZnsDKENErc1G79mOBUZbj6', 'Paciente 4', 'PATIENT', '2026-03-31 05:38:05.977', 1),
(6, 'paciente5@gmail.com', '$2b$10$kIPFyylnx2C.h/aoXvrZK.8a8Kv0kwrYn88FRqR2FG0x4tC41C3uu', 'Paciente 5', 'PATIENT', '2026-03-31 05:38:26.079', 1),
(7, 'medico1@gmail.com', '$2b$10$48kaggGBNVvI/7xGygehCuvmjHFTk6/mGQ1pBmZkr6JqN5m1pDyky', 'Medico 1', 'DOCTOR', '2026-03-31 05:38:53.009', 1),
(8, 'medico2@gmail.com', '$2b$10$c.UoNyrZtXYEeg662Bi70uqYwEKBAXDGhraRs0fClseUQ.su0D2HC', 'Medico 2', 'DOCTOR', '2026-03-31 05:39:24.718', 1),
(9, 'medico3@gmail.com', '$2b$10$w3NVpoO3ZjrDF6iS7nHQdOaSFRJ14D3knXufs7GvP9iAthCPkqsYa', 'Medico 3 ', 'DOCTOR', '2026-03-31 05:39:41.282', 1),
(10, 'medico4@gmail.com', '$2b$10$iwECdyt/5pvJE/UDvp9dS.6fCRwKXqpCYNvoqxxtabdnqyJ6Pwi/y', 'Medico 4', 'DOCTOR', '2026-03-31 05:39:56.320', 1),
(11, 'medico5@gmail.com', '$2b$10$N9yP0I9GFAYdMXnf.eAi5.boBk5RZIII21dchOMEWcMWaNvRmkt5W', 'Medico 5', 'DOCTOR', '2026-03-31 05:40:09.077', 1),
(13, 'admin2@gmail.com', '$2b$10$oRzftSSR4WPkb4hsY5tXrOBM8tmYvwECLzjwh19CdLhOB5fGZ45R6', 'Admin 2', 'ADMIN', '2026-03-31 06:08:18.052', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `_prisma_migrations`
--

CREATE TABLE `_prisma_migrations` (
  `id` varchar(36) NOT NULL,
  `checksum` varchar(64) NOT NULL,
  `finished_at` datetime(3) DEFAULT NULL,
  `migration_name` varchar(255) NOT NULL,
  `logs` text DEFAULT NULL,
  `rolled_back_at` datetime(3) DEFAULT NULL,
  `started_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `applied_steps_count` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `_prisma_migrations`
--

INSERT INTO `_prisma_migrations` (`id`, `checksum`, `finished_at`, `migration_name`, `logs`, `rolled_back_at`, `started_at`, `applied_steps_count`) VALUES
('3d351f41-49f7-4328-a280-ca4ae0fa7eae', 'de049be7370498b7bb0452d2d6a84ac2d3ea37c1615f5cbb48cb7c0d6d24f7ec', '2026-03-31 05:15:47.168', '20260303161333_init_medical_system', NULL, NULL, '2026-03-31 05:15:46.694', 1),
('e0c5dc9a-84f8-4174-bc62-6fd96bcd4200', '3bebd9ae1e255f3b3c8ee0f12014fb640dc67a0f5c1270e69549ce8e3383393a', '2026-03-31 05:15:47.925', '20260331051547_add_user_approval', NULL, NULL, '2026-03-31 05:15:47.908', 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `appointment`
--
ALTER TABLE `appointment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Appointment_patientId_fkey` (`patientId`),
  ADD KEY `Appointment_doctorId_fkey` (`doctorId`);

--
-- Indices de la tabla `availability`
--
ALTER TABLE `availability`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `Availability_doctorId_dayOfWeek_startTime_endTime_key` (`doctorId`,`dayOfWeek`,`startTime`,`endTime`);

--
-- Indices de la tabla `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `User_email_key` (`email`);

--
-- Indices de la tabla `_prisma_migrations`
--
ALTER TABLE `_prisma_migrations`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `appointment`
--
ALTER TABLE `appointment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de la tabla `availability`
--
ALTER TABLE `availability`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT de la tabla `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `appointment`
--
ALTER TABLE `appointment`
  ADD CONSTRAINT `Appointment_doctorId_fkey` FOREIGN KEY (`doctorId`) REFERENCES `user` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `Appointment_patientId_fkey` FOREIGN KEY (`patientId`) REFERENCES `user` (`id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `availability`
--
ALTER TABLE `availability`
  ADD CONSTRAINT `Availability_doctorId_fkey` FOREIGN KEY (`doctorId`) REFERENCES `user` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
