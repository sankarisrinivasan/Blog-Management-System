-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 03, 2022 at 02:12 PM
-- Server version: 10.4.22-MariaDB
-- PHP Version: 8.1.2

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bmsdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbladmin`
--

CREATE TABLE `tbladmin` (
  `id` int(11) NOT NULL,
  `AdminUserName` varchar(255) DEFAULT NULL,
  `AdminPassword` varchar(255) DEFAULT NULL,
  `AdminEmailId` varchar(255) DEFAULT NULL,
  `userType` int(11) DEFAULT NULL,
  `CreationDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbladmin`
--

INSERT INTO `tbladmin` (`id`, `AdminUserName`, `AdminPassword`, `AdminEmailId`, `userType`, `CreationDate`, `UpdationDate`) VALUES
(1, 'admin', 'f925916e2754e5e03f75dd58a5733251', 'admin@gmail.com', 1, '2021-05-26 18:30:00', '2022-10-29 06:21:01'),
(6, 'Ajitha', '25d55ad283aa400af464c76d713c07ad', 'ajithaji2710@gmail.com', 0, '2022-10-31 12:24:37', NULL),
(7, 'Sankari', '25d55ad283aa400af464c76d713c07ad', 'sankari1234@gmail.com', 0, '2022-10-31 12:25:13', '2022-10-31 12:27:16'),
(8, 'Anitha', '25d55ad283aa400af464c76d713c07ad', 'Anitha123@gmail.com', 0, '2022-10-31 12:25:39', NULL),
(9, 'Rahiny', '25d55ad283aa400af464c76d713c07ad', 'rahiny1236@gmail.com', 0, '2022-10-31 12:26:09', '2022-10-31 12:27:36'),
(10, 'Sugirtha', '25d55ad283aa400af464c76d713c07ad', 'sugirtha123@gmail.com', 0, '2022-10-31 12:26:35', NULL),
(11, 'Bhuvana', '25d55ad283aa400af464c76d713c07ad', 'bhuva@gmail.com', 0, '2022-11-01 04:36:49', NULL),
(12, 'Venitha', '202cb962ac59075b964b07152d234b70', 'veni123@gmail.com', 0, '2022-11-03 04:24:56', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblcategory`
--

CREATE TABLE `tblcategory` (
  `id` int(11) NOT NULL,
  `CategoryName` varchar(200) DEFAULT NULL,
  `Description` mediumtext DEFAULT NULL,
  `PostingDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp(),
  `Is_Active` int(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblcategory`
--

INSERT INTO `tblcategory` (`id`, `CategoryName`, `Description`, `PostingDate`, `UpdationDate`, `Is_Active`) VALUES
(3, 'Sports', 'Related to sports news', '2021-06-05 18:30:00', '2022-10-31 12:35:13', 0),
(5, 'Entertainment', 'Entertainment related  News', '2021-06-13 18:30:00', '2022-10-31 12:35:16', 0),
(6, 'Politics', 'Politics', '2021-06-21 18:30:00', '2022-10-31 12:35:19', 0),
(7, 'Business', 'Business', '2021-06-21 18:30:00', '2022-10-31 12:35:22', 0),
(8, 'COVID-19', 'COVID-19', '2021-11-07 18:17:28', '2022-10-31 12:35:29', 0),
(10, 'PHP', 'PHP', '2022-03-28 17:29:11', '2022-10-31 12:35:32', 0),
(11, 'Psychology', 'Psychology is the scientific study of mind and behavior. Psychology includes the study of conscious and unconscious phenomena, including feeling and thoughts.', '2022-10-31 12:32:01', NULL, 1),
(12, 'Organic Food', 'Organic food produced by methods complying with the standard of organic farming. Organic food is primarily driven by consumer concerns for personal health and the environment.', '2022-10-31 12:34:56', '2022-10-31 12:36:52', 1),
(13, 'Artificial Intelligence', 'Artificial Intelligence is intelligence demonstrated by machines, as opposed to the natural intelligence displayed by animals and humans.', '2022-10-31 12:50:39', NULL, 1),
(14, 'Yoga', 'Yoga is a mind and body practice various styles of yoga combine physical postures, breathing techniques and meditation of relaxation.', '2022-10-31 12:54:18', NULL, 1),
(15, 'Sports', 'Sport pertains to any form of competitive physical activity or game. Improve physical ability and skills while providing enjoyment to participants and in some cases entertainment to spectators.', '2022-10-31 13:00:26', '2022-10-31 13:01:43', 1),
(16, 'Data Science', 'Data science is the field of study that combines domain expertise, programming skills ect.', '2022-10-31 14:31:33', NULL, 1),
(17, 'Songs', 'Refereshing tool.', '2022-11-01 06:36:30', '2022-11-02 05:33:57', 0),
(18, 'Cricket', 'Cricket  is a game played with bat and ball having 11 players on each side of the two teams.', '2022-11-01 06:57:37', '2022-11-02 05:35:54', 1),
(19, 'Flowers', 'flowes is a beautiful.', '2022-11-03 04:25:28', NULL, 1),
(20, 'Flowers', 'flowes is a beautiful.', '2022-11-03 04:27:56', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tblcomments`
--

CREATE TABLE `tblcomments` (
  `id` int(11) NOT NULL,
  `postId` int(11) DEFAULT NULL,
  `name` varchar(120) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `comment` mediumtext DEFAULT NULL,
  `postingDate` timestamp NULL DEFAULT current_timestamp(),
  `status` int(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblcomments`
--

INSERT INTO `tblcomments` (`id`, `postId`, `name`, `email`, `comment`, `postingDate`, `status`) VALUES
(6, 18, 'Ajitha', 'ajithaaji2710@gmail.com', 'It is nice.', '2022-10-31 14:25:39', 1),
(7, 15, 'Karthika', 'karthi123@gmail.com', 'It is very useful.', '2022-10-31 14:26:35', 1),
(8, 16, 'anitha', 'anitha@gmail.com', 'very useful content.\r\n', '2022-11-01 04:20:11', 1),
(10, 18, 'amritha', 'queen@gmail.com', 'Very interesting\r\n', '2022-11-01 06:19:50', 1),
(11, 21, 'anitha', 'anitha@gmail.com', 'nice content', '2022-11-03 04:51:42', 0);

-- --------------------------------------------------------

--
-- Table structure for table `tblpages`
--

CREATE TABLE `tblpages` (
  `id` int(11) NOT NULL,
  `PageName` varchar(200) DEFAULT NULL,
  `PageTitle` mediumtext DEFAULT NULL,
  `Description` longtext DEFAULT NULL,
  `PostingDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblpages`
--

INSERT INTO `tblpages` (`id`, `PageName`, `PageTitle`, `Description`, `PostingDate`, `UpdationDate`) VALUES
(1, 'aboutus', 'About News Portal', 'We gather unique, creative and knowledgeable contents together for you, Our blog contains information in a wide range of useful topics for a variety of education, health and current news.', '2021-06-29 18:30:00', '2022-11-01 13:29:05'),
(2, 'contactus', 'Contact Details', '<p><b>Address :&nbsp; </b>Tirunelveli</p>\r\n<p><b>Phone Number : </b>7878787878</p>\r\n<p><b>Email -id : </b>bms@gmail.com</p>', '2021-06-29 18:30:00', '2022-11-01 13:54:20');

-- --------------------------------------------------------

--
-- Table structure for table `tblposts`
--

CREATE TABLE `tblposts` (
  `id` int(11) NOT NULL,
  `PostTitle` longtext DEFAULT NULL,
  `CategoryId` int(11) DEFAULT NULL,
  `SubCategoryId` int(11) DEFAULT NULL,
  `PostDetails` longtext CHARACTER SET utf8 DEFAULT NULL,
  `PostingDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp(),
  `Is_Active` int(1) DEFAULT NULL,
  `PostUrl` mediumtext DEFAULT NULL,
  `PostImage` varchar(255) DEFAULT NULL,
  `viewCounter` int(11) DEFAULT NULL,
  `postedBy` varchar(255) DEFAULT NULL,
  `lastUpdatedBy` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblposts`
--

INSERT INTO `tblposts` (`id`, `PostTitle`, `CategoryId`, `SubCategoryId`, `PostDetails`, `PostingDate`, `UpdationDate`, `Is_Active`, `PostUrl`, `PostImage`, `viewCounter`, `postedBy`, `lastUpdatedBy`) VALUES
(15, 'Psychology Studies', 11, 13, 'Psychology is the scientific study of mind and behavior. Psychology includes the study of conscious and unconscious phenomena, including feelings and thoughts. It is an academic discipline of immense scope, crossing the boundaries between the natural and social sciences. Psychologists seek an understanding of the emergent properties of brains, linking the discipline to neuroscience. As social scientists, psychologists aim to understand the behavior of individuals and groups.', '2022-10-31 13:59:48', '2022-11-02 05:47:37', 1, 'Psychology-Studies', '037a4975e0d0c2ebd2d9883af2c50f2b.jpg', 18, 'admin', NULL),
(16, 'Organic Foods', 12, 14, 'The word \"organic\" means the way farmers grow and process farming (agricultural) products. These products include fruits, vegetables, grains, dairy products such as milk and cheese, and meat. Organic farming practices are designed to meet the following goals: Improve soil and water quality.', '2022-10-31 14:04:11', '2022-11-02 05:42:39', 1, 'Organic-Foods', 'ab4e044f8e571ed1f64158f1b6b88f5b.jpg', 9, 'admin', NULL),
(17, 'WordHippo', 14, 16, 'Yoga originated in India from Hindu scriptures and is practised worldwide. People have understood how yoga helps to exercise and calm the mind. Yoga should not be viewed as just a form of exercise. It should be considered a mantra for a healthy, happy, and peaceful life.', '2022-10-31 14:06:57', '2022-11-02 11:55:41', 1, 'WordHippo', 'abe62774042c929259339f062db49bb0.jpg', 10, 'admin', NULL),
(18, 'Robotics', 13, 15, 'Artificial intelligence (AI) refers to the simulation of human intelligence in machines that are programmed to think like humans and mimic their actions. ', '2022-10-31 14:08:42', '2022-11-03 12:59:23', 1, 'Robotics', '6a067b89712f3b61e5b9e4927d183daa.jpg', 32, 'admin', NULL),
(21, 'Field Cricket', 18, 20, 'Cricket is a bat-and-ball game played between two teams of eleven players of field at the centre of which is a 22-yard pitch with a wicket at each end, each comprising two balls balanced on three stumps.', '2022-11-01 06:59:37', '2022-11-03 04:53:47', 1, 'Field-Cricket', 'f4d5b97cb969b4741b84b56f1ba498e6.jpg', 15, 'admin', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `tblsite`
--

CREATE TABLE `tblsite` (
  `id` int(11) NOT NULL,
  `siteTitle` varchar(255) DEFAULT NULL,
  `siteLogo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblsite`
--

INSERT INTO `tblsite` (`id`, `siteTitle`, `siteLogo`) VALUES
(1, 'Blog Management System', '1bb87d41d15fe27b500a4bfcde01bb0e1648358631.png');

-- --------------------------------------------------------

--
-- Table structure for table `tblsubcategory`
--

CREATE TABLE `tblsubcategory` (
  `SubCategoryId` int(11) NOT NULL,
  `CategoryId` int(11) DEFAULT NULL,
  `Subcategory` varchar(255) DEFAULT NULL,
  `SubCatDescription` mediumtext DEFAULT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp(),
  `Is_Active` int(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblsubcategory`
--

INSERT INTO `tblsubcategory` (`SubCategoryId`, `CategoryId`, `Subcategory`, `SubCatDescription`, `PostingDate`, `UpdationDate`, `Is_Active`) VALUES
(3, 5, 'Bollywood ', 'Bollywood masala', '2021-06-21 18:30:00', '2022-10-31 13:05:38', 0),
(4, 3, 'Cricket', 'Cricket\r\n\r\n', '2021-06-29 18:30:00', '2022-10-31 13:05:44', 0),
(5, 3, 'Football', 'Football', '2021-06-29 18:30:00', '2022-10-31 13:05:47', 0),
(6, 5, 'Television', 'TeleVision', '2021-06-30 18:30:00', '2022-10-31 13:05:48', 0),
(7, 6, 'National', 'National', '2021-06-30 18:30:00', '2022-10-31 13:05:50', 0),
(8, 6, 'International', 'International', '2021-06-30 18:30:00', '2022-10-31 13:05:51', 0),
(9, 7, 'India', 'India', '2021-06-30 18:30:00', '2022-10-31 13:05:52', 0),
(10, 8, 'Vaccination', 'Vaccination', '2021-11-07 18:18:25', '2022-10-31 13:05:53', 0),
(12, 10, 'Core PHP', 'Core PHP', '2022-03-28 17:29:24', '2022-10-31 13:05:58', 0),
(13, 11, 'Cyberpsychology', 'Cyberpsychology is the field focused on the study of the mind within the context of human-computer interaction.', '2022-10-31 13:04:19', NULL, 1),
(14, 12, 'Fruits', 'Fruits should be an important part of your daily diet. They are naturally good and contain vitamins and minerals that help to keep you healthy.', '2022-10-31 13:05:31', '2022-10-31 13:07:14', 1),
(15, 13, 'Human Level Intelligence', 'A machine with a similar intelligence to an average human being.', '2022-10-31 13:16:39', NULL, 1),
(16, 14, 'Ashtanga', 'Ashtanga Yoga shares some elements with vinyasa yoga, movement and breathing style.', '2022-10-31 13:18:50', NULL, 1),
(17, 16, 'Data Engineering', 'Data Engineering is a fairly new term in IT. And it’s getting more and more attention.', '2022-10-31 14:33:09', NULL, 1),
(18, 17, 'Melody Songs', 'When we are in peace mind we listen to melody songs.', '2022-11-01 06:39:00', NULL, 1),
(19, 17, 'Melody Songs', 'When we are in peace mind we listen to melody songs.', '2022-11-01 06:45:31', '2022-11-02 05:36:07', 0),
(20, 18, 'Virat Kohli', 'Virat Kohli is an indian international cricketer and former captain of the India national cricket team.', '2022-11-01 06:58:36', '2022-11-02 05:37:48', 1),
(21, 19, 'rose', 'rose smells good', '2022-11-03 04:26:05', NULL, 1),
(22, 19, 'rose', 'rose smells good', '2022-11-03 04:27:53', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tblsubscribers`
--

CREATE TABLE `tblsubscribers` (
  `id` int(11) NOT NULL,
  `fullName` varchar(120) DEFAULT NULL,
  `subscriberEmail` varchar(125) DEFAULT NULL,
  `subscriptionDate` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblsubscribers`
--

INSERT INTO `tblsubscribers` (`id`, `fullName`, `subscriberEmail`, `subscriptionDate`) VALUES
(5, 'Ajitha', 'ajithaaji2710@gmail.com', '2022-10-31 14:23:26'),
(6, 'Karthika', 'karthi123@gmail.com', '2022-10-31 14:23:44'),
(7, 'saranya', 'saranya123@gmail.com', '2022-11-01 06:51:38'),
(8, 'rahiny', 'jothirahiny@gmail.com', '2022-11-01 06:52:22'),
(9, 'bhuvana', 'bhuvi12@gmail.com', '2022-11-01 06:52:58'),
(10, 'farzana', 'farzms@gmail.com', '2022-11-01 06:53:35'),
(11, 'seetha', 'seetha1880@gmail.com', '2022-11-01 06:54:04'),
(12, 'lakshmi', 'laksh@gmail.com', '2022-11-01 06:54:30');

-- --------------------------------------------------------

--
-- Table structure for table `tbluser`
--

CREATE TABLE `tbluser` (
  `ID` int(10) NOT NULL,
  `FullName` varchar(200) NOT NULL,
  `Email` varchar(200) NOT NULL,
  `MobileNumber` bigint(10) NOT NULL,
  `Password` varchar(50) NOT NULL,
  `RegDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbluser`
--

INSERT INTO `tbluser` (`ID`, `FullName`, `Email`, `MobileNumber`, `Password`, `RegDate`) VALUES
(0, 'Ajitha', 'ajithaji2710@gmail.com', 7364211437, '25d55ad283aa400af464c76d713c07ad', '2022-11-02 03:44:25'),
(0, 'Meena', 'Meena123@gmail.com', 7373898970, '202cb962ac59075b964b07152d234b70', '2022-11-02 03:58:38'),
(0, 'Karthi', 'karthi123@gmail.com', 9087654321, '25d55ad283aa400af464c76d713c07ad', '2022-11-02 06:15:16'),
(0, 'Usha', 'usha@gmail.com', 7878787878, '202cb962ac59075b964b07152d234b70', '2022-11-02 11:55:26'),
(0, 'Sugi', 'sugi1243@gmail.com', 7878787878, '202cb962ac59075b964b07152d234b70', '2022-11-03 04:22:00'),
(0, 'Rahiny', 'rahiny123@gmail.com', 1234568890, '202cb962ac59075b964b07152d234b70', '2022-11-03 04:53:08');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbladmin`
--
ALTER TABLE `tbladmin`
  ADD PRIMARY KEY (`id`),
  ADD KEY `AdminUserName` (`AdminUserName`);

--
-- Indexes for table `tblcategory`
--
ALTER TABLE `tblcategory`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblcomments`
--
ALTER TABLE `tblcomments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id` (`id`),
  ADD KEY `postId` (`postId`);

--
-- Indexes for table `tblpages`
--
ALTER TABLE `tblpages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblposts`
--
ALTER TABLE `tblposts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id` (`id`),
  ADD KEY `postcatid` (`CategoryId`),
  ADD KEY `postsucatid` (`SubCategoryId`),
  ADD KEY `subadmin` (`postedBy`);

--
-- Indexes for table `tblsite`
--
ALTER TABLE `tblsite`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblsubcategory`
--
ALTER TABLE `tblsubcategory`
  ADD PRIMARY KEY (`SubCategoryId`),
  ADD KEY `catid` (`CategoryId`);

--
-- Indexes for table `tblsubscribers`
--
ALTER TABLE `tblsubscribers`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbladmin`
--
ALTER TABLE `tbladmin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `tblcategory`
--
ALTER TABLE `tblcategory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `tblcomments`
--
ALTER TABLE `tblcomments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `tblpages`
--
ALTER TABLE `tblpages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblposts`
--
ALTER TABLE `tblposts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `tblsite`
--
ALTER TABLE `tblsite`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblsubcategory`
--
ALTER TABLE `tblsubcategory`
  MODIFY `SubCategoryId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `tblsubscribers`
--
ALTER TABLE `tblsubscribers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tblcomments`
--
ALTER TABLE `tblcomments`
  ADD CONSTRAINT `pid` FOREIGN KEY (`postId`) REFERENCES `tblposts` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `tblposts`
--
ALTER TABLE `tblposts`
  ADD CONSTRAINT `postcatid` FOREIGN KEY (`CategoryId`) REFERENCES `tblcategory` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `postsucatid` FOREIGN KEY (`SubCategoryId`) REFERENCES `tblsubcategory` (`SubCategoryId`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `subadmin` FOREIGN KEY (`postedBy`) REFERENCES `tbladmin` (`AdminUserName`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `tblsubcategory`
--
ALTER TABLE `tblsubcategory`
  ADD CONSTRAINT `catid` FOREIGN KEY (`CategoryId`) REFERENCES `tblcategory` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
