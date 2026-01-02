-- phpMyAdmin SQL Dump
-- version 5.0.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Jul 12, 2021 at 10:51 AM
-- Server version: 5.7.31
-- PHP Version: 7.3.21

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `prescription`
--

-- --------------------------------------------------------

--
-- Table structure for table `city_master`
--

DROP TABLE IF EXISTS `city_master`;
CREATE TABLE IF NOT EXISTS `city_master` (
  `City_id` int(11) NOT NULL AUTO_INCREMENT,
  `State_id` int(11) NOT NULL,
  `District_id` int(11) NOT NULL,
  `City_name` varchar(50) NOT NULL,
  `City_status` tinyint(1) NOT NULL,
  `City_created_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`City_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `city_master`
--

INSERT INTO `city_master` (`City_id`, `State_id`, `District_id`, `City_name`, `City_status`, `City_created_date`) VALUES
(1, 2, 2, 'dsgdsgg', 1, '2021-07-12 15:31:43');

-- --------------------------------------------------------

--
-- Table structure for table `company_master`
--

DROP TABLE IF EXISTS `company_master`;
CREATE TABLE IF NOT EXISTS `company_master` (
  `Company_id` int(11) NOT NULL AUTO_INCREMENT,
  `Company_name` varchar(25) NOT NULL,
  `Company_Address` text NOT NULL,
  `Company_Contact` varchar(15) NOT NULL,
  `Company_Status` tinyint(1) NOT NULL,
  `Created_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`Company_id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `company_master`
--

INSERT INTO `company_master` (`Company_id`, `Company_name`, `Company_Address`, `Company_Contact`, `Company_Status`, `Created_date`) VALUES
(1, 'ftg', 'ghf', '8956856985', 1, '2021-07-12 13:09:41'),
(3, 'dsafaf', 'asfsa', '8095089960', 1, '2021-07-12 13:41:40');

-- --------------------------------------------------------

--
-- Table structure for table `complaint_master`
--

DROP TABLE IF EXISTS `complaint_master`;
CREATE TABLE IF NOT EXISTS `complaint_master` (
  `complaint_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `complaint_title` varchar(100) NOT NULL,
  `complaint_description` text NOT NULL,
  `complaint_status` tinyint(1) NOT NULL,
  `posted_on` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`complaint_id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `complaint_master`
--

INSERT INTO `complaint_master` (`complaint_id`, `user_id`, `complaint_title`, `complaint_description`, `complaint_status`, `posted_on`) VALUES
(1, 1, 'hfdh', 'fhsfd', 1, '2021-07-12 13:45:06'),
(2, 1, 'HANAN SALEEM BAJI', 'fdhdfhdfh', 1, '2021-07-12 14:34:51'),
(3, 2, 'rgdsfg', 'dsfgdfgds', 1, '2021-07-12 14:37:50'),
(4, 2, 'gghjghj', 'jgghjghjgf', 1, '2021-07-12 16:00:22');

-- --------------------------------------------------------

--
-- Table structure for table `district_master`
--

DROP TABLE IF EXISTS `district_master`;
CREATE TABLE IF NOT EXISTS `district_master` (
  `District_id` int(11) NOT NULL AUTO_INCREMENT,
  `State_id` int(11) NOT NULL,
  `District_name` varchar(50) NOT NULL,
  `D_status` tinyint(1) NOT NULL,
  `DCreated_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`District_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `district_master`
--

INSERT INTO `district_master` (`District_id`, `State_id`, `District_name`, `D_status`, `DCreated_date`) VALUES
(2, 2, 'gfhgfhfgh', 1, '2021-07-12 15:24:57');

-- --------------------------------------------------------

--
-- Table structure for table `medicine`
--

DROP TABLE IF EXISTS `medicine`;
CREATE TABLE IF NOT EXISTS `medicine` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `medicine_name` varchar(75) NOT NULL,
  `quantity` int(25) NOT NULL,
  `date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` tinyint(1) NOT NULL,
  `track_no` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `medicine`
--

INSERT INTO `medicine` (`id`, `medicine_name`, `quantity`, `date`, `status`, `track_no`) VALUES
(1, 'GB 120 mg', 2, '2021-05-20 12:41:16', 1, '734716'),
(2, 'D-Rise 60K Capsule', 6, '2021-05-20 12:41:26', 1, '734716'),
(3, 'D-Rise 2000 Capsule', 1, '2021-05-20 12:42:06', 1, '148182'),
(4, 'Jain Ashwagandha 850mg Tablet', 1, '2021-05-20 12:42:37', 1, '983137'),
(5, '1mg Ashwagandha Pure Natural Extract 500mg Capsule', 2, '2021-05-20 12:42:46', 1, '983137'),
(6, 'D-Rise 2000 Capsule', 1, '2021-05-20 12:42:54', 1, '983137'),
(7, 'D-Rise Granules', 1, '2021-05-20 12:43:02', 1, '983137'),
(8, 'test 1', 4, '2021-05-20 14:05:57', 1, '662902'),
(9, 'test 2', 2, '2021-05-20 14:06:12', 1, '662902'),
(10, 'test 3', 1, '2021-05-20 14:06:30', 1, '662902'),
(11, 'gg', 1, '2021-05-20 14:06:51', 1, '662902'),
(12, 'test 2', 1, '2021-05-20 14:07:39', 1, '584063'),
(13, 'test 2', 1, '2021-05-20 14:31:11', 1, '264682'),
(14, 'test 2', 1, '2021-05-20 14:31:50', 1, '264682'),
(15, 'test 2', 1, '2021-05-20 14:32:27', 1, '264682'),
(16, 'test 2', 1, '2021-05-20 14:34:17', 1, '264682'),
(17, 'test 2', 8, '2021-05-30 12:55:12', 1, '565716'),
(18, 'gg', 7, '2021-05-30 12:55:23', 1, '565716'),
(19, 'test 3', 9, '2021-05-30 12:56:03', 1, '557152'),
(20, 'test 1', 8, '2021-05-30 12:56:11', 1, '557152'),
(21, 'dolo', 11, '2021-05-30 13:09:35', 1, '175027'),
(22, 'paracetamol', 20, '2021-07-08 16:28:41', 1, '932146'),
(23, 'dolo', 5, '2021-07-08 16:28:49', 1, '932146'),
(24, 'sdfgsd', 1, '2021-07-12 16:09:23', 1, '295932'),
(25, 'dsf', 2, '2021-07-12 16:09:28', 1, '295932');

-- --------------------------------------------------------

--
-- Table structure for table `medicine_master`
--

DROP TABLE IF EXISTS `medicine_master`;
CREATE TABLE IF NOT EXISTS `medicine_master` (
  `Medicine_id` int(11) NOT NULL AUTO_INCREMENT,
  `Company_id` int(11) NOT NULL,
  `Medcine_name` varchar(100) NOT NULL,
  `Description` text NOT NULL,
  `Medicine_status` tinyint(1) NOT NULL,
  `MCreated_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`Medicine_id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `medicine_master`
--

INSERT INTO `medicine_master` (`Medicine_id`, `Company_id`, `Medcine_name`, `Description`, `Medicine_status`, `MCreated_date`) VALUES
(1, 1, 'sdgs', 'dsg', 1, '2021-07-12 13:20:58'),
(2, 1, 'sdgs', 'dsg', 1, '2021-07-12 13:21:10'),
(3, 1, 'sdgs', 'dsg', 1, '2021-07-12 13:21:46'),
(5, 1, 'ggf', 'gfhfg', 1, '2021-07-12 13:41:08');

-- --------------------------------------------------------

--
-- Table structure for table `prescriptions`
--

DROP TABLE IF EXISTS `prescriptions`;
CREATE TABLE IF NOT EXISTS `prescriptions` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `uid` varchar(50) NOT NULL,
  `doctor_id` varchar(50) NOT NULL,
  `date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` tinyint(1) NOT NULL,
  `price` int(10) DEFAULT NULL,
  `track_no` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `prescriptions`
--

INSERT INTO `prescriptions` (`id`, `uid`, `doctor_id`, `date`, `status`, `price`, `track_no`) VALUES
(1, 'UID176596', 'UID236875', '2021-05-20 12:41:27', 1, 400, '734716'),
(2, 'UID176596', 'UID236875', '2021-05-20 12:42:06', 0, 0, '148182'),
(3, 'UID176596', 'UID236875', '2021-05-20 12:43:03', 1, 600, '983137'),
(4, 'UID176596', 'UID236875', '2021-05-20 14:34:17', 0, NULL, '264682'),
(5, 'UID176596', 'UID236875', '2021-05-30 12:55:23', 1, 58, '565716'),
(6, 'UID176596', 'UID236875', '2021-05-30 12:56:11', 1, 250, '557152'),
(7, 'UID176596', 'UID236875', '2021-05-30 13:09:35', 1, 200, '175027'),
(8, 'UID176596', 'UID135492', '2021-07-08 16:28:49', 1, 250, '932146');

-- --------------------------------------------------------

--
-- Table structure for table `state_master`
--

DROP TABLE IF EXISTS `state_master`;
CREATE TABLE IF NOT EXISTS `state_master` (
  `State_id` int(11) NOT NULL AUTO_INCREMENT,
  `State_name` varchar(50) NOT NULL,
  `Status` tinyint(1) NOT NULL,
  `SCreated_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`State_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `state_master`
--

INSERT INTO `state_master` (`State_id`, `State_name`, `Status`, `SCreated_date`) VALUES
(2, 'Karnataka', 1, '2021-07-12 14:59:58');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
CREATE TABLE IF NOT EXISTS `user` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `first_name` varchar(25) NOT NULL,
  `last_name` varchar(25) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `email` varchar(50) NOT NULL,
  `contact` varchar(12) NOT NULL,
  `date_of_birth` date DEFAULT NULL,
  `password` varchar(25) NOT NULL,
  `created_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` tinyint(1) NOT NULL,
  `user_type` varchar(15) NOT NULL,
  `unique_id` varchar(15) NOT NULL,
  `image` varchar(100) NOT NULL,
  `blood_pressure` varchar(50) DEFAULT NULL,
  `pulse` varchar(50) DEFAULT NULL,
  `blood_group` varchar(50) DEFAULT NULL,
  `height` float DEFAULT NULL,
  `weight` float DEFAULT NULL,
  `city_id` int(11) DEFAULT NULL,
  `state_id` int(11) DEFAULT NULL,
  `district_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`user_id`, `first_name`, `last_name`, `gender`, `email`, `contact`, `date_of_birth`, `password`, `created_date`, `status`, `user_type`, `unique_id`, `image`, `blood_pressure`, `pulse`, `blood_group`, `height`, `weight`, `city_id`, `state_id`, `district_id`) VALUES
(1, 'Ajay', 'Kumar', 'Male', 'ajay@gmail.com', '9856985698', '2003-04-29', 'pwwp gypl qoci amtv', '2021-05-20 12:09:45', 1, 'Admin', 'UID526154', 'user/admin_image.jpg', '', '', '', NULL, NULL, NULL, NULL, NULL),
(2, 'User1', 'Demo', 'Male', 'user@gmail.coms', '9856985698', '2003-05-06', 'pwwp gypl qoci amtv', '2021-05-20 12:12:12', 1, 'User', 'UID176596', 'user/cgpa2.png', '75', 'normal', 'O-', 6.5, 42.5, 1, 2, 2),
(4, 'Vinod Pharmacy2', '', '', 'vinod@gmail.com', '9856987731', '0000-00-00', 'PAss249065', '2021-05-20 12:15:25', 1, 'Medical', 'UID178002', 'user/medical_image.jpg', '', '', '', NULL, NULL, NULL, NULL, NULL),
(5, 'Dr. Sundar', 'Bhat', '', 'sundar@gmail.com', '9856985698', '0000-00-00', 'PAss228436', '2021-05-20 12:16:52', 1, 'Doctor', 'UID236875', 'user/doctor_image.jpg', '', '', '', NULL, NULL, NULL, NULL, NULL),
(7, 'test', 'k', 'Male', 'rawansaleembaji@gmail.com', '8095089960', '2003-05-06', 'pwwp gypl qoci amtv$$', '2021-07-08 14:37:29', 1, 'User', 'UID885079', 'user/user_image.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(8, 'Rawan', 'Baji', 'Female', 'rawansaleembaji@gmail.com', '8095089960', '2003-05-07', 'Rawan*15', '2021-07-08 14:40:12', 1, 'User', 'UID912678', 'user/user_image.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(9, 'Rawan', 'Baji', NULL, 'rawansaleembaji@gmail.com', '8095089960', NULL, 'PAss360060', '2021-07-08 14:47:41', 1, 'Doctor', 'UID183290', 'user/doctor_image.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(10, 'gnjhfghjgf', NULL, NULL, 'hanansaleembaji@gmail.com', '8095089960', NULL, 'PAss182841', '2021-07-08 14:50:58', 1, 'Medical', 'UID999695', 'user/medical_image.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(11, 'dgdf', NULL, NULL, 'rawansaleembaji@gmail.com', '8095089960', NULL, 'PAss256261', '2021-07-08 14:51:44', 1, 'Medical', 'UID421028', 'user/medical_image.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(12, 'sdgd', 'dsg', NULL, 'rawanbaji1999@gmail.com', '8095089960', NULL, 'PAss602678', '2021-07-08 15:58:30', 1, 'Doctor', 'UID719166', 'user/doctor_image.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(13, 'dsfs', NULL, NULL, 'manojkpajeer127@gmail.com', '8569856985', NULL, 'PAss225512', '2021-07-08 16:04:13', 1, 'Medical', 'UID199654', 'user/medical_image.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(14, 'dsfs', NULL, NULL, 'manojkpajeer127@gmail.com', '8569856985', NULL, 'PAss710235', '2021-07-08 16:04:29', 1, 'Medical', 'UID622476', 'user/medical_image.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(15, 'dfgd', NULL, NULL, 'rawansaleembaji@gmail.com', '8569856985', NULL, 'PAss157948', '2021-07-08 16:06:17', 1, 'Medical', 'UID528265', 'user/medical_image.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(16, 'Rawan', 'Baji', NULL, 'rawanbaji1999@gmail.com', '8569856985', NULL, 'PAss107997', '2021-07-08 16:07:43', 1, 'Doctor', 'UID888326', 'user/doctor_image.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(17, 'Rawan', 'Baji', NULL, 'rawanbaji1999@gmail.com', '8569856985', NULL, 'PAss214695', '2021-07-08 16:08:10', 1, 'Doctor', 'UID555363', 'user/doctor_image.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(18, 'Vijaya Medicals', NULL, NULL, 'rawanbaji1999@gmail.com', '9538672616', NULL, 'PAss638394', '2021-07-08 16:09:12', 1, 'Medical', 'UID326395', 'user/medical_image.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(19, 'rr', 'dsfsfd', 'Female', 'rawanbaji1999@gmail.com', '8095089960', '2003-03-05', 'Rawan*1999', '2021-07-08 16:33:57', 1, 'User', 'UID438386', 'user/user_image.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(20, 'qqq', NULL, NULL, 'rawansaleembaji@gmail.com', '9538672616', NULL, 'PAss624178', '2021-07-08 16:35:32', 1, 'Medical', 'UID711700', 'user/medical_image.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(21, 'sdgd', 'dsfsfd', NULL, 'rawanbaji1999@gmail.com', '8095089960', NULL, 'PAss403834', '2021-07-08 16:36:24', 1, 'Doctor', 'UID370475', 'user/doctor_image.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(22, 'hanan', 'baji', 'Female', 'hanansaleembaji12@gmail.com', '9538672616', '2003-05-04', 'Hananbaji*12', '2021-07-12 06:40:38', 1, 'User', 'UID972216', 'user/user_image.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
