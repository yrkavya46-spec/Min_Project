-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 22, 2023 at 07:40 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `project`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(100) NOT NULL,
  `user_id` int(100) NOT NULL,
  `pid` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `price` varchar(100) NOT NULL,
  `quantity` varchar(100) NOT NULL,
  `image` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `message`
--

CREATE TABLE `message` (
  `id` int(100) NOT NULL,
  `user_id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `number` varchar(12) NOT NULL,
  `message` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(100) NOT NULL,
  `user_id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `number` varchar(12) NOT NULL,
  `email` varchar(100) NOT NULL,
  `method` varchar(50) NOT NULL,
  `address` varchar(500) NOT NULL,
  `total_products` varchar(1000) NOT NULL,
  `total_price` int(100) NOT NULL,
  `placed_on` varchar(50) NOT NULL,
  `payment_status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `details` varchar(500) NOT NULL,
  `price` int(100) NOT NULL,
  `image` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `details`, `price`, `image`) VALUES
(3, 'Golden Retriever', 'Meet the adorable baby Golden Retriever, a bundle of furry joy that will melt your heart with its playful antics and irresistible charm.', 10000, 'golden.jpg'),
(4, 'Pug- Baby', 'Meet the adorable baby pug, with its squishy face and playful antics, guaranteed to melt your heart and bring endless joy to your home.', 15000, 'pug1.jpg'),
(5, 'Persian Cat- Baby', 'The baby Persian cat, with its adorable round face and silky fur, captures hearts with its irresistible charm.', 11000, 'cat.jpg'),
(6, 'British Shorthair', 'The baby British Shorthair, with its adorable round face and captivating eyes, is a bundle of pure cuteness and charm.', 12000, 'kittens-british-shorthair-cat-baby-azzurro.jpg'),
(7, 'Baby Horse', 'Every baby horse embodies the purest essence of grace and innocence, capturing hearts with their adorable charm and promising a future filled with untamed beauty.', 20000, 'baby-horse1.jpg'),
(8, 'Baby Goat', 'Baby goats, with their playful antics and adorable bleats, bring boundless joy and heartwarming moments to our lives.', 5000, 'goat1.jpeg'),
(9, 'Love Birds- Pair', 'With their vibrant plumage and synchronized melodies, the pair of love birds danced in perfect harmony, a true testament to their affectionate bond.', 2000, 'love birds1.jpg'),
(10, 'Set Of 6 Gold Fish', 'Add a touch of shimmering elegance to your aquatic oasis with our set of 6 dazzling goldfish, showcasing their vibrant colors and graceful movements.', 1500, 'goldfish-in-aquarium1.jpg'),
(11, 'Pedigree ', 'A pet food, crafted with love and expertise, nourishes your beloved furry companions with wholesome ingredients for a healthy and vibrant life.', 1100, 'product1.png'),
(12, 'Pedigree Working Dog', 'Pedigree Working Dog: Fueling Champions with a Nutritious Formula Tailored for Peak Performance.', 1300, 'product2.png'),
(13, 'Hill\'s Prescription Diet', 'Hill\'s Prescription Diet offers specialized nutrition tailored to meet the unique dietary needs of pets, promoting their overall health and well-being.', 1400, 'product3.jpg'),
(14, 'Food Bowl', 'Ensure your furry friend dines in style and comfort with our high-quality pet food bowls, designed to make mealtime a delightful experience.', 250, 'photo_2023-06-18_13-04-40.jpg'),
(15, 'Pet Hair Brush', 'Transform grooming time into a soothing bonding experience with our high-quality pet brush, designed to pamper your furry friend\'s coat while keeping it healthy and shiny.', 100, 'product4.jpg'),
(16, 'Automatic Pet Feeder 6L', 'Introducing our Automatic Pet Feeder 6L, the convenient solution to keep your furry friend fed and happy, even when you\'re not at home.', 24000, 'product6.jpg'),
(17, 'Septafine- Pets', 'Septafine Pets offers a captivating array of extraordinary companions, where elegance meets enchantment in the world of exotic creatures.', 1700, 'product8.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `user_type` varchar(100) NOT NULL DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `user_type`) VALUES
(1, 'admin', 'admin@pawsitivity.com', 'admin', 'admin'),
(2, 'babu', 'babu@gmail.com', 'babu123', 'user');

-- --------------------------------------------------------

--
-- Table structure for table `wishlist`
--

CREATE TABLE `wishlist` (
  `id` int(100) NOT NULL,
  `user_id` int(100) NOT NULL,
  `pid` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `price` int(100) NOT NULL,
  `image` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `message`
--
ALTER TABLE `message`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `message`
--
ALTER TABLE `message`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
