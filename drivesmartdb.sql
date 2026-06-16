-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 16, 2026 at 10:01 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `drivesmartdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `trainingsessions`
--

CREATE TABLE `trainingsessions` (
  `sessionid` int(11) NOT NULL,
  `studentname` varchar(100) NOT NULL,
  `branchlocation` varchar(50) NOT NULL,
  `lessontype` varchar(50) NOT NULL,
  `status` varchar(20) DEFAULT 'Booked'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `trainingsessions`
--

INSERT INTO `trainingsessions` (`sessionid`, `studentname`, `branchlocation`, `lessontype`, `status`) VALUES
(1, 'Ali', 'Kuala Lumpur', 'Manual Car', 'Booked'),
(2, 'Abu', 'Penang', 'Automatic Car', 'Booked'),
(3, 'Ah Keong', 'Johor', 'Motorcycle', 'Completed'),
(4, 'Gopal', 'Kuala Lumpur', 'Automatic Car', 'Booked'),
(5, 'Ming Ming', 'Penang', 'Manual Car', 'Booked'),
(6, 'Faris', 'Penang', 'Manual Car', 'Booked');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `trainingsessions`
--
ALTER TABLE `trainingsessions`
  ADD PRIMARY KEY (`sessionid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `trainingsessions`
--
ALTER TABLE `trainingsessions`
  MODIFY `sessionid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
