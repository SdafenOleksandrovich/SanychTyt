-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1
-- Время создания: Май 01 2026 г., 09:51
-- Версия сервера: 10.4.32-MariaDB
-- Версия PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `steam_clone`
--

-- --------------------------------------------------------

--
-- Структура таблицы `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `game_id` int(11) DEFAULT NULL,
  `added_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `cart`
--

INSERT INTO `cart` (`id`, `user_id`, `game_id`, `added_at`) VALUES
(2, 2, 1, '2026-04-14 15:16:31'),
(4, 2, 1, '2026-04-14 15:22:44'),
(6, 4, 3, '2026-04-14 15:22:44'),
(7, 5, 4, '2026-04-14 15:22:44'),
(8, 6, 5, '2026-04-14 15:22:44'),
(9, 7, 6, '2026-04-14 15:22:44'),
(10, 8, 7, '2026-04-14 15:22:44'),
(11, 9, 8, '2026-04-14 15:22:44'),
(12, 10, 9, '2026-04-14 15:22:44');

-- --------------------------------------------------------

--
-- Структура таблицы `friends`
--

CREATE TABLE `friends` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `friend_id` int(11) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `friends`
--

INSERT INTO `friends` (`id`, `user_id`, `friend_id`, `status`) VALUES
(1, 1, 2, 'accepted'),
(2, 1, 3, 'pending'),
(3, 1, 2, 'accepted'),
(4, 1, 3, 'pending'),
(5, 2, 3, 'accepted'),
(6, 2, 4, 'accepted'),
(7, 3, 5, 'pending'),
(8, 4, 5, 'accepted'),
(9, 5, 6, 'accepted'),
(10, 6, 7, 'pending'),
(11, 7, 8, 'accepted'),
(12, 8, 9, 'accepted');

-- --------------------------------------------------------

--
-- Структура таблицы `games`
--

CREATE TABLE `games` (
  `id` int(11) NOT NULL,
  `title` varchar(100) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `genre` varchar(50) DEFAULT NULL,
  `developer` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `games`
--

INSERT INTO `games` (`id`, `title`, `price`, `genre`, `developer`) VALUES
(1, 'Cyberpunk 2077', 1200.00, 'RPG', 'CD Projekt'),
(2, 'CS2', 0.00, 'Shooter', 'Valve'),
(3, 'Dota 2', 0.00, 'MOBA', 'Valve'),
(4, 'GTA V', 800.00, 'Action', 'Rockstar'),
(5, 'Elden Ring', 1500.00, 'RPG', 'FromSoftware'),
(6, 'Cyberpunk 2077', 1200.00, 'RPG', 'CD Projekt'),
(7, 'CS2', 0.00, 'Shooter', 'Valve'),
(8, 'Dota 2', 0.00, 'MOBA', 'Valve'),
(9, 'GTA V', 800.00, 'Action', 'Rockstar'),
(10, 'Elden Ring', 1500.00, 'RPG', 'FromSoftware'),
(11, 'Minecraft', 900.00, 'Sandbox', 'Mojang'),
(12, 'Fortnite', 0.00, 'Battle Royale', 'Epic Games'),
(13, 'The Witcher 3', 1000.00, 'RPG', 'CD Projekt'),
(14, 'PUBG', 700.00, 'Shooter', 'Krafton'),
(15, 'Apex Legends', 0.00, 'Shooter', 'Respawn');

-- --------------------------------------------------------

--
-- Структура таблицы `library`
--

CREATE TABLE `library` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `game_id` int(11) DEFAULT NULL,
  `playtime` int(11) DEFAULT 0,
  `purchase_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `library`
--

INSERT INTO `library` (`id`, `user_id`, `game_id`, `playtime`, `purchase_date`) VALUES
(1, 1, 1, 10, '2026-04-14 15:16:31'),
(2, 1, 2, 50, '2026-04-14 15:16:31'),
(3, 2, 2, 100, '2026-04-14 15:16:31'),
(4, 3, 4, 25, '2026-04-14 15:16:31'),
(5, 1, 1, 10, '2026-04-14 15:22:25'),
(6, 1, 2, 50, '2026-04-14 15:22:25'),
(7, 2, 3, 20, '2026-04-14 15:22:25'),
(8, 2, 4, 35, '2026-04-14 15:22:25'),
(9, 3, 5, 40, '2026-04-14 15:22:25'),
(10, 4, 6, 15, '2026-04-14 15:22:25'),
(11, 5, 7, 60, '2026-04-14 15:22:25'),
(12, 6, 8, 25, '2026-04-14 15:22:25'),
(13, 7, 9, 30, '2026-04-14 15:22:25'),
(14, 8, 10, 45, '2026-04-14 15:22:25'),
(15, 1, 3, 0, '2026-04-20 12:14:55'),
(16, 1, 5, 0, '2026-04-20 12:14:55'),
(17, 1, 6, 0, '2026-04-20 12:39:56'),
(18, 1, 15, 0, '2026-04-20 12:39:56'),
(19, 3, 2, 0, '2026-04-20 12:41:02'),
(20, 3, 1, 0, '2026-04-20 12:41:02'),
(21, 3, 3, 0, '2026-04-20 12:41:02'),
(22, 3, 6, 0, '2026-04-20 12:41:41'),
(23, 3, 15, 0, '2026-04-20 12:44:56'),
(24, 12, 1, 0, '2026-04-20 12:46:51');

-- --------------------------------------------------------

--
-- Структура таблицы `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `sender_id` int(11) DEFAULT NULL,
  `receiver_id` int(11) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `messages`
--

INSERT INTO `messages` (`id`, `sender_id`, `receiver_id`, `message`, `created_at`) VALUES
(1, 1, 2, 'Привет', '2026-04-14 15:16:31'),
(2, 2, 1, 'Йо', '2026-04-14 15:16:31'),
(3, 3, 1, 'Го играть', '2026-04-14 15:16:31'),
(4, 1, 2, 'Привет', '2026-04-14 15:22:56'),
(5, 2, 1, 'Йо', '2026-04-14 15:22:56'),
(6, 3, 1, 'Го играть', '2026-04-14 15:22:56'),
(7, 4, 2, 'Ты онлайн?', '2026-04-14 15:22:56'),
(8, 5, 3, 'Погнали катку', '2026-04-14 15:22:56'),
(9, 6, 4, 'Ок', '2026-04-14 15:22:56'),
(10, 7, 5, 'Жду', '2026-04-14 15:22:56'),
(11, 8, 6, 'Где ты', '2026-04-14 15:22:56'),
(12, 9, 7, 'Начинаем', '2026-04-14 15:22:56'),
(13, 10, 8, 'Го', '2026-04-14 15:22:56'),
(14, 1, 2, 'ddd', '2026-04-20 12:12:08'),
(15, 1, 2, 'awdad', '2026-04-20 12:12:12'),
(16, 1, 3, 'давай', '2026-04-20 12:12:32'),
(17, 1, 5, 'вцфвфц', '2026-04-20 12:42:28'),
(18, 1, 5, 'иди в баню', '2026-04-20 12:43:14'),
(19, 1, 5, 'алло', '2026-04-20 12:43:20'),
(20, 1, 5, 'алло', '2026-04-20 12:43:25'),
(21, 3, 5, 'алло', '2026-04-20 12:43:50');

-- --------------------------------------------------------

--
-- Структура таблицы `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `game_id` int(11) DEFAULT NULL,
  `review` text DEFAULT NULL,
  `rating` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `reviews`
--

INSERT INTO `reviews` (`id`, `user_id`, `game_id`, `review`, `rating`, `created_at`) VALUES
(1, 1, 1, 'Имба игра', 10, '2026-04-14 15:16:31'),
(2, 2, 2, 'Норм', 7, '2026-04-14 15:16:31'),
(3, 1, 1, 'Имба', 10, '2026-04-14 15:23:02'),
(4, 2, 2, 'Норм', 7, '2026-04-14 15:23:02'),
(5, 3, 3, 'Класс', 9, '2026-04-14 15:23:02'),
(6, 4, 4, 'Топ', 10, '2026-04-14 15:23:02'),
(7, 5, 5, 'Сложно', 8, '2026-04-14 15:23:02'),
(8, 6, 6, 'Прикольно', 9, '2026-04-14 15:23:02'),
(9, 7, 7, 'Не зашло', 6, '2026-04-14 15:23:02'),
(10, 8, 8, 'Шедевр', 10, '2026-04-14 15:23:02'),
(11, 9, 9, 'Ок', 7, '2026-04-14 15:23:02'),
(12, 10, 10, 'Хорошо', 8, '2026-04-14 15:23:02');

-- --------------------------------------------------------

--
-- Структура таблицы `transactions`
--

CREATE TABLE `transactions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `transactions`
--

INSERT INTO `transactions` (`id`, `user_id`, `total`, `created_at`) VALUES
(1, 1, 1200.00, '2026-04-14 15:16:31'),
(2, 2, 800.00, '2026-04-14 15:16:31'),
(3, 1, 1200.00, '2026-04-14 15:22:32'),
(4, 2, 800.00, '2026-04-14 15:22:32'),
(5, 3, 1500.00, '2026-04-14 15:22:32'),
(6, 4, 900.00, '2026-04-14 15:22:32'),
(7, 5, 700.00, '2026-04-14 15:22:32'),
(8, 6, 1000.00, '2026-04-14 15:22:32'),
(9, 7, 0.00, '2026-04-14 15:22:32'),
(10, 8, 500.00, '2026-04-14 15:22:32'),
(11, 9, 600.00, '2026-04-14 15:22:32'),
(12, 10, 300.00, '2026-04-14 15:22:32');

-- --------------------------------------------------------

--
-- Структура таблицы `transaction_items`
--

CREATE TABLE `transaction_items` (
  `id` int(11) NOT NULL,
  `transaction_id` int(11) DEFAULT NULL,
  `game_id` int(11) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `transaction_items`
--

INSERT INTO `transaction_items` (`id`, `transaction_id`, `game_id`, `price`) VALUES
(1, 1, 1, 1200.00),
(2, 2, 4, 800.00),
(3, 1, 1, 1200.00),
(4, 2, 4, 800.00),
(5, 3, 5, 1500.00),
(6, 4, 6, 900.00),
(7, 5, 9, 700.00),
(8, 6, 8, 1000.00),
(9, 7, 2, 0.00),
(10, 8, 7, 0.00),
(11, 9, 10, 0.00),
(12, 10, 3, 0.00);

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `nickname` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `balance` decimal(10,2) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `nickname`, `email`, `password`, `balance`, `status`, `created_at`) VALUES
(1, 'PlayerOne', 'p1@mail.com', '123', 500.00, 'online', '2026-04-14 15:16:31'),
(2, 'Shadow', 'shadow@mail.com', '123', 300.00, 'offline', '2026-04-14 15:16:31'),
(3, 'Ghost', 'ghost@mail.com', '123', 700.00, 'online', '2026-04-14 15:16:31'),
(4, 'Player1', 'p1@mail.com', '123', 100.00, 'online', '2026-04-14 15:22:13'),
(5, 'Player2', 'p2@mail.com', '123', 200.00, 'offline', '2026-04-14 15:22:13'),
(6, 'Player3', 'p3@mail.com', '123', 150.00, 'online', '2026-04-14 15:22:13'),
(7, 'Player4', 'p4@mail.com', '123', 300.00, 'offline', '2026-04-14 15:22:13'),
(8, 'Player5', 'p5@mail.com', '123', 250.00, 'online', '2026-04-14 15:22:13'),
(9, 'Player6', 'p6@mail.com', '123', 400.00, 'offline', '2026-04-14 15:22:13'),
(10, 'Player7', 'p7@mail.com', '123', 350.00, 'online', '2026-04-14 15:22:13'),
(11, 'Player8', 'p8@mail.com', '123', 500.00, 'offline', '2026-04-14 15:22:13'),
(12, 'Player9', 'p9@mail.com', '123', 600.00, 'online', '2026-04-14 15:22:13'),
(13, 'Player10', 'p10@mail.com', '123', 700.00, 'offline', '2026-04-14 15:22:13');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `game_id` (`game_id`);

--
-- Индексы таблицы `friends`
--
ALTER TABLE `friends`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `friend_id` (`friend_id`);

--
-- Индексы таблицы `games`
--
ALTER TABLE `games`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `library`
--
ALTER TABLE `library`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `game_id` (`game_id`);

--
-- Индексы таблицы `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sender_id` (`sender_id`),
  ADD KEY `receiver_id` (`receiver_id`);

--
-- Индексы таблицы `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `game_id` (`game_id`);

--
-- Индексы таблицы `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Индексы таблицы `transaction_items`
--
ALTER TABLE `transaction_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transaction_id` (`transaction_id`),
  ADD KEY `game_id` (`game_id`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT для таблицы `friends`
--
ALTER TABLE `friends`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT для таблицы `games`
--
ALTER TABLE `games`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT для таблицы `library`
--
ALTER TABLE `library`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT для таблицы `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT для таблицы `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT для таблицы `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT для таблицы `transaction_items`
--
ALTER TABLE `transaction_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`game_id`) REFERENCES `games` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `friends`
--
ALTER TABLE `friends`
  ADD CONSTRAINT `friends_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `friends_ibfk_2` FOREIGN KEY (`friend_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `library`
--
ALTER TABLE `library`
  ADD CONSTRAINT `library_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `library_ibfk_2` FOREIGN KEY (`game_id`) REFERENCES `games` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `messages_ibfk_2` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`);

--
-- Ограничения внешнего ключа таблицы `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`game_id`) REFERENCES `games` (`id`);

--
-- Ограничения внешнего ключа таблицы `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Ограничения внешнего ключа таблицы `transaction_items`
--
ALTER TABLE `transaction_items`
  ADD CONSTRAINT `transaction_items_ibfk_1` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transaction_items_ibfk_2` FOREIGN KEY (`game_id`) REFERENCES `games` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
