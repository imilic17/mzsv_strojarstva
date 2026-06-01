-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 16, 2026 at 01:46 AM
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
-- Database: `streamtune_tiborpali`
--

-- --------------------------------------------------------

--
-- Table structure for table `album`
--

CREATE TABLE `album` (
  `Album_ID` int(11) NOT NULL,
  `Title` varchar(100) NOT NULL,
  `PublishingDate` date NOT NULL,
  `ArtistID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `album`
--

INSERT INTO `album` (`Album_ID`, `Title`, `PublishingDate`, `ArtistID`) VALUES
(1, 'The Book', '2021-01-06', 1),
(2, 'Different World', '2018-12-14', 2),
(3, 'Ride the Lightning', '1984-07-27', 3),
(4, 'Abbey Road', '1969-09-26', 4),
(5, 'Mini World', '2014-02-24', 5),
(10, 'Random Access Memories', '2013-05-17', 10),
(11, 'WHEN WE ALL FALL ASLEEP, WHERE DO WE GO?', '2019-03-29', 11),
(12, 'AM', '2013-09-06', 13),
(13, 'Dune', '2021-01-01', 12);

-- --------------------------------------------------------

--
-- Table structure for table `artist`
--

CREATE TABLE `artist` (
  `Artist_ID` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Nation` varchar(100) DEFAULT NULL,
  `Description` varchar(8000) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `artist`
--

INSERT INTO `artist` (`Artist_ID`, `Name`, `Nation`, `Description`) VALUES
(1, 'YOASOBI', 'Japan', 'Japanese pop group'),
(2, 'Alan Walker', 'Norway', 'Pop artist'),
(3, 'Metalica', 'USA', 'Heavy metal'),
(4, 'Beatles', 'UK', 'Rock'),
(5, 'Indila', 'France', 'French pop / R&B'),
(10, 'Daft Punk', 'France', 'Pop artist'),
(11, 'Billie Eilish', 'USA', 'Alternative Pop'),
(12, 'Hans Zimmer', 'Germany', 'Film Score / Orchestral'),
(13, 'Arctic Monkeys', 'UK', 'Indie Rock');

-- --------------------------------------------------------

--
-- Table structure for table `follow`
--

CREATE TABLE `follow` (
  `UserID` int(11) NOT NULL,
  `ArtistID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `follow`
--

INSERT INTO `follow` (`UserID`, `ArtistID`) VALUES
(1, 1),
(1, 5),
(1, 10),
(2, 11),
(2, 13),
(3, 1),
(3, 2),
(3, 3),
(3, 5),
(4, 12),
(5, 3),
(5, 4),
(5, 5),
(5, 13),
(6, 2),
(6, 3),
(6, 5),
(6, 11),
(6, 12),
(6, 13),
(7, 3),
(7, 4),
(7, 10),
(8, 1),
(8, 2),
(8, 3),
(8, 4),
(8, 5),
(8, 11),
(8, 13);

-- --------------------------------------------------------

--
-- Table structure for table `listeninghistory`
--

CREATE TABLE `listeninghistory` (
  `History_ID` int(11) NOT NULL,
  `DateAndTime` datetime NOT NULL,
  `UserID` int(11) NOT NULL,
  `SongID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `listeninghistory`
--

INSERT INTO `listeninghistory` (`History_ID`, `DateAndTime`, `UserID`, `SongID`) VALUES
(1, '2024-05-15 08:30:00', 1, 3),
(2, '2024-05-15 09:15:22', 2, 1),
(3, '2024-05-15 10:05:10', 3, 8),
(4, '2024-05-15 12:45:30', 4, 5),
(5, '2024-05-15 14:20:00', 5, 2),
(6, '2024-05-15 17:10:45', 6, 4),
(7, '2024-05-15 20:00:15', 7, 6),
(8, '2024-05-15 21:30:00', 8, 7);

-- --------------------------------------------------------

--
-- Table structure for table `playlist`
--

CREATE TABLE `playlist` (
  `Playlist_ID` int(11) NOT NULL,
  `Name` varchar(500) NOT NULL,
  `CreationDate` date NOT NULL,
  `UserID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `playlist`
--

INSERT INTO `playlist` (`Playlist_ID`, `Name`, `CreationDate`, `UserID`) VALUES
(1, 'Late Night Vibes', '2024-01-15', 1),
(2, 'Gym Motivation', '2024-02-10', 2),
(3, 'Coding Focus', '2024-01-15', 3),
(4, 'Road Trip 2024', '2024-03-22', 4),
(5, 'Throwback Classics', '2024-04-01', 5),
(6, 'Study Sessions', '2024-04-12', 6),
(7, 'Rainy Day Acoustic', '2024-05-01', 7),
(8, 'Summer Party', '2024-05-14', 8);

-- --------------------------------------------------------

--
-- Table structure for table `playlistsong`
--

CREATE TABLE `playlistsong` (
  `PlaylistID` int(11) NOT NULL,
  `SongID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `playlistsong`
--

INSERT INTO `playlistsong` (`PlaylistID`, `SongID`) VALUES
(1, 2),
(1, 3),
(2, 4),
(2, 5),
(3, 3),
(3, 4),
(4, 7),
(4, 8),
(5, 4),
(5, 8),
(6, 3),
(6, 6),
(7, 5),
(7, 9),
(8, 1),
(8, 2);

-- --------------------------------------------------------

--
-- Table structure for table `song`
--

CREATE TABLE `song` (
  `Song_ID` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Duration` int(11) NOT NULL,
  `Genre` varchar(50) NOT NULL,
  `ViewCount` int(11) DEFAULT 0,
  `AlbumID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `song`
--

INSERT INTO `song` (`Song_ID`, `Name`, `Duration`, `Genre`, `ViewCount`, `AlbumID`) VALUES
(1, 'Halzion', 193, 'J-Pop', 134000000, 1),
(2, 'Lost Control', 205, 'EDM', 34000000, 2),
(3, 'Fade to Black', 394, 'Metal', 120000000, 3),
(4, 'Come Together', 251, 'Rock', 95000000, 4),
(5, 'Dernière danse', 199, 'Pop/Soul', 1000000000, 5),
(6, 'Get Lucky', 244, 'Funk/Disco', 800000000, 10),
(7, 'Bad Guy', 188, 'Alt-Pop', 1200000000, 11),
(8, 'Do I Wanna Know?', 259, 'Indie Rock', 1600000000, 12),
(9, 'Dune', 54621, 'Orchestra', 2147483647, 13);

-- --------------------------------------------------------

--
-- Table structure for table `subscription`
--

CREATE TABLE `subscription` (
  `Subscription_ID` int(11) NOT NULL,
  `DurationType` enum('Monthly','Yearly') NOT NULL,
  `UserType` enum('Individual','Family','Dual','Team') NOT NULL,
  `BeginningDate` date NOT NULL,
  `ExpirationDate` date NOT NULL,
  `UserID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subscription`
--

INSERT INTO `subscription` (`Subscription_ID`, `DurationType`, `UserType`, `BeginningDate`, `ExpirationDate`, `UserID`) VALUES
(1, 'Monthly', 'Dual', '2024-09-09', '2024-10-09', 2),
(2, 'Monthly', 'Team', '2024-12-07', '2025-01-07', 4),
(3, 'Yearly', 'Family', '2024-03-02', '2025-03-02', 6),
(4, 'Monthly', 'Individual', '2024-11-06', '2024-12-06', 7);

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `User_ID` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Password` varchar(100) NOT NULL,
  `UserType` enum('Free','Premium') NOT NULL,
  `RegistrationDate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`User_ID`, `Name`, `Email`, `Password`, `UserType`, `RegistrationDate`) VALUES
(1, 'Rosvar Penin', 'rosvarpenin6@gmail.com', 'blY9tsA#', 'Free', '2024-01-10'),
(2, 'Eduin Wyalt', 'sant.eduin@gmail.com', 'Yb3s1r!3', 'Premium', '2024-02-15'),
(3, 'Saido Kuykawa', 'kuysado2@gmail.com', 'Ym1rFr1tz', 'Free', '2024-03-01'),
(4, 'Eren Yeager', 'foundingTitan23@gmail.com', 'fr3Eld1a', 'Premium', '2024-04-12'),
(5, 'Armin Arlert', 'armin.arlert@gmail.com', 'saV35gw%2', 'Free', '2024-05-20'),
(6, 'Mikasa Ackerman', 'mikaasaackerman@gmail.com', 'iBew3A1l', 'Premium', '2026-03-15'),
(7, 'Hange Zoe', 'hangez9@gmail.com', 'l0rTgtBW9zDa', 'Premium', '2022-12-04'),
(8, 'Levi Ackerman', 'ackerman.levi@gmail.com', 'koR3nCa6f', 'Free', '2020-08-31');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `album`
--
ALTER TABLE `album`
  ADD PRIMARY KEY (`Album_ID`),
  ADD KEY `ArtistID` (`ArtistID`);

--
-- Indexes for table `artist`
--
ALTER TABLE `artist`
  ADD PRIMARY KEY (`Artist_ID`);

--
-- Indexes for table `follow`
--
ALTER TABLE `follow`
  ADD PRIMARY KEY (`UserID`,`ArtistID`),
  ADD KEY `ArtistID` (`ArtistID`);

--
-- Indexes for table `listeninghistory`
--
ALTER TABLE `listeninghistory`
  ADD PRIMARY KEY (`History_ID`),
  ADD KEY `UserID` (`UserID`),
  ADD KEY `SongID` (`SongID`);

--
-- Indexes for table `playlist`
--
ALTER TABLE `playlist`
  ADD PRIMARY KEY (`Playlist_ID`),
  ADD KEY `UserID` (`UserID`);

--
-- Indexes for table `playlistsong`
--
ALTER TABLE `playlistsong`
  ADD PRIMARY KEY (`PlaylistID`,`SongID`),
  ADD KEY `SongID` (`SongID`);

--
-- Indexes for table `song`
--
ALTER TABLE `song`
  ADD PRIMARY KEY (`Song_ID`),
  ADD KEY `AlbumID` (`AlbumID`);

--
-- Indexes for table `subscription`
--
ALTER TABLE `subscription`
  ADD PRIMARY KEY (`Subscription_ID`),
  ADD UNIQUE KEY `UserID` (`UserID`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`User_ID`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `album`
--
ALTER TABLE `album`
  MODIFY `Album_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `artist`
--
ALTER TABLE `artist`
  MODIFY `Artist_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `listeninghistory`
--
ALTER TABLE `listeninghistory`
  MODIFY `History_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `playlist`
--
ALTER TABLE `playlist`
  MODIFY `Playlist_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `song`
--
ALTER TABLE `song`
  MODIFY `Song_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `subscription`
--
ALTER TABLE `subscription`
  MODIFY `Subscription_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `User_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `album`
--
ALTER TABLE `album`
  ADD CONSTRAINT `album_ibfk_1` FOREIGN KEY (`ArtistID`) REFERENCES `artist` (`Artist_ID`) ON DELETE CASCADE;

--
-- Constraints for table `follow`
--
ALTER TABLE `follow`
  ADD CONSTRAINT `follow_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `user` (`User_ID`) ON DELETE CASCADE,
  ADD CONSTRAINT `follow_ibfk_2` FOREIGN KEY (`ArtistID`) REFERENCES `artist` (`Artist_ID`) ON DELETE CASCADE;

--
-- Constraints for table `listeninghistory`
--
ALTER TABLE `listeninghistory`
  ADD CONSTRAINT `listeninghistory_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `user` (`User_ID`) ON DELETE CASCADE,
  ADD CONSTRAINT `listeninghistory_ibfk_2` FOREIGN KEY (`SongID`) REFERENCES `song` (`Song_ID`) ON DELETE CASCADE;

--
-- Constraints for table `playlist`
--
ALTER TABLE `playlist`
  ADD CONSTRAINT `playlist_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `user` (`User_ID`) ON DELETE CASCADE;

--
-- Constraints for table `playlistsong`
--
ALTER TABLE `playlistsong`
  ADD CONSTRAINT `playlistsong_ibfk_1` FOREIGN KEY (`PlaylistID`) REFERENCES `playlist` (`Playlist_ID`) ON DELETE CASCADE,
  ADD CONSTRAINT `playlistsong_ibfk_2` FOREIGN KEY (`SongID`) REFERENCES `song` (`Song_ID`) ON DELETE CASCADE;

--
-- Constraints for table `song`
--
ALTER TABLE `song`
  ADD CONSTRAINT `song_ibfk_1` FOREIGN KEY (`AlbumID`) REFERENCES `album` (`Album_ID`) ON DELETE CASCADE;

--
-- Constraints for table `subscription`
--
ALTER TABLE `subscription`
  ADD CONSTRAINT `subscription_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `user` (`User_ID`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
