-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3306
-- Время создания: Мар 28 2026 г., 14:14
-- Версия сервера: 8.0.30
-- Версия PHP: 8.1.9

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `security7`
--

-- --------------------------------------------------------

--
-- Структура таблицы `comments`
--

CREATE TABLE `comments` (
  `Id` int NOT NULL COMMENT 'Код',
  `IdUser` int NOT NULL COMMENT 'Код пользователя',
  `IdPost` int NOT NULL COMMENT 'Код поста',
  `Messages` varchar(1000) NOT NULL COMMENT 'Сообщение'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Структура таблицы `logs`
--

CREATE TABLE `logs` (
  `Id` int NOT NULL,
  `Ip` varchar(255) NOT NULL,
  `IdUser` int NOT NULL,
  `Date` datetime NOT NULL,
  `TimeOnline` time NOT NULL,
  `Event` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Дамп данных таблицы `logs`
--

INSERT INTO `logs` (`Id`, `Ip`, `IdUser`, `Date`, `TimeOnline`, `Event`) VALUES
(1, '127.0.0.1', 1, '2026-03-28 09:19:14', '00:00:00', 'Пользователь admin авторизовался'),
(2, '127.0.0.1', 1, '2026-03-28 09:20:46', '00:01:32', 'Пользователь admin вышел'),
(3, '127.0.0.1', 1, '2026-03-28 09:21:05', '00:00:00', 'Пользователь admin авторизовался'),
(4, '127.0.0.1', 1, '2026-03-28 09:25:31', '00:04:26', 'Пользователь admin вышел'),
(5, '127.0.0.1', 1, '2026-03-28 13:54:14', '00:00:00', 'Пользователь admin авторизовался'),
(6, '127.0.0.1', 1, '2026-03-28 14:02:03', '00:07:49', 'Пользователь admin вышел'),
(7, '127.0.0.1', 1, '2026-03-28 14:02:11', '00:00:00', 'Пользователь admin авторизовался'),
(8, '127.0.0.1', 1, '2026-03-28 14:02:18', '00:00:07', 'Пользователь admin вышел'),
(9, '127.0.0.1', 8, '2026-03-28 14:02:29', '00:00:00', 'Пользователь user авторизовался'),
(10, '127.0.0.1', 8, '2026-03-28 14:06:53', '00:04:24', 'Пользователь user вышел'),
(11, '127.0.0.1', 8, '2026-03-28 14:06:59', '00:00:00', 'Пользователь user авторизовался'),
(12, '127.0.0.1', 8, '2026-03-28 14:07:38', '00:00:39', 'Пользователь user вышел'),
(13, '127.0.0.1', 24, '2026-03-28 14:07:52', '00:00:00', 'Пользователь KrisGo зарегистрировался'),
(14, '127.0.0.1', 24, '2026-03-28 14:07:54', '00:00:02', 'Пользователь KrisGo вышел'),
(15, '127.0.0.1', 1, '2026-03-28 14:08:00', '00:00:00', 'Пользователь admin авторизовался'),
(16, '127.0.0.1', 1, '2026-03-28 14:09:24', '00:01:24', 'Пользователь admin вышел'),
(17, '127.0.0.1', 1, '2026-03-28 14:12:50', '00:00:00', 'Пользователь admin авторизовался');

-- --------------------------------------------------------

--
-- Структура таблицы `news`
--

CREATE TABLE `news` (
  `id` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `text` varchar(1000) NOT NULL,
  `img` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Дамп данных таблицы `news`
--

INSERT INTO `news` (`id`, `title`, `text`, `img`) VALUES
(1, 'Внимание! Режим работы на 11 и 12 сентября 2020 г.', '11.09.2020 г. (пятница) занятия проводятся по расписанию звонков «пара-час». 12.09.2020 г. (суббота) занятия проводятся в дистанционном формате (в техникум приходить не нужно).', './img/img831.jpg\r\n'),
(2, 'Продолжается прием на заочное обучение', 'Пермский авиационный техникум продолжает прием документов на заочное обучение по специальностям «Производство авиационных двигателей», «Технология машиностроения», «Управление качеством продукции, процессов и услуг (по отраслям)» и «Прикладная информатика (по отраслям)».\r\n\r\nДокументы принимаются до 15 сентября 2020 г. включительно с 15:00 до 17:00. При себе иметь оригиналы и копии паспорта, документа об образовании, ИНН, СНИЛС и фотографии. Справки по телефону (342) 212-14-92.', './img/img830.jpg\r\n'),
(3, 'Расписание звонков', 'Расписание звонков в разных корпусах (Корпус А (1-2 и 3 этаж), Корпус В, Корпус С)\r\n<a href=\"./documents/Расписание звонков.docx\">Скачать</a>', './img/img831.jpg'),
(4, 'Основные принципы построения безопасных сайтов. Понятие безопасности приложений и классификация опасностей', 'Основные принципы построения безопасных сайтов. Понятие безопасности приложений и классификация опасностей\r\n<a href=\"./documents/1.docx\">Скачать</a>', './img/docx.png'),
(5, 'Источники угроз информационной безопасности и меры по их предотвращению', 'Источники угроз информационной безопасности и меры по их предотвращению\r\n<a href=\"./documents/2.doc\">Скачать</a>', './img/docx.png'),
(6, 'Регламенты и методы разработки безопасных веб-приложений', 'Регламенты и методы разработки безопасных веб-приложений\r\n<a href=\"./documents/3.pdf\">Скачать</a>', './img/docx.png');

-- --------------------------------------------------------

--
-- Структура таблицы `session`
--

CREATE TABLE `session` (
  `Id` int NOT NULL,
  `IdUser` int NOT NULL,
  `Ip` varchar(255) NOT NULL,
  `DateStart` datetime NOT NULL,
  `DateNow` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Дамп данных таблицы `session`
--

INSERT INTO `session` (`Id`, `IdUser`, `Ip`, `DateStart`, `DateNow`) VALUES
(1, 1, '127.0.0.1', '2026-03-28 09:19:14', '2026-03-28 09:19:21'),
(2, 1, '127.0.0.1', '2026-03-28 09:21:05', '2026-03-28 09:25:28'),
(3, 1, '127.0.0.1', '2026-03-28 13:54:14', '2026-03-28 14:02:02'),
(4, 1, '127.0.0.1', '2026-03-28 14:02:11', '2026-03-28 14:02:16'),
(5, 8, '127.0.0.1', '2026-03-28 14:02:29', '2026-03-28 14:05:37'),
(6, 8, '127.0.0.1', '2026-03-28 14:06:59', '2026-03-28 14:07:37'),
(7, 24, '127.0.0.1', '2026-03-28 14:07:52', '2026-03-28 14:07:52'),
(8, 1, '127.0.0.1', '2026-03-28 14:08:00', '2026-03-28 14:09:23'),
(9, 1, '127.0.0.1', '2026-03-28 14:12:50', '2026-03-28 14:12:53');

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `login` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `roll` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `login`, `password`, `roll`) VALUES
(1, 'admin', 'Asdfg123', 1),
(8, 'user', 'Asdfg123', 0),
(24, 'KrisGo', 'password', 0);

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`Id`);

--
-- Индексы таблицы `logs`
--
ALTER TABLE `logs`
  ADD PRIMARY KEY (`Id`);

--
-- Индексы таблицы `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `session`
--
ALTER TABLE `session`
  ADD PRIMARY KEY (`Id`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `comments`
--
ALTER TABLE `comments`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT COMMENT 'Код', AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT для таблицы `logs`
--
ALTER TABLE `logs`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT для таблицы `news`
--
ALTER TABLE `news`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT для таблицы `session`
--
ALTER TABLE `session`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
