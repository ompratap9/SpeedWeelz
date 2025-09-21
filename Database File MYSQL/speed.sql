-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 19, 2025 at 07:04 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `speed`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `uname` varchar(100) NOT NULL,
  `pass` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `uname`, `pass`) VALUES
(1, 'Om@123', 'Om#12345');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `srno` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `car_id` int(11) NOT NULL,
  `bookedby` varchar(100) NOT NULL,
  `car_brand` varchar(100) NOT NULL,
  `car_model` varchar(50) NOT NULL,
  `car_type` varchar(50) NOT NULL,
  `image` varchar(255) NOT NULL,
  `capacity` int(11) NOT NULL,
  `priceperday` decimal(10,2) NOT NULL,
  `bookedfor` int(11) NOT NULL DEFAULT 0,
  `pricepaid` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` varchar(20) NOT NULL DEFAULT 'Pending',
  `mpesa` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`srno`, `booking_id`, `car_id`, `bookedby`, `car_brand`, `car_model`, `car_type`, `image`, `capacity`, `priceperday`, `bookedfor`, `pricepaid`, `status`, `mpesa`) VALUES
(1, 4434802, 3, 'badshah_prince_shah@gmail.com', 'Mahindra Thar ', '2024 ', 'LMV', 'WhatsApp Image 2025-09-10 at 18.10.45_e54684d6.jpg', 4, 4000.00, 1, 4000.00, '1', NULL),
(2, 7995310, 5, 'OMPRATAPSINGH1515@GMAIL.COM', 'Activa Scooty', '2025', 'Motor Scooter', 'WhatsApp Image 2025-09-14 at 09.21.39_0468ccda.jpg', 2, 1500.00, 2, 3000.00, '1', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `cars`
--

CREATE TABLE `cars` (
  `id` int(11) NOT NULL,
  `image` varchar(255) NOT NULL,
  `car_brand` varchar(100) NOT NULL,
  `car_model` varchar(20) NOT NULL,
  `car_type` varchar(20) NOT NULL,
  `hire_cost` decimal(10,2) NOT NULL,
  `capacity` int(11) NOT NULL,
  `status` varchar(20) DEFAULT 'Available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cars`
--

INSERT INTO `cars` (`id`, `image`, `car_brand`, `car_model`, `car_type`, `hire_cost`, `capacity`, `status`) VALUES
(5, 'WhatsApp Image 2025-09-14 at 09.21.39_0468ccda.jpg', 'Activa Scooty', '2025', 'Motor Scooter', 1500.00, 2, 'Available'),
(6, 'WhatsApp Image 2025-09-14 at 09.38.56_a1f88c97.jpg', 'Innova Crysta', '2024', 'Multi Purpose Vehicl', 6000.00, 5, 'Available'),
(7, 'WhatsApp Image 2025-09-10 at 18.10.45_e54684d6.jpg', 'Mahindra Thar ', '2024 ', 'SUV (Sport Utility V', 5000.00, 4, 'Available'),
(8, 'WhatsApp Image 2025-09-14 at 09.20.34_1f40eb5a.jpg', 'Bullet Classic', '2024', 'Modern Retro Cruiser', 2000.00, 2, 'Available'),
(9, 'WhatsApp Image 2025-09-14 at 09.20.33_c24aafd4.jpg', 'Maruti Swift', '2024', 'SUV', 3000.00, 4, 'Available');

-- --------------------------------------------------------

--
-- Table structure for table `client`
--

CREATE TABLE `client` (
  `id` int(11) NOT NULL,
  `fname` varchar(100) NOT NULL,
  `id_no` varchar(50) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `email` varchar(100) NOT NULL,
  `dl_no` varchar(50) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `location` varchar(100) NOT NULL,
  `status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `client`
--

INSERT INTO `client` (`id`, `fname`, `id_no`, `gender`, `email`, `dl_no`, `phone`, `location`, `status`) VALUES
(1, 'xyz', '12345', 'Male', 'xyz@gmail.com', '12345XYZ', '1234567890', 'xyz', '0'),
(2, 'Prince Gupta', 'Prince@830', 'Male', 'badshah_prince_shah@gmail.com', 'UP4320210004635', '8303306103', 'Lucknow', '1'),
(3, 'Om Pratap Singh', 'Ops@1515', 'Male', 'OMPRATAPSINGH1515@GMAIL.COM', 'UP512323525230', '6307698702', 'Lucknow', '1');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `sr_no` int(11) NOT NULL,
  `comment` text NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `message`
--

CREATE TABLE `message` (
  `id` int(11) NOT NULL,
  `message` text NOT NULL,
  `client_email` varchar(100) NOT NULL,
  `time` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(20) NOT NULL DEFAULT 'Unread'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `message`
--

INSERT INTO `message` (`id`, `message`, `client_email`, `time`, `status`) VALUES
(1, 'happy with the service', 'OMPRATAPSINGH1515@GMAIL.COM', '2025-09-14 06:14:02', 'Unread');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`srno`);

--
-- Indexes for table `cars`
--
ALTER TABLE `cars`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `client`
--
ALTER TABLE `client`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`sr_no`);

--
-- Indexes for table `message`
--
ALTER TABLE `message`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `srno` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `cars`
--
ALTER TABLE `cars`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `client`
--
ALTER TABLE `client`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `sr_no` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `message`
--
ALTER TABLE `message`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
