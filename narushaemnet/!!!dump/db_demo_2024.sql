-- phpMyAdmin SQL Dump
-- База данных: db_demo_2024
-- Портал «Нарушениям.Нет» — Демоэкзамен 2024

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

CREATE DATABASE IF NOT EXISTS `db_demo_2024` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `db_demo_2024`;

-- --------------------------------------------------------

DROP TABLE IF EXISTS `declaration`;
DROP TABLE IF EXISTS `status`;
DROP TABLE IF EXISTS `users`;
DROP TABLE IF EXISTS `roles`;
DROP TABLE IF EXISTS `application`;
DROP TABLE IF EXISTS `user`;

CREATE TABLE `user` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `surname` varchar(50) NOT NULL,
  `name` varchar(50) NOT NULL,
  `patronymic` varchar(50) NOT NULL,
  `login` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(50) NOT NULL DEFAULT 'Пользователь',
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `login` (`login`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

CREATE TABLE `application` (
  `application_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `number` varchar(50) NOT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'Новый',
  `number_car` varchar(50) NOT NULL,
  `message` text NOT NULL,
  PRIMARY KEY (`application_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `application_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Нормализованная структура "как на доске"
-- roles -> users -> declaration -> status
-- --------------------------------------------------------

CREATE TABLE `roles` (
  `idrole` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`idrole`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `status` (
  `idstatus` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`idstatus`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `users` (
  `iduser` int(11) NOT NULL AUTO_INCREMENT,
  `surname` varchar(50) NOT NULL,
  `name` varchar(50) NOT NULL,
  `patronomic` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `mail` varchar(100) NOT NULL,
  `login` varchar(50) NOT NULL,
  `pass` varchar(255) NOT NULL,
  `idrole` int(11) NOT NULL,
  PRIMARY KEY (`iduser`),
  UNIQUE KEY `login` (`login`),
  KEY `idrole` (`idrole`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`idrole`) REFERENCES `roles` (`idrole`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `declaration` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `autonumber` varchar(50) NOT NULL,
  `description` text NOT NULL,
  `iduser` int(11) NOT NULL,
  `idstatus` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `iduser` (`iduser`),
  KEY `idstatus` (`idstatus`),
  CONSTRAINT `declaration_ibfk_1` FOREIGN KEY (`iduser`) REFERENCES `users` (`iduser`) ON DELETE CASCADE,
  CONSTRAINT `declaration_ibfk_2` FOREIGN KEY (`idstatus`) REFERENCES `status` (`idstatus`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Данные: администратор (логин copp, пароль password)
-- --------------------------------------------------------

INSERT INTO `user` (`user_id`, `surname`, `name`, `patronymic`, `login`, `email`, `phone`, `password`, `role`) VALUES
(1, 'Админов', 'Админ', 'Админович', 'copp', 'admin@narushaemnet.ru', '+79000000000', 'password', 'Администратор'),
(2, 'Иванов', 'Иван', 'Иванович', 'ivanov', 'ivanov@mail.ru', '+79111111111', 'user123', 'Пользователь');

INSERT INTO `application` (`application_id`, `user_id`, `number`, `status`, `number_car`, `message`) VALUES
(1, 2, '10234', 'Новый', 'А123BC77', 'Автомобиль проехал на красный свет на перекрёстке ул. Ленина / ул. Мира.'),
(2, 2, '38471', 'Подтвержден', 'В456КХ199', 'Нарушение скоростного режима в жилой зоне.'),
(3, 2, '55902', 'Отменен', 'К789МН50', 'Неправильная парковка на тротуаре (заявка отклонена).');

INSERT INTO `roles` (`idrole`, `name`) VALUES
(1, 'admin'),
(2, 'user');

INSERT INTO `status` (`idstatus`, `name`) VALUES
(1, 'новое'),
(2, 'подтверждено'),
(3, 'отклонено');

INSERT INTO `users` (`iduser`, `surname`, `name`, `patronomic`, `username`, `phone`, `mail`, `login`, `pass`, `idrole`) VALUES
(1, 'Админов', 'Админ', 'Админович', 'Администратор', '+79000000000', 'admin@narushaemnet.ru', 'copp', 'password', 1),
(2, 'Иванов', 'Иван', 'Иванович', 'Иван Иванов', '+79111111111', 'ivanov@mail.ru', 'ivanov', 'user123', 2);

INSERT INTO `declaration` (`id`, `autonumber`, `description`, `iduser`, `idstatus`) VALUES
(1, 'А123BC77', 'Автомобиль проехал на красный свет на перекрёстке ул. Ленина / ул. Мира.', 2, 1),
(2, 'В456КХ199', 'Нарушение скоростного режима в жилой зоне.', 2, 2),
(3, 'К789МН50', 'Неправильная парковка на тротуаре (заявка отклонена).', 2, 3);

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
